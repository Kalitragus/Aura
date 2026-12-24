// Completezza e coerenza dei testi in francese: dominio, matcher, report, racconto.
import 'package:aura/data/context_factors.dart';
import 'package:aura/data/descriptor_catalog.dart';
import 'package:aura/engine/seizure_classifier.dart';
import 'package:aura/engine/text_matcher.dart';
import 'package:aura/i18n/domain_fr.dart';
import 'package:aura/i18n/narrative_fr.dart';
import 'package:aura/i18n/report_fr.dart';
import 'package:aura/model/ilae.dart';
import 'package:aura/model/seizure_event.dart';
import 'package:flutter_test/flutter_test.dart';

const disclaimer =
    'Proposition automatique, à confirmer avec le médecin. Ce n\'est pas un diagnostic.';

void main() {
  const d = DomainStringsFr();
  const n = NarrativeStringsFr();
  const r = ReportStringsFr();
  const m = DescriptorMatcher(languageCode: 'fr');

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
      expect(d.familyLabel(f.family), isNot(f.family));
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
    expect(keys('j\'ai perdu connaissance et je suis tombée'),
        contains('fainted'));
    expect(keys('Il ne répondait pas quand je l\'appelais'),
        contains('unresponsive_to_name'));
    expect(keys('j’avais mal au cœur'), contains('rising_stomach'));
    expect(keys('tout son corps tremblait'), contains('jerking_rhythmic'));
    expect(keys('je ne me souviens de rien'), contains('confusion_memory_gap'));
    expect(keys('je n\'ai pas perdu connaissance'), isNot(contains('fainted')));
    expect(
        m.negatedKeys('je n\'ai pas perdu connaissance'), contains('fainted'));
    expect(keys('elle ne tremblait pas'), isNot(contains('jerking_rhythmic')));
    expect(
        m.negatedKeys('elle ne tremblait pas'), contains('jerking_rhythmic'));
    expect(keys('sans convulsions'), isNot(contains('stiffen_then_jerk')));
    expect(m.negatedKeys('sans convulsions'), contains('stiffen_then_jerk'));
    expect(
        m
            .matchContextFactors('j\'avais mal dormi et c\'est le ramadan')
            .map((c) => c.factorKey),
        containsAll(['sleep_short', 'missed_meal']));
    expect(m.matchContextFactors('je n\'ai pas dormi').map((c) => c.factorKey),
        containsAll(['sleep_short']));
    expect(
        m
            .matchContextFactors('j\'ai oublié mes médicaments')
            .map((c) => c.factorKey),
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
      expect(label, startsWith('Crise '));
      labels.add(label);
    }
    expect(labels, hasLength(9));
    for (final o in Onset.values) {
      for (final a in Awareness.values) {
        for (final mo in MotorClass.values) {
          expect(d.clinicalLabel(IlaeClass(onset: o, awareness: a, motor: mo)),
              startsWith('Crise '));
        }
      }
    }
    expect(
        d.clinicalLabel(const IlaeClass(
            onset: Onset.focal,
            awareness: Awareness.impaired,
            motor: MotorClass.motor)),
        'Crise focale motrice avec altération de la conscience');
    expect(
        d.clinicalLabel(
            const IlaeClass(onset: Onset.unknown, motor: MotorClass.nonMotor)),
        'Crise non motrice à début inconnu');
    expect(
        d.clinicalLabel(const IlaeClass(
            onset: Onset.generalized, awareness: Awareness.aware)),
        'Crise généralisée avec conscience préservée');
    expect(
        d.clinicalLabel(
            const IlaeClass(subtype: 'focal_to_bilateral_tonic_clonic')),
        'Crise focale évoluant vers une crise bilatérale tonico-clonique');
  });

  test('report: disclaimer, plurali e numeri', () {
    expect(r.shortDisclaimer, disclaimer);
    expect(r.pageFooter(2, 5), 'Page 2 sur 5. $disclaimer');
    expect(r.ilaeDisclaimer, contains('à confirmer avec le médecin'));
    expect(r.ilaeDisclaimer, contains('Ce n\'est pas un diagnostic.'));
    expect(r.ilaeDisclaimer, contains('ILAE 2017'));
    expect(r.eventContextItem('X', 1), 'X\u00A0: dans 1 épisode');
    expect(r.eventContextItem('X', 3), 'X\u00A0: dans 3 épisodes');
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
      'généralis',
      'tonique',
      'clonique',
      'absence',
      'myoclon',
      'diagnosti',
      'oubli',
      'manqué',
      ' il a ',
      ' elle a ',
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
        'La durée a été d\'environ 2 minutes.');
    expect(n.opening(EventKind.seizure, DateTime(2026, 12, 22, 14, 30)),
        'Crise du mardi 22 décembre 2026, vers 14:30.');
    expect(n.opening(EventKind.seizure, DateTime(2026, 5, 1, 1, 5)),
        'Crise du vendredi 1er mai 2026, vers 01:05.');
  });
}
