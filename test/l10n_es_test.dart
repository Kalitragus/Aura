// Completezza e coerenza dei testi in spagnolo: dominio, matcher, report, racconto.
import 'package:aura/data/context_factors.dart';
import 'package:aura/data/descriptor_catalog.dart';
import 'package:aura/engine/seizure_classifier.dart';
import 'package:aura/engine/text_matcher.dart';
import 'package:aura/i18n/domain_es.dart';
import 'package:aura/i18n/narrative_es.dart';
import 'package:aura/i18n/report_es.dart';
import 'package:aura/model/ilae.dart';
import 'package:aura/model/seizure_event.dart';
import 'package:flutter_test/flutter_test.dart';

const disclaimer =
    'Propuesta automática, por confirmar con el médico. No es un diagnóstico.';

void main() {
  const d = DomainStringsEs();
  const n = NarrativeStringsEs();
  const r = ReportStringsEs();
  const m = DescriptorMatcher(languageCode: 'es');

  test('ogni descrittore e fattore ha etichetta, in entrambe le forme', () {
    for (final desc in descriptorCatalog) {
      for (final w in [false, true]) {
        final label = d.descriptorLabel(desc.key, witness: w);
        expect(label, isNot(desc.key), reason: desc.key);
        // Numeri conservati (secondi, minuti, giorni).
        final digits = RegExp(r'\d+');
        expect(digits.allMatches(label).map((x) => x[0]).toList(),
            digits.allMatches(desc.labelNatural).map((x) => x[0]).toList(),
            reason: desc.key);
      }
      expect(d.familyLabel(desc.family), isNot(desc.family));
      expect(d.descriptorSynonyms(desc.key), isNotEmpty, reason: desc.key);
    }
    for (final f in contextFactorCatalog) {
      for (final w in [false, true]) {
        expect(d.contextLabel(f.key, witness: w), isNot(f.key));
      }
      // "Ambiente" si scrive uguale in italiano e in spagnolo.
      if (f.family != 'Ambiente') {
        expect(d.familyLabel(f.family), isNot(f.family));
      }
      expect(d.contextSynonyms(f.key), isNotEmpty, reason: f.key);
    }
  });

  test('ogni sinonimo, scritto da solo, propone la propria voce', () {
    final wrong = <String>[];
    for (final desc in descriptorCatalog) {
      for (final s in d.descriptorSynonyms(desc.key)) {
        final keys = m.match(s, families: {desc.family}, limit: 20);
        if (!keys.any((k) => k.descriptorKey == desc.key)) {
          wrong.add('${desc.key}: $s');
        }
      }
    }
    for (final f in contextFactorCatalog) {
      for (final s in d.contextSynonyms(f.key)) {
        final keys = m.matchContextFactors(s, limit: 20);
        if (!keys.any((k) => k.factorKey == f.key)) wrong.add('${f.key}: $s');
      }
    }
    expect(wrong, isEmpty);
  });

  test('frasi parlate: proposte e negazioni', () {
    List<String> keys(String t) =>
        m.match(t, limit: 20).map((s) => s.descriptorKey).toList();
    expect(keys('perdí el conocimiento y me caí'), contains('fainted'));
    expect(keys('No respondía cuando le hablaba'),
        contains('unresponsive_to_name'));
    expect(keys('sentí un olor a quemado'), contains('strange_smell'));
    expect(keys('empezó a convulsionar'), contains('stiffen_then_jerk'));
    expect(keys('no me acuerdo de nada'), contains('confusion_memory_gap'));
    expect(keys('no perdí el conocimiento'), isNot(contains('fainted')));
    expect(m.negatedKeys('no perdí el conocimiento'), contains('fainted'));
    expect(keys('no temblaba'), isNot(contains('jerking_rhythmic')));
    expect(m.negatedKeys('no temblaba'), contains('jerking_rhythmic'));
    expect(keys('sin convulsiones'), isNot(contains('stiffen_then_jerk')));
    expect(m.negatedKeys('sin convulsiones'), contains('stiffen_then_jerk'));
    expect(
        m
            .matchContextFactors('no había dormido y tomé unos tragos')
            .map((c) => c.factorKey),
        containsAll(['sleep_short', 'alcohol']));
    expect(m.matchContextFactors('no dormí').map((c) => c.factorKey),
        containsAll(['sleep_short']));
    expect(
        m.matchContextFactors('olvidé las pastillas').map((c) => c.factorKey),
        containsAll(['dose_missed_recent']));
  });

  test('conflitti, confidenza e classi ILAE', () {
    for (final c in ConflictCode.all) {
      expect(d.conflict(c), isNot(c));
    }
    final levels = ConfidenceLevel.values.map(d.confidenceLabel).toSet();
    expect(levels, hasLength(ConfidenceLevel.values.length));
    final labels = <String>{};
    for (final s in [
      'tonic_clonic', 'focal_to_bilateral_tonic_clonic', 'absence', //
      'myoclonic', 'atonic', 'tonic', 'clonic', 'focal_aware',
      'focal_impaired_awareness',
    ]) {
      final label = d.clinicalLabel(IlaeClass(subtype: s));
      expect(label, startsWith('Crisis '));
      labels.add(label);
    }
    expect(labels, hasLength(9));
    for (final o in Onset.values) {
      for (final a in Awareness.values) {
        for (final mo in MotorClass.values) {
          expect(d.clinicalLabel(IlaeClass(onset: o, awareness: a, motor: mo)),
              startsWith('Crisis '));
        }
      }
    }
    expect(
        d.clinicalLabel(const IlaeClass(
            onset: Onset.focal,
            awareness: Awareness.impaired,
            motor: MotorClass.motor)),
        'Crisis focal motora con alteración de la conciencia');
    expect(
        d.clinicalLabel(
            const IlaeClass(onset: Onset.unknown, motor: MotorClass.nonMotor)),
        'Crisis no motora de inicio desconocido');
    expect(
        d.clinicalLabel(const IlaeClass(
            onset: Onset.generalized, awareness: Awareness.aware)),
        'Crisis generalizada con conciencia preservada');
    expect(
        d.clinicalLabel(
            const IlaeClass(subtype: 'focal_to_bilateral_tonic_clonic')),
        'Crisis focal con evolución a bilateral tónico-clónica');
  });

  test('report: disclaimer, plurali e numeri', () {
    expect(r.shortDisclaimer, disclaimer);
    expect(r.pageFooter(2, 5), 'Página 2 de 5. $disclaimer');
    expect(r.ilaeDisclaimer, contains('por confirmar con el médico'));
    expect(r.ilaeDisclaimer, contains('No es un diagnóstico.'));
    expect(r.ilaeDisclaimer, contains('ILAE 2017'));
    expect(r.eventContextItem('X', 1), 'X: en 1 episodio');
    expect(r.eventContextItem('X', 3), 'X: en 3 episodios');
    for (final c in [0, 1, 4]) {
      expect(r.missedDoseBeforeEvents(c), contains(': $c.'));
      expect(r.missedDoseBeforeEvents(c), contains('24'));
    }
    expect(r.eventColumns, hasLength(13));
    expect(r.associationsNotEnough, contains('5'));
    // Le quattro fasce orarie restano distinguibili.
    final parts = ['notte', 'mattina', 'pomeriggio', 'sera'];
    expect(
        parts.map((p) => r.dayPart(p).split(' (').first).toSet(), hasLength(4));
  });

  test('racconto: frasi per ogni chiave, neutro, senza ILAE né giudizi', () {
    const forbidden = [
      'focal',
      'generaliz',
      'tónic',
      'clónic',
      'ausencia',
      'mioclón',
      'diagnóst',
      'olvid',
      'salt',
      ' él ',
      ' ella ',
    ];
    final texts = <String>[];
    for (final desc in descriptorCatalog) {
      for (final rep in Reporter.values) {
        final p = n.phrase(desc.key, rep);
        if (p != null) texts.add(' $p ');
      }
    }
    for (final f in contextFactorCatalog) {
      final p = n.contextPhrase(f.key);
      expect(p, isNotNull, reason: f.key);
      texts.add(' $p ');
    }
    for (final w in [
      'meds_taken_regularly', 'meds_missed_unknown', 'meds_missed_today', //
      'meds_missed_yesterday', 'meds_missed_2_3_days',
      'meds_missed_multiple_days',
    ]) {
      for (final c in [
        null, 'missed_doses_one', 'missed_doses_two', 'missed_doses_more', //
      ]) {
        final t = n.medications(w, c);
        if (t != null) texts.add(' $t ');
      }
    }
    for (final t in texts) {
      for (final f in forbidden) {
        expect(t.toLowerCase().contains(f), isFalse, reason: '"$f" in "$t"');
      }
    }
    expect(n.duration(EventKind.seizure, const Duration(seconds: 125)),
        'Duró aproximadamente 2 minutos.');
    expect(n.opening(EventKind.seizure, DateTime(2026, 12, 22, 14, 30)),
        'Crisis del martes 22 de diciembre de 2026, alrededor de las 14:30.');
    expect(n.opening(EventKind.seizure, DateTime(2026, 5, 1, 1, 5)),
        'Crisis del viernes 1 de mayo de 2026, alrededor de la 01:05.');
  });
}
