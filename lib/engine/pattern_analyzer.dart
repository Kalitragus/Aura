/// Analisi **descrittiva** del diario: quante crisi e aure, in che mesi, in
/// che fascia del giorno, in che giorno della settimana, ogni quanto, e quali
/// fattori del check-in compaiono più spesso nei giorni con un evento rispetto
/// agli altri giorni con check-in.
///
/// Il confronto usa **solo** i giorni con check-in da entrambe le parti e
/// **solo** i fattori del check-in: le circostanze annotate negli episodi
/// ("Cosa c'era prima?") esistono solo nei giorni con evento, quindi
/// mescolarle produrrebbe quote falsate (es. 100% contro 0%). Quelle restano
/// un conteggio a parte ([PatternReport.eventContextCounts]), non confrontato.
///
/// Non predice nulla e non attribuisce cause: le "associazioni" sono quote
/// osservate nei dati dell'utente, mostrate solo sopra una soglia minima di
/// giorni, da leggere col medico. Dart puro, nessuna dipendenza da Flutter.
library;

import '../model/care.dart';
import '../model/seizure_event.dart';

/// Un fattore di contesto confrontato fra giorni con evento e altri giorni.
class FactorAssociation {
  final String factorKey;

  /// Quota dei giorni con evento in cui il fattore era presente (0..1).
  final double shareOnEventDays;

  /// Quota degli altri giorni con check-in in cui il fattore era presente.
  /// Entrambe le quote usano solo i fattori del check-in.
  final double shareOnOtherDays;

  /// Numero di giorni confrontati (soglia minima: 5 e 5).
  final int eventDays;
  final int otherDays;

  /// Conteggi grezzi, per frasi tipo "3 giorni su 7".
  final int eventDaysWithFactor;
  final int otherDaysWithFactor;

  const FactorAssociation({
    required this.factorKey,
    required this.shareOnEventDays,
    required this.shareOnOtherDays,
    required this.eventDays,
    required this.otherDays,
    required this.eventDaysWithFactor,
    required this.otherDaysWithFactor,
  });

  /// Differenza fra le due quote (-1..1). Solo descrittiva.
  double get difference => shareOnEventDays - shareOnOtherDays;

  @override
  String toString() => 'FactorAssociation($factorKey, '
      '$eventDaysWithFactor/$eventDays vs $otherDaysWithFactor/$otherDays)';
}

class PatternReport {
  /// Eventi nel periodo, separati per tipo.
  final int seizureCount;
  final int auraCount;

  /// Distribuzioni delle **crisi** (EventKind.seizure).
  /// perMonth: chiave = primo del mese (ora locale), mesi vuoti inclusi a 0.
  final Map<DateTime, int> perMonth;

  /// 'notte' 0-6, 'mattina' 6-12, 'pomeriggio' 12-18, 'sera' 18-24.
  final Map<String, int> perDayPart;

  /// 1 = lunedì … 7 = domenica (DateTime.weekday).
  final Map<int, int> perWeekday;

  /// Stesse distribuzioni per le **aure** registrate come evento autonomo.
  final Map<DateTime, int> auraPerMonth;
  final Map<String, int> auraPerDayPart;
  final Map<int, int> auraPerWeekday;

  /// Intervallo mediano fra crisi consecutive; null con meno di 2 crisi.
  final Duration? medianInterval;

  /// Fattori del check-in confrontati fra giorni con evento e altri giorni,
  /// entrambi con check-in. Vuota se i giorni sono sotto soglia.
  final List<FactorAssociation> associations;

  /// Circostanze annotate negli episodi del periodo ("Cosa c'era prima?"):
  /// chiave di `contextFactorCatalog` → numero di episodi in cui compare.
  /// Conteggio semplice, **non confrontato** con altri giorni.
  final Map<String, int> eventContextCounts;

  /// Eventi (crisi o aure) con almeno una dose registrata come non presa o
  /// presa in ritardo nelle 24 ore precedenti.
  final int missedDoseBeforeEventCount;

  /// false → la UI mostra "servono più registrazioni".
  final bool enoughData;

