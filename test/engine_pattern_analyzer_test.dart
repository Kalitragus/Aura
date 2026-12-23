import 'package:flutter_test/flutter_test.dart';
import 'package:aura/engine/pattern_analyzer.dart';
import 'package:aura/model/care.dart';
import 'package:aura/model/seizure_event.dart';

var _id = 0;
SeizureEvent ev(DateTime t,
        {EventKind kind = EventKind.seizure, Set<String>? ctx}) =>
    SeizureEvent(id: 'e${_id++}', startedAt: t, kind: kind, contextKeys: ctx);

void main() {
  const analyzer = PatternAnalyzer();

  test('nessun evento → report vuoto, dati insufficienti', () {
    final r = analyzer.analyze(events: const []);
    expect(r.seizureCount, 0);
    expect(r.auraCount, 0);
    expect(r.enoughData, isFalse);
    expect(r.medianInterval, isNull);
    expect(r.associations, isEmpty);
    expect(r.eventContextCounts, isEmpty);
    expect(r.perMonth, isEmpty);
    expect(r.perDayPart.keys, PatternAnalyzer.dayParts);
    expect(r.perDayPart.values.every((v) => v == 0), isTrue);
    expect(r.perWeekday.keys, [1, 2, 3, 4, 5, 6, 7]);
  });

  test('sotto 3 eventi enoughData è false', () {
    final r = analyzer.analyze(events: [
      ev(DateTime(2026, 1, 1, 10)),
      ev(DateTime(2026, 1, 5, 10), kind: EventKind.aura),
    ]);
    expect(r.enoughData, isFalse);
    final r3 = analyzer.analyze(events: [
      ev(DateTime(2026, 1, 1, 10)),
      ev(DateTime(2026, 1, 5, 10), kind: EventKind.aura),
      ev(DateTime(2026, 1, 9, 10)),
    ]);
    expect(r3.enoughData, isTrue);
  });

  test('crisi e aure contate separatamente, bozze incluse', () {
    final r = analyzer.analyze(events: [
      ev(DateTime(2026, 1, 1, 10)), // bozza vuota: conta comunque
      ev(DateTime(2026, 1, 2, 10)),
      ev(DateTime(2026, 1, 3, 10), kind: EventKind.aura),
    ]);
    expect(r.seizureCount, 2);
    expect(r.auraCount, 1);
    expect(r.totalEvents, 3);
    expect(r.perDayPart['mattina'], 2);
    expect(r.auraPerDayPart['mattina'], 1);
  });

  test('fasce orarie: 0-6 notte, 6-12 mattina, 12-18 pomeriggio, 18-24 sera',
      () {
    expect(PatternAnalyzer.dayPartOf(DateTime(2026, 1, 1, 0, 0)), 'notte');
    expect(PatternAnalyzer.dayPartOf(DateTime(2026, 1, 1, 5, 59)), 'notte');
    expect(PatternAnalyzer.dayPartOf(DateTime(2026, 1, 1, 6, 0)), 'mattina');
    expect(PatternAnalyzer.dayPartOf(DateTime(2026, 1, 1, 11, 59)), 'mattina');
    expect(PatternAnalyzer.dayPartOf(DateTime(2026, 1, 1, 12)), 'pomeriggio');
    expect(
        PatternAnalyzer.dayPartOf(DateTime(2026, 1, 1, 17, 59)), 'pomeriggio');
    expect(PatternAnalyzer.dayPartOf(DateTime(2026, 1, 1, 18)), 'sera');
    expect(PatternAnalyzer.dayPartOf(DateTime(2026, 1, 1, 23, 59)), 'sera');

    final r = analyzer.analyze(events: [
      ev(DateTime(2026, 1, 1, 3)),
      ev(DateTime(2026, 1, 2, 4)),
      ev(DateTime(2026, 1, 3, 13)),
      ev(DateTime(2026, 1, 4, 20)),
    ]);
    expect(
        r.perDayPart, {'notte': 2, 'mattina': 0, 'pomeriggio': 1, 'sera': 1});
  });

  test('giorni della settimana 1..7', () {
    // 5 gennaio 2026 = lunedì, 11 gennaio 2026 = domenica
    final r = analyzer.analyze(events: [
      ev(DateTime(2026, 1, 5, 10)),
      ev(DateTime(2026, 1, 11, 10)),
      ev(DateTime(2026, 1, 12, 10)),
    ]);
    expect(r.perWeekday[1], 2);
    expect(r.perWeekday[7], 1);
  });

  test('per mese: primo del mese, mesi vuoti a zero', () {
    final r = analyzer.analyze(events: [
      ev(DateTime(2026, 1, 15)),
      ev(DateTime(2026, 3, 2)),
      ev(DateTime(2026, 3, 20)),
    ]);
    expect(r.perMonth, {
      DateTime(2026, 1): 1,
      DateTime(2026, 2): 0,
      DateTime(2026, 3): 2,
    });
  });

  test('intervallo mediano fra crisi (dispari e pari), aure escluse', () {
    final odd = analyzer.analyze(events: [
      ev(DateTime(2026, 1, 1)),
      ev(DateTime(2026, 1, 2)), // +1 g
      ev(DateTime(2026, 1, 5), kind: EventKind.aura), // ignorata
      ev(DateTime(2026, 1, 12)), // +10 g
      ev(DateTime(2026, 1, 15)), // +3 g
    ]);
    expect(odd.medianInterval, const Duration(days: 3));

    final even = analyzer.analyze(events: [
      ev(DateTime(2026, 1, 1)),
      ev(DateTime(2026, 1, 3)), // +2
      ev(DateTime(2026, 1, 7)), // +4
    ]);
    expect(even.medianInterval, const Duration(days: 3));

    final one = analyzer.analyze(events: [ev(DateTime(2026, 1, 1))]);
    expect(one.medianInterval, isNull);
  });

  test('periodo from/to inclusivo', () {
    final events = [
      ev(DateTime(2026, 1, 1)),
      ev(DateTime(2026, 2, 1)),
      ev(DateTime(2026, 3, 1)),
    ];
    final r = analyzer.analyze(
        events: events, from: DateTime(2026, 2, 1), to: DateTime(2026, 3, 1));
    expect(r.seizureCount, 2);
    expect(r.perMonth.keys, [DateTime(2026, 2), DateTime(2026, 3)]);
  });

  group('associazioni', () {
    List<DailyCheckIn> checkIns(int n, {Set<String> f = const {}}) => [
          for (var i = 0; i < n; i++)
            DailyCheckIn(day: DateTime(2026, 6, 1 + i), factorKeys: {...f}),
        ];
    List<SeizureEvent> eventsOn(int n, {Set<String> ctx = const {}}) => [
          for (var i = 0; i < n; i++)
            ev(DateTime(2026, 5, 1 + i, 9), ctx: {...ctx}),
        ];

    test('sotto soglia (4 giorni con evento) → nessuna associazione', () {
      final r = analyzer.analyze(
          events: eventsOn(4, ctx: {'sleep_short'}), checkIns: checkIns(10));
      expect(r.enoughData, isTrue);
      expect(r.associations, isEmpty);
    });

    test('sotto soglia (4 altri giorni) → nessuna associazione', () {
      final r = analyzer.analyze(
          events: eventsOn(6, ctx: {'sleep_short'}), checkIns: checkIns(4));
      expect(r.associations, isEmpty);
    });

    test(
        '5 e 5: solo giorni con check-in da entrambe le parti, solo fattori '
        'del check-in', () {
      final events = [
        ...eventsOn(3, ctx: {'stress'}), // 1-3 maggio
        ev(DateTime(2026, 5, 4, 9)),
        ev(DateTime(2026, 5, 5, 9)),
        // secondo evento nello stesso giorno: il giorno conta una volta
        ev(DateTime(2026, 5, 5, 20), ctx: {'stress'}),
        // giorno con evento ma senza check-in: escluso dal confronto
        ev(DateTime(2026, 5, 6, 9), ctx: {'sleep_short'}),
      ];
      final ci = [
        for (var i = 1; i <= 5; i++)
          DailyCheckIn(
              day: DateTime(2026, 5, i),
              factorKeys: i <= 4 ? {'sleep_short'} : {}),
        ...checkIns(4),
        DailyCheckIn(day: DateTime(2026, 6, 5), factorKeys: {'sleep_short'}),
      ];
      final r = analyzer.analyze(events: events, checkIns: ci);
      final sleep =
          r.associations.firstWhere((a) => a.factorKey == 'sleep_short');
      expect(sleep.eventDays, 5);
      expect(sleep.otherDays, 5);
      expect(sleep.eventDaysWithFactor, 4);
      expect(sleep.shareOnEventDays, closeTo(0.8, 1e-9));
      expect(sleep.otherDaysWithFactor, 1);
      expect(sleep.shareOnOtherDays, closeTo(0.2, 1e-9));
      // Il contesto degli eventi non entra nel confronto…
      expect(r.associations.map((a) => a.factorKey), ['sleep_short']);
      // …ma resta come conteggio semplice, per episodio.
      expect(r.eventContextCounts, {'stress': 4, 'sleep_short': 1});
    });

    test('contesto annotato solo dopo gli episodi: niente "100% vs 0%"', () {
      // Prima: lo stress annotato dopo ogni episodio contro check-in senza
      // stress dava 100% vs 0%, solo perché la domanda si pone dopo un
      // episodio.
      final r = analyzer.analyze(
        events: eventsOn(5, ctx: {'stress'}),
        checkIns: checkIns(5),
      );
      expect(r.enoughData, isTrue);
      expect(r.associations, isEmpty);
      expect(r.eventContextCounts, {'stress': 5});
    });

    test('4 giorni con evento e check-in → sotto soglia', () {
      final r = analyzer.analyze(
        events: eventsOn(5),
        checkIns: [
          for (var i = 1; i <= 4; i++)
            DailyCheckIn(day: DateTime(2026, 5, i), factorKeys: {'stress'}),
          ...checkIns(6),
        ],
      );
      expect(r.associations, isEmpty);
    });

    test('eventContextCounts rispetta il periodo', () {
      final r = analyzer.analyze(
        events: [
          ev(DateTime(2026, 1, 10), ctx: {'stress'}),
          ev(DateTime(2026, 2, 10), ctx: {'stress', 'alcohol'}),
        ],
        from: DateTime(2026, 2, 1),
      );
      expect(r.eventContextCounts, {'stress': 1, 'alcohol': 1});
    });
  });

  test('dose saltata o in ritardo nelle 24h prima dell\'evento', () {
    final events = [
      ev(DateTime(2026, 1, 10, 12)),
      ev(DateTime(2026, 1, 20, 12)),
      ev(DateTime(2026, 1, 30, 12)),
    ];
    DoseLog log(DateTime at, DoseStatus s) =>
        DoseLog(medicationId: 'm', scheduledAt: at, status: s, loggedAt: at);
    final r = analyzer.analyze(events: events, doseLogs: [
      log(DateTime(2026, 1, 9, 20), DoseStatus.skipped), // 16h prima: sì
      log(DateTime(2026, 1, 19, 8), DoseStatus.taken), // presa: no
      log(DateTime(2026, 1, 28, 8), DoseStatus.late), // >24h prima: no
      log(DateTime(2026, 1, 30, 13), DoseStatus.skipped), // dopo: no
    ]);
    expect(r.missedDoseBeforeEventCount, 1);
  });
}
