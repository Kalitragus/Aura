// Completezza dei testi di dominio, del racconto e del report in cinese.
import 'dart:io';

import 'package:aura/data/context_factors.dart';
import 'package:aura/data/descriptor_catalog.dart';
import 'package:aura/engine/event_narrator.dart';
import 'package:aura/engine/seizure_classifier.dart';
import 'package:aura/engine/text_matcher.dart';
import 'package:aura/i18n/domain_zh.dart';
import 'package:aura/i18n/narrative_zh.dart';
import 'package:aura/i18n/report_zh.dart';
import 'package:aura/model/ilae.dart';
import 'package:aura/model/seizure_event.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const d = DomainStringsZh();
  const n = NarrativeStringsZh();
  const r = ReportStringsZh();

  test('ogni descrittore e fattore ha etichetta in entrambe le forme', () {
    for (final x in descriptorCatalog) {
      for (final w in [false, true]) {
        final l = d.descriptorLabel(x.key, witness: w);
        expect(l.isNotEmpty && l != x.key, isTrue, reason: x.key);
      }
      expect(d.familyLabel(x.family), isNot(x.family));
      expect(d.descriptorSynonyms(x.key), isNotEmpty, reason: x.key);
    }
    for (final f in contextFactorCatalog) {
      for (final w in [false, true]) {
        final l = d.contextLabel(f.key, witness: w);
        expect(l.isNotEmpty && l != f.key, isTrue, reason: f.key);
      }
      expect(d.familyLabel(f.family), isNot(f.family));
      expect(d.contextSynonyms(f.key), isNotEmpty, reason: f.key);
    }
  });

  test('conflitti, confidenza ed etichette ILAE', () {
    for (final c in ConflictCode.all) {
      expect(d.conflict(c), isNot(c));
    }
    for (final l in ConfidenceLevel.values) {
      expect(d.confidenceLabel(l), isNotEmpty);
    }
    for (final st in [
      null,
      'tonic_clonic',
      'focal_to_bilateral_tonic_clonic',
      'absence',
      'myoclonic',
      'atonic',
      'tonic',
      'clonic',
      'focal_aware',
      'focal_impaired_awareness',
    ]) {
      for (final on in Onset.values) {
        final label = d.clinicalLabel(IlaeClass(onset: on, subtype: st));
        expect(label, contains('发作'), reason: '$st $on');
      }
    }
    expect(r.shortDisclaimer, '自动生成的建议，需经医生确认。这不是诊断。');
  });

  test('racconto: ogni chiave ha frase, senza termini ILAE né colpa', () {
    const banned = ['局灶', '全面性', '强直-阵挛', '失神', '诊断', '他', '她', '忘', '漏', '错过'];
    final texts = <String>[
      for (final k in EventNarrator.narratedKeys)
        for (final who in Reporter.values)
          if (n.phrase(k, who) case final p?) p,
      for (final f in contextFactorCatalog) n.contextPhrase(f.key)!,
      for (final k in ['meds_missed_today', 'meds_missed_yesterday'])
        for (final c in ['missed_doses_one', 'missed_doses_more', null])
          n.medications(k, c)!,
      n.medications('meds_taken_regularly', null)!,
      n.medications('meds_missed_unknown', null)!,
    ];
    for (final t in texts) {
      for (final b in banned) {
        expect(t.contains(b), isFalse, reason: '"$t" contiene $b');
      }
    }
    expect(n.opening(EventKind.seizure, DateTime(2026, 12, 22, 14, 30)),
        '发作：2026年12月22日星期二，约14:30。');
  });

  test('matcher cinese: sottostringhe e negazione', () {
    const m = DescriptorMatcher(languageCode: 'zh', strings: d);
    final keys = m.match('我闻到一股怪味，然后晕倒了').map((s) => s.descriptorKey);
    expect(keys, containsAll(['strange_smell', 'fainted']));
    expect(m.negatedKeys('我没有晕倒'), contains('fainted'));
    expect(m.match('我没有晕倒').map((s) => s.descriptorKey),
        isNot(contains('fainted')));
  });

  test('ogni carattere cinese è nel font ridotto', () {
    final allowed = File('assets/fonts/NotoSansSC-subset-unicodes.txt')
        .readAsStringSync()
        .split(RegExp(r'[,\s]+'))
        .where((s) => s.startsWith('U+'))
        .map((s) => int.parse(s.substring(2), radix: 16))
        .toSet();
    for (final f in ['domain_zh', 'narrative_zh', 'report_zh']) {
      final src = File('lib/i18n/$f.dart').readAsStringSync();
      for (final ch in src.runes) {
        if (ch < 0x2E80) continue;
        expect(allowed.contains(ch), isTrue,
            reason: '$f: U+${ch.toRadixString(16)}');
      }
    }
  });
}
