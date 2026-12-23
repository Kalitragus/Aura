// Bengalese (bn): completezza e regole dei testi di dominio e del racconto.
// Il report PDF non esiste in bengalese (docs/RIFACIMENTO.md §8).
import 'package:aura/data/context_factors.dart';
import 'package:aura/data/descriptor_catalog.dart';
import 'package:aura/engine/event_narrator.dart';
import 'package:aura/engine/seizure_classifier.dart';
import 'package:aura/engine/text_matcher.dart';
import 'package:aura/i18n/domain_bn.dart';
import 'package:aura/i18n/narrative_bn.dart';
import 'package:aura/model/ilae.dart';
import 'package:aura/l10n/gen/app_localizations.dart';
import 'package:aura/model/seizure_event.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

/// Vero se il testo contiene almeno una lettera bengalese.
bool hasBengali(String s) => s.runes.any((r) => r >= 0x980 && r <= 0x9FF);

SeizureEvent ev(
  Set<String> keys, {
  EventKind kind = EventKind.seizure,
  Reporter reporter = Reporter.self,
  Set<String>? context,
  Duration? lasted,
}) {
  final start = DateTime(2026, 12, 22, 14, 30);
  return SeizureEvent(
    id: 'x',
    startedAt: start,
    kind: kind,
    reporter: reporter,
    descriptorKeys: keys,
    contextKeys: context,
    endedAt: lasted == null ? null : start.add(lasted),
  );
}

