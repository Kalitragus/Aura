// Completezza dei testi arabi (domain, report, racconto).
import 'package:aura/data/context_factors.dart';
import 'package:aura/data/descriptor_catalog.dart';
import 'package:aura/engine/event_narrator.dart';
import 'package:aura/engine/seizure_classifier.dart';
import 'package:aura/i18n/domain_ar.dart';
import 'package:aura/i18n/narrative_ar.dart';
import 'package:aura/i18n/report_ar.dart';
import 'package:aura/model/ilae.dart';
import 'package:aura/model/seizure_event.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const d = DomainStringsAr();
  const r = ReportStringsAr();
  const disclaimer = 'اقتراح تلقائي، يجب تأكيده مع الطبيب. هذا ليس تشخيصاً.';

  test('ogni descrittore e fattore ha etichetta in entrambe le forme', () {
    for (final x in descriptorCatalog) {
      for (final w in [false, true]) {
        final l = d.descriptorLabel(x.key, witness: w);
        expect(l.isNotEmpty && l != x.key, isTrue, reason: x.key);
      }
      expect(d.familyLabel(x.family), isNot(x.family), reason: x.family);
    }
    for (final f in contextFactorCatalog) {
      for (final w in [false, true]) {
        final l = d.contextLabel(f.key, witness: w);
        expect(l.isNotEmpty && l != f.key, isTrue, reason: f.key);
      }
      expect(d.familyLabel(f.family), isNot(f.family), reason: f.family);
    }
  });

  test('conflitti, confidenza, classi ILAE', () {
    for (final c in ConflictCode.all) {
      expect(d.conflict(c), isNot(c));
    }
    for (final l in ConfidenceLevel.values) {
      expect(d.confidenceLabel(l), isNotEmpty);
    }
    for (final s in [null, 'tonic_clonic', 'focal_to_bilateral_tonic_clonic',
      'absence', 'myoclonic', 'atonic', 'tonic', 'clonic', 'focal_aware',
      'focal_impaired_awareness']) {
      for (final o in Onset.values) {
        final label = d.clinicalLabel(IlaeClass(onset: o, subtype: s));
        expect(label, startsWith('نوبة'));
      }
    }
  });

  test('report: disclaimer dal glossario, RTL', () {
    expect(r.isRtl, isTrue);
    expect(r.shortDisclaimer, disclaimer);
    expect(r.pageFooter(1, 2), contains(disclaimer));
    expect(r.ilaeDisclaimer, contains('هذا ليس تشخيصاً'));
    expect(r.interval(const Duration(days: 5)), contains('5'));
  });

  test('racconto: copertura, niente ILAE, niente toni giudicanti', () {
    const n = NarrativeStringsAr();
    for (final k in EventNarrator.narratedKeys) {
      if (k.startsWith('meds_') || k.startsWith('missed_doses_')) continue;
      if (k.startsWith('aura_duration_')) continue;
      for (final rep in Reporter.values) {
        expect(n.phrase(k, rep), isNotNull, reason: k);
      }
    }
    for (final f in contextFactorCatalog) {
      expect(n.contextPhrase(f.key), isNotNull, reason: f.key);
    }
    final start = DateTime(2026, 12, 22, 14, 30);
    final all = [
      for (final rep in Reporter.values)
        const EventNarrator(NarrativeStringsAr())
            .narrate(SeizureEvent(
              id: 'x',
              startedAt: start,
              reporter: rep,
              descriptorKeys: EventNarrator.narratedKeys.toSet(),
              contextKeys: contextFactorCatalog.map((f) => f.key).toSet(),
              endedAt: start.add(const Duration(minutes: 3)),
            ))
            .text,
    ].join(' ');
    for (final bad in ['بؤرية', 'معمَّمة', 'توترية', 'غياب', 'تشخيص', 'ILAE',
      'صرع', 'نسي', 'فوّت', 'ذنب', 'إهمال']) {
      if (bad == 'غياب') {
        expect(all.contains('نوبة غياب'), isFalse);
        continue;
      }
      expect(all, isNot(contains(bad)), reason: bad);
    }
    expect(all, contains('نوبة يوم الثلاثاء 22 ديسمبر 2026، نحو الساعة 14:30.'));
  });
}