  const PatternReport({
    required this.seizureCount,
    required this.auraCount,
    required this.perMonth,
    required this.perDayPart,
    required this.perWeekday,
    required this.auraPerMonth,
    required this.auraPerDayPart,
    required this.auraPerWeekday,
    required this.medianInterval,
    required this.associations,
    this.eventContextCounts = const {},
    required this.missedDoseBeforeEventCount,
    required this.enoughData,
  });

  int get totalEvents => seizureCount + auraCount;
}

class PatternAnalyzer {
  const PatternAnalyzer();

  /// Sotto questo numero di eventi nel periodo non si mostrano pattern.
  static const int minEvents = 3;

  /// Giorni minimi per lato (con evento / senza evento) per le associazioni.
  static const int minDaysPerSide = 5;

  /// Fasce orarie, nell'ordine in cui mostrarle.
  static const List<String> dayParts = [
    'notte',
    'mattina',
    'pomeriggio',
    'sera',
  ];

  static String dayPartOf(DateTime t) {
    final h = t.hour;
    if (h < 6) return 'notte';
    if (h < 12) return 'mattina';
    if (h < 18) return 'pomeriggio';
    return 'sera';
  }

  /// [from] e [to] sono inclusi; null = nessun limite da quel lato.
  PatternReport analyze({
    required List<SeizureEvent> events,
    List<DailyCheckIn> checkIns = const [],
    List<DoseLog> doseLogs = const [],
    DateTime? from,
    DateTime? to,
  }) {
    bool inPeriod(DateTime t) =>
        (from == null || !t.isBefore(from)) && (to == null || !t.isAfter(to));

    final inRange = events.where((e) => inPeriod(e.startedAt)).toList()
      ..sort((a, b) => a.startedAt.compareTo(b.startedAt));
    final seizures = inRange.where((e) => e.kind == EventKind.seizure).toList();
    final auras = inRange.where((e) => e.kind == EventKind.aura).toList();

    // ---------------------------------------------------------- distribuzioni
    final months = _monthAxis(inRange, from, to);
    Map<DateTime, int> monthCounts(List<SeizureEvent> list) {
      final m = {for (final k in months) k: 0};
      for (final e in list) {
        final k = DateTime(e.startedAt.year, e.startedAt.month);
        m[k] = (m[k] ?? 0) + 1;
      }
      return Map.unmodifiable(m);
    }

    Map<String, int> dayPartCounts(List<SeizureEvent> list) {
      final m = {for (final p in dayParts) p: 0};
      for (final e in list) {
        final p = dayPartOf(e.startedAt);
        m[p] = m[p]! + 1;
      }
      return Map.unmodifiable(m);
    }

    Map<int, int> weekdayCounts(List<SeizureEvent> list) {
      final m = {for (var d = 1; d <= 7; d++) d: 0};
      for (final e in list) {
        m[e.startedAt.weekday] = m[e.startedAt.weekday]! + 1;
      }
      return Map.unmodifiable(m);
    }

    // ------------------------------------------------------ intervallo mediano
    Duration? median;
    if (seizures.length >= 2) {
      final gaps = [
        for (var i = 1; i < seizures.length; i++)
          seizures[i]
              .startedAt
              .difference(seizures[i - 1].startedAt)
              .inMicroseconds,
      ]..sort();
      final mid = gaps.length ~/ 2;
      final us = gaps.length.isOdd
          ? gaps[mid]
          : ((gaps[mid - 1] + gaps[mid]) / 2).round();
      median = Duration(microseconds: us);
    }

    // ------------------------------------------------- dosi prima dell'evento
    final notTaken =
        doseLogs.where((d) => d.status != DoseStatus.taken).toList();
    var missedBefore = 0;
    for (final e in inRange) {
      final windowStart = e.startedAt.subtract(const Duration(hours: 24));
      final hit = notTaken.any((d) =>
          !d.scheduledAt.isBefore(windowStart) &&
          d.scheduledAt.isBefore(e.startedAt));
      if (hit) missedBefore++;
    }

    // ------------------------------------------------------------ associazioni
    final enough = inRange.length >= minEvents;
    final associations = enough
        ? _associations(inRange, checkIns, from, to)
        : const <FactorAssociation>[];

    // ------------------------------------- circostanze annotate negli episodi
    final contextCounts = <String, int>{};
    for (final e in inRange) {
      for (final k in e.contextKeys) {
        contextCounts[k] = (contextCounts[k] ?? 0) + 1;
      }
    }

    return PatternReport(
      seizureCount: seizures.length,
      auraCount: auras.length,
      perMonth: monthCounts(seizures),
      perDayPart: dayPartCounts(seizures),
      perWeekday: weekdayCounts(seizures),
      auraPerMonth: monthCounts(auras),
      auraPerDayPart: dayPartCounts(auras),
      auraPerWeekday: weekdayCounts(auras),
      medianInterval: median,
      associations: List.unmodifiable(associations),
      eventContextCounts: Map.unmodifiable(contextCounts),
      missedDoseBeforeEventCount: missedBefore,
      enoughData: enough,
    );
  }

