// Testi medici italiani di riferimento. Dalla fase 4 i testi stanno in
// lib/i18n (ReportStringsIt, NarrativeStringsIt, DomainStringsIt): questo
// test fissa, carattere per carattere, le frasi chiave com'erano prima dello
// spostamento. Se una di queste frasi cambia deve essere una scelta voluta
// (e riverificata), non l'effetto di un refactoring.
import 'package:aura/engine/seizure_classifier.dart';
import 'package:aura/i18n/domain_strings.dart';
import 'package:aura/i18n/narrative_it.dart';
import 'package:aura/i18n/report_it.dart';
import 'package:aura/i18n/report_strings.dart';
import 'package:aura/model/ilae.dart';
import 'package:aura/model/seizure_event.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const r = ReportStringsIt();
  final d = domainStringsFor('it');
  const n = NarrativeStringsIt();

  group('disclaimer e frasi "non cause"', () {
    test('identici a prima', () {
      expect(
          r.ilaeDisclaimer,
          'Le categorie cliniche (ILAE 2017) sono una proposta automatica '
          'derivata dalle descrizioni del paziente o del testimone, da '
          'confermare col medico. Non è una diagnosi.');
      expect(r.shortDisclaimer,
          'Proposta automatica, da confermare col medico. Non è una diagnosi.');
      expect(
          r.pageFooter(2, 5),
          'Pagina 2 di 5. Proposta automatica, da confermare col medico. '
          'Non è una diagnosi.');
      expect(r.notCauses,
          'Associazioni osservate nei tuoi dati, non cause. Parlane col medico.');
      expect(r.notCausesDoctor,
          'Associazioni osservate nei dati registrati dal paziente, non cause.');
      expect(
          r.proposedCategory('X', 'media'), 'X (proposta, confidenza media)');
      expect(r.proposedCategoryWithDoubts('X', 'bassa', 'Y'),
          'X (proposta, confidenza bassa). Da chiarire: Y');
      expect(
          r.missedDoseBeforeEvents(2),
          'Episodi con una dose non presa o presa in ritardo nelle 24 ore '
          'prima: 2. È un\'osservazione da portare al medico, non una '
          'spiegazione.');
      expect(
          r.narrativesNote,
          'Frasi composte automaticamente dalle risposte registrate, senza '
          'interpretazioni: descrivono cosa è stato segnato, non una diagnosi.');
    });
  });

  group('etichette ILAE (glossario fisso)', () {
    const expected = {
      'tonic_clonic': 'Crisi tonico-clonica',
      'focal_to_bilateral_tonic_clonic':
          'Crisi focale con evoluzione a tonico-clonica bilaterale',
      'absence': 'Assenza',
      'myoclonic': 'Crisi mioclonica',
      'atonic': 'Crisi atonica',
      'tonic': 'Crisi tonica',
      'clonic': 'Crisi clonica',
      'focal_aware': 'Crisi focale con coscienza conservata',
      'focal_impaired_awareness':
          'Crisi focale con compromissione della coscienza',
    };

    test('sottotipi identici a prima', () {
      expected.forEach((subtype, label) {
        final c = IlaeClass(subtype: subtype);
        expect(c.clinicalLabel, label, reason: subtype);
        expect(d.clinicalLabel(c), label, reason: subtype);
      });
    });

    test('etichette dimensionali identiche a prima', () {
      final cases = {
        const IlaeClass(): 'Crisi a esordio non determinato',
        const IlaeClass(
                onset: Onset.focal,
                awareness: Awareness.aware,
                motor: MotorClass.motor):
            'Crisi focale motoria con coscienza conservata',
        const IlaeClass(
                onset: Onset.generalized,
                awareness: Awareness.impaired,
                motor: MotorClass.nonMotor):
            'Crisi generalizzata non-motoria con compromissione della '
                'coscienza',
      };
      cases.forEach((c, label) {
        expect(c.clinicalLabel, label);
        expect(d.clinicalLabel(c), label);
      });
    });

    test('DomainStringsIt coincide con IlaeClass.clinicalLabel ovunque', () {
      for (final on in Onset.values) {
        for (final aw in Awareness.values) {
          for (final m in MotorClass.values) {
            for (final st in [null, ...expected.keys]) {
              final c =
                  IlaeClass(onset: on, awareness: aw, motor: m, subtype: st);
              expect(d.clinicalLabel(c), c.clinicalLabel);
            }
          }
        }
      }
    });

    test('confidenza', () {
      expect([for (final l in ConfidenceLevel.values) d.confidenceLabel(l)],
          ['nessuna', 'bassa', 'media', 'alta']);
      expect([for (final l in ConfidenceLevel.values) l.label],
          ['nessuna', 'bassa', 'media', 'alta']);
    });
  });

  group('conflitti', () {
    test('frasi identiche a prima, da codice stabile', () {
      expect(d.conflict(ConflictCode.awarenessBoth),
          'Coscienza: risposte sia "conservata" sia "compromessa".');
      expect(
          d.conflict(ConflictCode.onsetBoth),
          'Esordio: segni sia focali sia generalizzati '
          '(potrebbe essere una crisi focale che si estende).');
      expect(d.conflict('sconosciuto'), 'sconosciuto');
    });

    test('il campo di compatibilità coincide con DomainStrings', () {
      const classifier = SeizureClassifier();
      for (final keys in [
        ['aware_no_control', 'fainted'],
        ['automatisms', 'jerking_rhythmic'],
      ]) {
        final res = classifier.classify(keys);
        expect(res.conflictCodes, isNotEmpty);
        expect(res.conflicts, res.conflictCodes.map(d.conflict).toList());
      }
    });

    test('ogni codice ha la sua frase', () {
      for (final c in ConflictCode.all) {
        expect(d.conflict(c), isNot(c));
      }
    });
  });

  group('testimone e racconto', () {
    test('etichette per il testimone identiche a prima', () {
      expect(d.descriptorLabel('fainted', witness: true),
          'Ha perso conoscenza / è svenuta');
      expect(
          d.descriptorLabel('fainted'), 'Ho perso conoscenza / sono svenuto');
      expect(
          d.descriptorLabel('confusion_none', witness: true), 'No, era lucida');
      expect(d.descriptorLabel('unresponsive_to_name', witness: true),
          'Non rispondeva se chiamata');
      expect(d.contextLabel('sleep_short', witness: true), 'Ha dormito poco');
      expect(d.contextLabel('sleep_short'), 'Ho dormito poco');
    });

    test('frasi fisse del racconto identiche a prima', () {
      expect(n.witnessNote, 'Racconto di un testimone.');
      expect(n.noDetails, 'Registrazione rapida, senza altri dettagli.');
      expect(n.opening(EventKind.seizure, DateTime(2026, 12, 22, 14, 5)),
          'Crisi di martedì 22 dicembre 2026, ore 14:05 circa.');
      expect(n.aura(['a'], Reporter.witness), 'Come preavviso ha riferito a.');
      expect(
          n.aura(['a', 'b'], Reporter.self), 'Come preavviso ho notato a e b.');
    });
  });

  group('lingue del PDF', () {
    test('lingue disponibili; quelle tolte ripiegano sull\'italiano', () {
      expect(reportLanguageCodes, ['it', 'en', 'ar', 'uk', 'fr', 'es']);
      expect(resolveReportLanguage('bn'), 'it');
      expect(resolveReportLanguage('zh'), 'it');
      expect(resolveReportLanguage('fr'), 'fr');
      expect(resolveReportLanguage('es'), 'es');
      expect(resolveReportLanguage(null), 'it');
      expect(resolveReportLanguage('xx'), 'it');
      expect(resolveReportLanguage('ar'), 'ar');
      expect(reportStringsFor('bn').languageCode, 'it');
    });
  });
}
