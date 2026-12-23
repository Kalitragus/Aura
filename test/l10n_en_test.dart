// Completezza dei testi di dominio, report e racconto in inglese.
import 'package:aura/data/context_factors.dart';
import 'package:aura/data/descriptor_catalog.dart';
import 'package:aura/engine/seizure_classifier.dart';
import 'package:aura/i18n/domain_en.dart';
import 'package:aura/i18n/narrative_en.dart';
import 'package:aura/i18n/report_en.dart';
import 'package:aura/model/ilae.dart';
import 'package:aura/model/seizure_event.dart';
import 'package:flutter_test/flutter_test.dart';

const disclaimer = 'Automatically generated suggestion, to be confirmed by a '
    'physician. This is not a diagnosis.';

void main() {
  const d = DomainStringsEn();
  const n = NarrativeStringsEn();
  const r = ReportStringsEn();

  test('ogni descrittore e fattore ha etichetta inglese, in entrambe le forme',
      () {
    for (final desc in descriptorCatalog) {
      for (final w in [false, true]) {
        final l = d.descriptorLabel(desc.key, witness: w);
        expect(l, isNot(desc.key), reason: desc.key);
        expect(l, isNot(desc.labelNatural), reason: desc.key);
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

  test('conflitti, confidenza e classi ILAE', () {
    for (final c in ConflictCode.all) {
      expect(d.conflict(c), isNot(c));
    }
    for (final l in ConfidenceLevel.values) {
      expect(d.confidenceLabel(l), isNotEmpty);
    }
    for (final s in [
      'tonic_clonic', 'focal_to_bilateral_tonic_clonic', 'absence', //
      'myoclonic', 'atonic', 'tonic', 'clonic', 'focal_aware',
      'focal_impaired_awareness',
    ]) {
      expect(d.clinicalLabel(IlaeClass(subtype: s)), endsWith('seizure'));
    }
    for (final o in Onset.values) {
      for (final a in Awareness.values) {
        for (final m in MotorClass.values) {
          final l =
              d.clinicalLabel(IlaeClass(onset: o, awareness: a, motor: m));
          expect(l, contains('seizure'));
          expect(l, isNot(contains('Crisi')));
        }
      }
    }
    expect(
        d.clinicalLabel(const IlaeClass(
            onset: Onset.focal,
            awareness: Awareness.impaired,
            motor: MotorClass.motor)),
        'Focal impaired awareness motor seizure');
  });

  test('disclaimer del glossario nel report', () {
    expect(r.shortDisclaimer, disclaimer);
    expect(r.pageFooter(2, 5), 'Page 2 of 5. $disclaimer');
    expect(r.ilaeDisclaimer, contains('to be confirmed by a physician'));
    expect(r.ilaeDisclaimer, contains('This is not a diagnosis.'));
  });

  test('racconto: frasi per ogni chiave, neutro, senza ILAE né giudizi', () {
    const forbidden = [
      'focal', 'generalized', 'tonic', 'clonic', 'absence', 'atonic', //
      'myoclonic', 'diagnosis', ' he ', ' she ', ' his ', ' her ', 'himself',
      'herself', 'forgot', 'forgotten', 'skipped dose', 'missed', 'failed',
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
      for (final c in [null, 'missed_doses_one', 'missed_doses_more']) {
        final m = n.medications(w, c);
        if (m != null) texts.add(' $m ');
      }
    }
    texts.add(n.auraDuration('aura_duration_under_10s'));
    texts.add(n.duration(EventKind.seizure, const Duration(seconds: 125)));
    for (final t in texts) {
      for (final f in forbidden) {
        expect(t.toLowerCase().contains(f), isFalse, reason: '"$f" in "$t"');
      }
    }
    expect(n.duration(EventKind.seizure, const Duration(seconds: 125)),
        'It lasted about 2 minutes.');
    expect(n.opening(EventKind.seizure, DateTime(2026, 12, 22, 14, 30)),
        'Seizure on Tuesday 22 December 2026, at about 14:30.');
  });
}
