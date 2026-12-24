import 'dart:convert';

import 'package:aura/data/care_repository.dart';
import 'package:aura/engine/therapy_timeline.dart';
import 'package:aura/model/care.dart';
import 'package:aura/model/seizure_event.dart';
import 'package:aura/services/encrypted_store.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'data_fakes.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final to = DateTime(2026, 12, 24, 21);

  Medication med({DateTime? from}) => Medication(
        id: 'm',
        name: 'Farmaco',
        times: const [DayTime(8, 0), DayTime(20, 0)],
        periods: [
          MedicationPeriod(
              from: from, times: const [DayTime(8, 0), DayTime(20, 0)])
        ],
      );
  DoseLog log(int day, int hour, DoseStatus s) => DoseLog(
      medicationId: 'm',
      scheduledAt: DateTime(2026, 12, day, hour),
      status: s,
      loggedAt: DateTime(2026, 12, day, hour));
  SeizureEvent ev(int day, int hour, [EventKind k = EventKind.seizure]) =>
      SeizureEvent(
          id: '$day-$hour', startedAt: DateTime(2026, 12, day, hour), kind: k);

  group('linea del tempo', () {
    test('conta non prese e in ritardo; le non segnate restano a parte', () {
      final t = TherapyTimeline.build(
        events: [ev(22, 10)],
        medications: [med(from: DateTime(2026, 12, 20))],
        doseLogs: [
          log(21, 8, DoseStatus.taken),
          log(21, 20, DoseStatus.skipped),
          log(22, 8, DoseStatus.late),
        ],
        to: to,
      );
      expect(t.weekly, isFalse);
      expect(t.buckets, hasLength(TherapyTimeline.minDays));
      TimelineBucket day(int d) =>
          t.buckets.singleWhere((b) => b.start == DateTime(2026, 12, d));
      expect(day(21).doses.missedOrLate, 1);
      expect(day(21).doses.taken, 1);
      expect(day(22).doses.missedOrLate, 1);
      expect(day(22).doses.open, 1);
      expect(day(22).seizures, 1);
      expect(day(23).doses.missedOrLate, 0, reason: 'non segnata ≠ saltata');
      expect(day(23).doses.open, 2);
      // Prima che il farmaco fosse aggiunto non era previsto nulla.
      expect(day(19).doses.total, 0);
      // 24 ore prima delle 10 del 22: le 20 del 21 e le 8 del 22.
      final e = t.episodes.single.doses;
      expect((e.taken, e.late, e.skipped, e.open), (0, 1, 1, 0));
    });

    test('una dose non ancora in orario non è "non indicata"', () {
      final t = TherapyTimeline.build(
        events: const [],
        medications: [med(from: DateTime(2026, 12, 24))],
        to: DateTime(2026, 12, 24, 12),
      );
      expect(t.buckets.last.doses.open, 1);
    });

    test('24 ore prima di un episodio nel primo giorno del periodo', () {
      final t = TherapyTimeline.build(
        events: [ev(1, 6)],
        medications: [med(from: DateTime(2026, 11, 1))],
        from: DateTime(2026, 12, 1),
        to: to,
      );
      expect(t.episodes.single.doses.open, 2);
    });

    test('periodi lunghi a settimane: nessun episodio perso o doppio', () {
      final events = [
        for (var i = 0; i < 100; i++)
          SeizureEvent(
              id: '$i',
              startedAt: DateTime(2026, 9, 1 + i, 3),
              kind: i.isEven ? EventKind.seizure : EventKind.aura),
      ];
      final t = TherapyTimeline.build(events: events, to: to);
      expect(t.weekly, isTrue);
      expect(t.buckets.last.end, DateTime(2026, 12, 24));
      expect(t.buckets.fold(0, (n, b) => n + b.seizures), 50);
      expect(t.buckets.fold(0, (n, b) => n + b.auras), 50);
      for (var i = 1; i < t.buckets.length; i++) {
        final p = t.buckets[i - 1].end;
        expect(t.buckets[i].start, DateTime(p.year, p.month, p.day + 1));
      }
    });

    test('visibile dal primo episodio, anche senza farmaci', () {
      final t = TherapyTimeline.build(events: [ev(20, 9)], to: to);
      expect(t.isEmpty, isFalse);
      expect(t.hasDoses, isFalse);
      expect(TherapyTimeline.build(events: const [], to: to).isEmpty, isTrue);
    });
  });

  group('storico dei farmaci', () {
    late DateTime now;
    late MemorySecureKeyStore keys;
    CareRepository repo() => CareRepository(
        store:
            EncryptedJsonStore(CareRepository.storageKey, secureKeyStore: keys),
        clock: () => now);
    setUp(() {
      SharedPreferences.setMockInitialValues({});
      keys = MemorySecureKeyStore();
      now = DateTime(2026, 12, 10, 15);
    });
    List<int> hours(CareRepository r, int day) => [
          for (final d in r.dosesFor(DateTime(2026, 12, day)))
            d.scheduledAt.hour
        ];

    test('parte dal giorno in cui si aggiunge; i cambi valgono da oggi',
        () async {
      final r = repo();
      r.upsertMedication(Medication(
          id: 'm', name: 'F', times: const [DayTime(8, 0), DayTime(20, 0)]));
      expect(hours(r, 9), isEmpty);
      expect(hours(r, 10), [8, 20]);

      // La schermata salva una copia senza periodi, come qui.
      now = DateTime(2026, 12, 15, 9);
      r.upsertMedication(
          Medication(id: 'm', name: 'F', times: const [DayTime(9, 0)]));
      expect(hours(r, 14), [8, 20]);
      expect(hours(r, 15), [9]);

      now = DateTime(2026, 12, 20, 9);
      r.upsertMedication(Medication(
          id: 'm', name: 'F', times: const [DayTime(9, 0)], active: false));
      expect(hours(r, 19), [9]);
      expect(hours(r, 20), isEmpty);

      await r.flush();
      final again = repo();
      await again.load();
      expect(hours(again, 9), isEmpty);
      expect(hours(again, 14), [8, 20]);
      expect(hours(again, 19), [9]);
      expect(hours(again, 20), isEmpty);
    });

    test('farmaci già salvati: il giorno di inizio si ricava dall\'id', () {
      final created = DateTime(2026, 12, 18, 11);
      Map<String, dynamic> old(String id) => (jsonDecode(jsonEncode({
            'id': id,
            'name': 'F',
            'doseLabel': '',
            'times': [
              {'h': 8, 'm': 0}
            ],
            'active': true,
          })) as Map)
              .cast<String, dynamic>();
      final m = Medication.fromJson(old('${created.microsecondsSinceEpoch}'));
      expect(m.timesOn(DateTime(2026, 12, 17)), isEmpty);
      expect(m.timesOn(DateTime(2026, 12, 18)), hasLength(1));
      // Id non riconosciuto: meglio mostrare tutto che nascondere qualcosa.
      expect(
          Medication.fromJson(old('x')).timesOn(DateTime(2020)), hasLength(1));
    });
  });
}