  /// Mesi da mostrare: dal primo al limite del periodo (o dal primo
  /// all'ultimo evento), inclusi i mesi senza eventi.
  static List<DateTime> _monthAxis(
      List<SeizureEvent> sorted, DateTime? from, DateTime? to) {
    DateTime? start = from ?? (sorted.isEmpty ? null : sorted.first.startedAt);
    DateTime? end = to ?? (sorted.isEmpty ? null : sorted.last.startedAt);
    if (start == null || end == null || end.isBefore(start)) return const [];
    // Un periodo aperto molto ampio non deve generare secoli di mesi vuoti.
    if ((end.year - start.year) * 12 + end.month - start.month > 600) {
      if (sorted.isEmpty) return const [];
      start = sorted.first.startedAt;
      end = sorted.last.startedAt;
    }
    final out = <DateTime>[];
    var m = DateTime(start.year, start.month);
    final last = DateTime(end.year, end.month);
    while (!m.isAfter(last)) {
      out.add(m);
      m = DateTime(m.year, m.month + 1);
    }
    return out;
  }

  static DateTime _day(DateTime t) => DateTime(t.year, t.month, t.day);

  static List<FactorAssociation> _associations(List<SeizureEvent> events,
      List<DailyCheckIn> checkIns, DateTime? from, DateTime? to) {
    final fromDay = from == null ? null : _day(from);
    final toDay = to == null ? null : _day(to);
    bool dayInPeriod(DateTime d) =>
        (fromDay == null || !d.isBefore(fromDay)) &&
        (toDay == null || !d.isAfter(toDay));

    // Solo i fattori del check-in: il contesto degli eventi esiste solo nei
    // giorni con evento e falserebbe il confronto.
    final factorsByDay = <DateTime, Set<String>>{};
    for (final c in checkIns) {
      final d = _day(c.day);
      if (!dayInPeriod(d)) continue;
      factorsByDay.putIfAbsent(d, () => <String>{}).addAll(c.factorKeys);
    }
    final checkInDays = factorsByDay.keys.toSet();
    final allEventDays = {for (final e in events) _day(e.startedAt)};
    // Si confrontano solo giorni con check-in da entrambe le parti.
    final eventDays = allEventDays.intersection(checkInDays);
    final otherDays = checkInDays.difference(allEventDays);

    if (eventDays.length < minDaysPerSide ||
        otherDays.length < minDaysPerSide) {
      return const [];
    }

    final keys = <String>{
      for (final d in eventDays) ...factorsByDay[d]!,
      for (final d in otherDays) ...factorsByDay[d]!,
    };
    final out = <FactorAssociation>[];
    for (final k in keys) {
      final onEvent =
          eventDays.where((d) => factorsByDay[d]!.contains(k)).length;
      final onOther =
          otherDays.where((d) => factorsByDay[d]!.contains(k)).length;
      out.add(FactorAssociation(
        factorKey: k,
        shareOnEventDays: onEvent / eventDays.length,
        shareOnOtherDays: onOther / otherDays.length,
        eventDays: eventDays.length,
        otherDays: otherDays.length,
        eventDaysWithFactor: onEvent,
        otherDaysWithFactor: onOther,
      ));
    }
    out.sort((a, b) {
      final c = b.difference.compareTo(a.difference);
      return c != 0 ? c : a.factorKey.compareTo(b.factorKey);
    });
    return out;
  }
}
