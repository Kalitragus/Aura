import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:aura/data/descriptor_catalog.dart';
import 'package:aura/engine/seizure_classifier.dart';
import 'package:aura/model/ilae.dart';

/// Proprietà che devono valere per QUALSIASI combinazione di descrittori, non
/// solo per i casi scritti a mano. Le combinazioni sono generate con un seme
/// fisso: il test è deterministico e ripetibile.
void main() {
  const classifier = SeizureClassifier();
  const contextFamilies = {
    "Stato d'animo",
    'Durata aura',
    'Confusione',
    'Farmaci',
    'Dosi saltate',
  };

  final clinicalKeys = [
    for (final d in descriptorCatalog)
      if (!contextFamilies.contains(d.family)) d.key,
  ];
  final contextKeys = [
    for (final d in descriptorCatalog)
      if (contextFamilies.contains(d.family)) d.key,
  ];

  final rng = Random(2017);
  List<String> sample(List<String> pool, int maxLen) {
    final n = 1 + rng.nextInt(maxLen);
    return ([...pool]..shuffle(rng)).take(n).toList();
  }

  final combos = List.generate(500, (_) => sample(clinicalKeys, 6));

  test(
      'il contesto (umore, farmaci, durata, confusione) non cambia mai la proposta',
      () {
    for (final keys in combos) {
      final base = classifier.classify(keys);
      final withContext =
          classifier.classify([...keys, ...sample(contextKeys, 4)]);
      expect(withContext.primary, base.primary, reason: '$keys');
      expect(withContext.confidence, base.confidence, reason: '$keys');
    }
  });

  test('l\'ordine dei descrittori è irrilevante', () {
    for (final keys in combos) {
      final a = classifier.classify(keys);
      final b = classifier.classify(keys.reversed);
      expect(b.primary, a.primary, reason: '$keys');
      expect(b.confidence, a.confidence, reason: '$keys');
    }
  });

  test('confidenza sempre in [0, max]', () {
    for (final keys in combos) {
      final c = classifier.classify(keys).confidence;
      expect(c, inInclusiveRange(0.0, SeizureClassifier.maxConfidence),
          reason: '$keys');
    }
  });

  test('il sottotipo non contraddice mai le dimensioni che implica', () {
    for (final keys in combos) {
      final p = classifier.classify(keys).primary;
      switch (p.subtype) {
        case 'tonic_clonic':
          expect(p.onset, Onset.generalized, reason: '$keys');
          expect(p.motor, MotorClass.motor, reason: '$keys');
        case 'focal_to_bilateral_tonic_clonic':
          expect(p.onset, Onset.focal, reason: '$keys');
          expect(p.motor, MotorClass.motor, reason: '$keys');
        case 'absence':
          expect(p.onset, Onset.generalized, reason: '$keys');
          expect(p.motor, MotorClass.nonMotor, reason: '$keys');
        case 'focal_aware':
          expect(p.awareness, Awareness.aware, reason: '$keys');
        case 'focal_impaired_awareness':
          expect(p.awareness, Awareness.impaired, reason: '$keys');
      }
    }
  });

  test('le alternative non ripetono la proposta principale', () {
    for (final keys in combos) {
      final r = classifier.classify(keys);
      expect(r.alternatives, isNot(contains(r.primary)), reason: '$keys');
      expect(r.alternatives.length, lessThanOrEqualTo(2), reason: '$keys');
    }
  });

  test('con un\'aura focale non si propone mai un esordio generalizzato', () {
    final focalAuras = [
      for (final d in descriptorCatalog)
        if (d.phase == SeizurePhase.aura && d.onsetHint == Onset.focal) d.key,
    ];
    for (final keys in combos) {
      final r = classifier
          .classify([...keys, focalAuras[rng.nextInt(focalAuras.length)]]);
      if (r.confidence == 0) continue;
      expect(r.primary.onset, isNot(Onset.generalized), reason: '$keys');
    }
  });

  test('un solo descrittore non arriva mai a confidenza alta', () {
    for (final key in clinicalKeys) {
      expect(classifier.classify([key]).level, isNot(ConfidenceLevel.high),
          reason: key);
    }
  });
}
