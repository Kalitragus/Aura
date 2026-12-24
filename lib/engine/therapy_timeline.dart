/// Episodi e dosi dei farmaci sullo stesso calendario, per mostrarli insieme
/// nell'andamento e nel PDF.
///
/// È una vista **descrittiva**: conta le dosi segnate come non prese o prese in
/// ritardo, non stima mai la probabilità di una crisi. Una dose prevista ma non
/// segnata resta "non indicata": non si sa com'è andata, quindi non viene mai
/// contata fra quelle non prese. Dart puro, nessuna dipendenza da Flutter.
library;

import '../model/care.dart';
import '../model/seizure_event.dart';

/// Conteggio di dosi per stato. [open] = previste ma non indicate.
class DoseCounts {
  final int taken;
  final int late;
  final int skipped;
  final int open;

  const DoseCounts(
      {this.taken = 0, this.late = 0, this.skipped = 0, this.open = 0});

  /// Dosi non prese o prese in ritardo: il valore della linea.
  int get missedOrLate => late + skipped;

  /// Dosi di cui si sa com'è andata.
  int get recorded => taken + late + skipped;
  int get total => recorded + open;
}

/// Un punto del grafico: un giorno, oppure una settimana nei periodi lunghi.
class TimelineBucket {
  /// Primo e ultimo giorno, inclusi (mezzanotte locale).
  final DateTime start;
  final DateTime end;
  final int seizures;
  final int auras;
  final DoseCounts doses;

  const TimelineBucket({
    required this.start,
    required this.end,
    required this.seizures,
    required this.auras,
    required this.doses,
  });
}

/// Le dosi previste nelle 24 ore prima di un episodio.
class EpisodeDoses {
  final SeizureEvent event;
  final DoseCounts doses;
  const EpisodeDoses(this.event, this.doses);
}

class TherapyTimeline {
  final List<TimelineBucket> buckets;

  /// true = ogni punto è una settimana.
  final bool weekly;

  /// Episodi del periodo, dal più recente.
  final List<EpisodeDoses> episodes;

  const TherapyTimeline({
    required this.buckets,
    required this.weekly,
    required this.episodes,
  });

  bool get hasDoses => buckets.any((b) => b.doses.total > 0);
  bool get hasOpenDoses => buckets.any((b) => b.doses.open > 0);
  bool get isEmpty => episodes.isEmpty && !hasDoses;

  /// Valore più alto della linea (0 se non c'è nessuna dose mancata).
  int get maxMissedOrLate => buckets.fold(
      0, (m, b) => b.doses.missedOrLate > m ? b.doses.missedOrLate : m);

  /// Fino a questo numero di giorni ogni punto è un giorno.
  static const maxDailyDays = 45;

  /// Il grafico copre sempre almeno due settimane, per non ridursi a un punto.
  static const minDays = 14;

  /// [from]/[to] inclusi; [from] null = dal primo dato. I giorni vuoti prima
  /// del primo dato non vengono mostrati.
  factory TherapyTimeline.build({
    required List<SeizureEvent> events,
    List<Medication> medications = const [],
    List<DoseLog> doseLogs = const [],
    DateTime? from,
    required DateTime to,
  }) {
    final last = _day(to);
    final inRange = events
        .where((e) =>
            !e.startedAt.isAfter(to) &&
            (from == null || !e.startedAt.isBefore(from)))
        .toList()
      ..sort((a, b) => b.startedAt.compareTo(a.startedAt));

    // Primo giorno con un dato: episodio, dose segnata o inizio di un farmaco.
    DateTime? first;
    void seen(DateTime? t) {
      if (t == null || t.isAfter(to)) return;
      final d = _day(from != null && t.isBefore(from) ? from : t);
      if (first == null || d.isBefore(first!)) first = d;
    }

    for (final e in inRange) {
      seen(e.startedAt);
    }
    for (final l in doseLogs) {
      if (from == null || !l.scheduledAt.isBefore(from)) seen(l.scheduledAt);
    }
    for (final m in medications) {
      for (final p in m.periods) {
        if (p.active && p.times.isNotEmpty) seen(p.from);
      }
    }
    final minStart = _addDays(last, -(minDays - 1));
    final start = first == null || first!.isAfter(minStart) ? minStart : first!;

    // Una dose segnata vale sempre; una prevista e non segnata è "non
    // indicata" solo se il suo orario è già passato.
    final slots = <({DateTime at, DoseStatus? status})>[];
    final logged = <String>{};
    for (final l in doseLogs) {
      if (l.scheduledAt.isAfter(to)) continue;
      logged.add(l.slotKey);
      slots.add((at: l.scheduledAt, status: l.status));
    }
    // Un giorno in più: le 24 ore prima di un episodio del primo giorno.
    for (var d = _addDays(start, -1); !d.isAfter(last); d = _addDays(d, 1)) {
      for (final m in medications) {
        for (final t in m.timesOn(d).toSet()) {
          final at = DateTime(d.year, d.month, d.day, t.hour, t.minute);
          if (at.isAfter(to)) continue;
          if (logged.contains('${m.id}@${at.toIso8601String()}')) continue;
          slots.add((at: at, status: null));
        }
      }
    }

    DoseCounts count(bool Function(DateTime) inside) {
      var taken = 0, late = 0, skipped = 0, open = 0;
      for (final s in slots) {
        if (!inside(s.at)) continue;
        switch (s.status) {
          case DoseStatus.taken:
            taken++;
          case DoseStatus.late:
            late++;
          case DoseStatus.skipped:
            skipped++;
          case null:
            open++;
        }
      }
      return DoseCounts(taken: taken, late: late, skipped: skipped, open: open);
    }

    // Giorni di calendario, non ore: il cambio dell'ora legale non li sposta.
    final totalDays = DateTime.utc(last.year, last.month, last.day)
            .difference(DateTime.utc(start.year, start.month, start.day))
            .inDays +
        1;
    final weekly = totalDays > maxDailyDays;
    final size = weekly ? 7 : 1;
    // Le settimane si contano all'indietro, così l'ultima finisce oggi.
    final n = (totalDays / size).ceil();
    final buckets = [
      for (var i = n - 1; i >= 0; i--)
        () {
          final end = _addDays(last, -i * size);
          final begin = _addDays(end, -(size - 1));
          final limit = _addDays(end, 1);
          bool inside(DateTime t) =>
              !t.isBefore(begin) &&
              t.isBefore(limit) &&
              (from == null || !t.isBefore(from));
          final here = inRange.where((e) => inside(e.startedAt));
          return TimelineBucket(
            start: begin,
            end: end,
            seizures: here.where((e) => e.kind == EventKind.seizure).length,
            auras: here.where((e) => e.kind == EventKind.aura).length,
            doses: count(inside),
          );
        }(),
    ];

    return TherapyTimeline(
      buckets: List.unmodifiable(buckets),
      weekly: weekly,
      episodes: List.unmodifiable([
        for (final e in inRange)
          EpisodeDoses(
            e,
            count((t) =>
                !t.isBefore(e.startedAt.subtract(const Duration(hours: 24))) &&
                t.isBefore(e.startedAt)),
          ),
      ]),
    );
  }

  static DateTime _day(DateTime t) => DateTime(t.year, t.month, t.day);
  static DateTime _addDays(DateTime d, int n) =>
      DateTime(d.year, d.month, d.day + n);
}