void main() {
  const d = DomainStringsBn();
  const n = NarrativeStringsBn();
  const narrator = EventNarrator(n);

  group('DomainStringsBn: completezza', () {
    test('lingua', () => expect(d.languageCode, 'bn'));

    test('ogni descrittore: etichetta bengalese in entrambe le forme', () {
      for (final desc in descriptorCatalog) {
        for (final w in [false, true]) {
          final l = d.descriptorLabel(desc.key, witness: w);
          expect(l, isNot(desc.key), reason: desc.key);
          expect(hasBengali(l), isTrue, reason: '${desc.key} → $l');
        }
      }
    });

    test('ogni fattore di contesto: etichetta in entrambe le forme', () {
      for (final f in contextFactorCatalog) {
        for (final w in [false, true]) {
          final l = d.contextLabel(f.key, witness: w);
          expect(l, isNot(f.key), reason: f.key);
          expect(hasBengali(l), isTrue, reason: '${f.key} → $l');
        }
      }
    });

    test('ogni famiglia tradotta', () {
      final families = {
        for (final x in descriptorCatalog) x.family,
        for (final f in contextFactorCatalog) f.family,
      };
      for (final f in families) {
        expect(hasBengali(d.familyLabel(f)), isTrue, reason: f);
      }
    });

    test('ogni descrittore e fattore ha sinonimi colloquiali', () {
      for (final desc in descriptorCatalog) {
        expect(d.descriptorSynonyms(desc.key), isNotEmpty, reason: desc.key);
      }
      for (final f in contextFactorCatalog) {
        expect(d.contextSynonyms(f.key), isNotEmpty, reason: f.key);
      }
    });

    test('ogni ConflictCode ha il suo testo', () {
      for (final c in ConflictCode.all) {
        expect(d.conflict(c), isNot(c));
        expect(hasBengali(d.conflict(c)), isTrue);
      }
      expect(d.conflict('sconosciuto'), 'sconosciuto');
    });

    test('ogni livello di confidenza ha etichetta', () {
      final labels = {
        for (final l in ConfidenceLevel.values) d.confidenceLabel(l),
      };
      expect(labels.length, ConfidenceLevel.values.length);
      expect(labels.every(hasBengali), isTrue);
    });
  });

  group('DomainStringsBn: etichette ILAE (glossario fisso)', () {
    test('sottotipi', () {
      const expected = {
        'tonic_clonic': 'টনিক-ক্লোনিক খিঁচুনি (tonic-clonic seizure)',
        'absence': 'অ্যাবসেন্স (absence)',
        'focal_aware': 'ফোকাল খিঁচুনি, সচেতনতা বজায় (focal aware)',
        'focal_impaired_awareness':
            'ফোকাল খিঁচুনি, সচেতনতা ব্যাহত (focal impaired awareness)',
      };
      expected.forEach((k, v) {
        expect(d.clinicalLabel(IlaeClass(subtype: k)), v, reason: k);
      });
      for (final k in [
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
        final l = d.clinicalLabel(IlaeClass(subtype: k));
        expect(l, isNot(k), reason: k);
        expect(hasBengali(l), isTrue, reason: k);
      }
      expect(
          d.clinicalLabel(
              const IlaeClass(subtype: 'focal_to_bilateral_tonic_clonic')),
          contains('দ্বিপার্শ্বিক টনিক-ক্লোনিক (bilateral tonic-clonic)'));
    });

    test('ogni combinazione di dimensioni ha etichetta dal glossario', () {
      for (final o in Onset.values) {
        for (final a in Awareness.values) {
          for (final m in MotorClass.values) {
            final l =
                d.clinicalLabel(IlaeClass(onset: o, awareness: a, motor: m));
            expect(l, startsWith('খিঁচুনি: '));
            expect(
                l,
                contains(switch (o) {
                  Onset.focal => 'ফোকাল সূচনা (focal onset)',
                  Onset.generalized => 'জেনারেলাইজড সূচনা (generalized onset)',
                  Onset.unknown => 'অজানা সূচনা (unknown onset)',
                }));
            if (a == Awareness.impaired) {
              expect(l, contains('সচেতনতা ব্যাহত (impaired awareness)'));
            }
            if (a == Awareness.aware) {
              expect(l, contains('সচেতনতা বজায় (aware)'));
            }
            if (m == MotorClass.nonMotor) {
              expect(l, contains('নন-মোটর (non-motor)'));
            }
            expect(l, isNot(contains('রোগনির্ণয়')));
          }
        }
      }
    });
  });

  group('DomainStringsBn: matcher', () {
    const m = DescriptorMatcher(languageCode: 'bn', strings: d);
    List<String> keys(String t) =>
        [for (final s in m.match(t)) s.descriptorKey];

    test('espressioni colloquiali', () {
      expect(keys('হঠাৎ শরীর শক্ত হয়ে গেল'), contains('stiffening'));
      expect(keys('আমি জ্ঞান হারিয়েছিলাম'), contains('fainted'));
      expect(keys('জিভ কেটে গিয়েছিল আর প্যান্ট ভিজে গেছে'),
          containsAll(['tongue_bite', 'incontinence']));
      expect(keys('প্রথমে শক্ত তারপর ঝাঁকুনি'), contains('stiffen_then_jerk'));
      expect(keys('প্রথমে শক্ত তারপর ঝাঁকুনি'), isNot(contains('stiffening')));
    });

    test('negazione che precede ("কোনো")', () {
      expect(
          m.negatedKeys('কোনো ঝাঁকুনি ছিল না'), contains('jerking_rhythmic'));
      expect(keys('কোনো কারণ ছাড়াই ভয় পেয়েছিলাম'), contains('sudden_fear'));
    });

    test('fattori di contesto', () {
      final ctx = [
        for (final s in m.matchContextFactors('রাতে ঘুম হয়নি, জ্বর ছিল'))
          s.factorKey,
      ];
      expect(ctx, containsAll(['sleep_short', 'fever_illness']));
    });
  });

  group('ARB bn: plurali ICU', () {
    // In bengalese la categoria CLDR "one" copre anche lo 0 (i = 0 o
    // n = 1): ogni plurale ha un ramo =0 esplicito, così con 0 non compare
    // il "1" scritto nel ramo =1.
    final l = lookupAppLocalizations(const Locale('bn'));
    test('con 0 si legge 0, con 1 si legge 1', () {
      expect(l.medsSummaryTaken(0), contains('0'));
      expect(l.medsSummaryTaken(0), isNot(contains('1')));
      expect(l.medsSummarySkipped(1), contains('1'));
      expect(l.patternsStatSeizuresSemantics(0), contains('0'));
      expect(l.patternsSoFar(0, 0), isNot(contains('1')));
      expect(l.captureDurationSeconds(0), contains('0'));
      expect(l.calendarDayHeader('X', 0), contains('কোনো ঘটনা নেই'));
      expect(l.medsSummaryLate(7), contains('7'));
    });
  });

  group('NarrativeStringsBn', () {
    test('ogni descrittore e fattore ha la sua frase', () {
      for (final k in EventNarrator.narratedKeys) {
        if (k.startsWith('meds_') || k.startsWith('missed_doses_')) continue;
        if (k.startsWith('aura_duration_')) continue;
        for (final r in Reporter.values) {
          final p = n.phrase(k, r);
          expect(p, isNotNull, reason: k);
          expect(hasBengali(p!), isTrue, reason: k);
        }
      }
      for (final f in contextFactorCatalog) {
        expect(n.contextPhrase(f.key), isNotNull, reason: f.key);
      }
    });

    test('apertura con giorno, data e ora a due cifre', () {
      expect(narrator.narrate(ev({'stiffening'})).sentences.first,
          'খিঁচুনি: মঙ্গলবার, 22 ডিসেম্বর 2026, আনুমানিক 14:30।');
    });

    test('durata del preavviso: numeri conservati', () {
      expect(n.auraDuration('aura_duration_under_10s'), contains('10'));
      expect(n.auraDuration('aura_duration_10_30s'),
          allOf(contains('10'), contains('30')));
      expect(n.auraDuration('aura_duration_30s_2m'),
          allOf(contains('30'), contains('2')));
      expect(n.auraDuration('aura_duration_over_2m_unknown'), contains('2'));
    });

    test('mai categorie ILAE o diagnosi nel racconto', () {
      final all = [
        for (final r in Reporter.values)
          narrator
              .narrate(ev(EventNarrator.narratedKeys.toSet(),
                  reporter: r,
                  context: contextFactorCatalog.map((f) => f.key).toSet(),
                  lasted: const Duration(minutes: 3)))
              .text
              .toLowerCase(),
      ].join(' ');
      for (final bad in [
        'ফোকাল',
        'জেনারেলাইজড',
        'টনিক',
        'ক্লোনিক',
        'অ্যাবসেন্স',
        'রোগনির্ণয়',
        'মৃগী',
        'ilae',
        'focal',
        'onset',
      ]) {
        expect(all, isNot(contains(bad)), reason: bad);
      }
    });

    test('farmaci: nessuna parola giudicante', () {
      for (final w in EventNarrator.narratedKeys) {
        for (final r in Reporter.values) {
          final t = narrator.narrate(ev({w}, reporter: r)).text;
          for (final bad in [
            'ভুলে',
            'দোষ',
            'উচিত',
            'বাদ দিয়',
            'মিস',
            'অবহেলা'
          ]) {
            expect(t, isNot(contains(bad)), reason: '$w → $t');
          }
        }
      }
      expect(
          narrator
              .narrate(ev({'meds_missed_yesterday', 'missed_doses_two'}))
              .text,
          contains('আগের দিন: দুটি ডোজ নেওয়া হয়নি বা দেরিতে নেওয়া হয়েছে।'));
    });

    test('neutro rispetto al genere', () {
      final all = [
        for (final r in Reporter.values)
          narrator
              .narrate(ev(EventNarrator.narratedKeys.toSet(), reporter: r))
              .text,
      ].join(' ');
      for (final bad in [
        'ছেলে',
        'মেয়ে',
        'পুরুষ',
        'মহিলা',
        'নারী',
        'ভদ্রলোক'
      ]) {
        expect(all, isNot(contains(bad)), reason: bad);
      }
    });

    test('durata in secondi e minuti', () {
      expect(
          narrator
              .narrate(ev({'stiffening'}, lasted: const Duration(seconds: 45)))
              .text,
          contains('আনুমানিক 45 সেকেন্ড স্থায়ী হয়েছিল।'));
      expect(
          narrator
              .narrate(ev({'stiffening'}, lasted: const Duration(minutes: 3)))
              .text,
          contains('আনুমানিক 3 মিনিট স্থায়ী হয়েছিল।'));
    });
  });
}
