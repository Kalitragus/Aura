// Completezza dei testi di dominio, racconto e report in ucraino.
import 'package:aura/data/context_factors.dart';
import 'package:aura/data/descriptor_catalog.dart';
import 'package:aura/engine/event_narrator.dart';
import 'package:aura/engine/seizure_classifier.dart';
import 'package:aura/i18n/domain_uk.dart';
import 'package:aura/i18n/narrative_uk.dart';
import 'package:aura/i18n/report_uk.dart';
import 'package:aura/model/ilae.dart';
import 'package:aura/model/seizure_event.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const d = DomainStringsUk();
  const n = NarrativeStringsUk();
  const r = ReportStringsUk();

  test('ogni descrittore e fattore ha etichetta in entrambe le forme', () {
    for (final x in descriptorCatalog) {
      for (final w in [false, true]) {
        final l = d.descriptorLabel(x.key, witness: w);
        expect(l, isNot(x.key), reason: x.key);
        expect(l, isNotEmpty);
      }
      expect(d.familyLabel(x.family), isNot(x.family), reason: x.family);
    }
    for (final f in contextFactorCatalog) {
      expect(d.contextLabel(f.key), isNot(f.key), reason: f.key);
      expect(d.contextLabel(f.key, witness: true), isNot(f.key));
      expect(d.familyLabel(f.family), isNot(f.family), reason: f.family);
    }
  });

  test('conflitti, confidenza ed etichette ILAE', () {
    for (final c in ConflictCode.all) {
      expect(d.conflict(c), isNot(c));
    }
    for (final l in ConfidenceLevel.values) {
      expect(d.confidenceLabel(l), isNotEmpty);
    }
    for (final o in Onset.values) {
      for (final a in Awareness.values) {
        for (final m in MotorClass.values) {
          expect(
              d
                  .clinicalLabel(IlaeClass(onset: o, awareness: a, motor: m))
                  .toLowerCase(),
              contains('напад'));
        }
      }
    }
    expect(d.clinicalLabel(const IlaeClass(subtype: 'absence')), 'Абсанс');
    expect(r.shortDisclaimer,
        'Автоматична пропозиція, яку потрібно підтвердити з лікарем. Це не діагноз.');
  });

  test('racconto: frasi complete, neutro, senza ILAE né giudizi', () {
    const narrator = EventNarrator(n);
    for (final k in EventNarrator.narratedKeys) {
      if (k.startsWith('meds_') ||
          k.startsWith('missed_doses_') ||
          k.startsWith('aura_duration_')) {
        continue;
      }
      expect(n.phrase(k, Reporter.self), isNotNull, reason: k);
      expect(n.phrase(k, Reporter.witness), isNotNull, reason: k);
    }
    for (final f in contextFactorCatalog) {
      expect(n.contextPhrase(f.key), isNotNull, reason: f.key);
    }
    final start = DateTime(2026, 12, 22, 14, 30);
    final all = [
      for (final rep in Reporter.values)
        narrator
            .narrate(SeizureEvent(
              id: 'x',
              startedAt: start,
              reporter: rep,
              descriptorKeys: EventNarrator.narratedKeys.toSet(),
              contextKeys: contextFactorCatalog.map((f) => f.key).toSet(),
              endedAt: start.add(const Duration(minutes: 3)),
            ))
            .text
            .toLowerCase(),
    ].join(' ');
    for (final bad in [
      'фокальн', 'генералізован', 'тоніко', 'абсанс', 'діагноз', 'ilae',
      'епілеп', 'забу', 'пропуст', 'вина', //
      'втратив', 'втратила', 'помітив', 'помітила', 'спокійний', 'спокійна',
      'розгублений', 'розгублена', 'знепритомнів', 'знепритомніла',
    ]) {
      expect(all, isNot(contains(bad)), reason: bad);
    }
    expect(all, contains('3 хвилини'));
  });

  test('report: plurali ucraini', () {
    expect(r.interval(const Duration(days: 2)), '2 дні');
    expect(r.interval(const Duration(days: 5)), '5 днів');
    expect(r.interval(const Duration(days: 21)), '21 день');
    expect(r.eventContextItem('X', 1), 'X: у 1 епізоді');
    expect(r.eventsNone, contains('Жодної'.toLowerCase()));
  });
}
