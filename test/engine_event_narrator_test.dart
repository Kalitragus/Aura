import 'package:aura/data/context_factors.dart';
import 'package:aura/data/descriptor_catalog.dart';
import 'package:aura/engine/event_narrator.dart';
import 'package:aura/model/seizure_event.dart';
import 'package:flutter_test/flutter_test.dart';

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
  const narrator = EventNarrator();
  const it = NarrativeStringsIt();

  group('racconto: struttura', () {
    test('crisi completa in prima persona, in ordine di tempo', () {
      final text = narrator
          .narrate(ev(
            {
              'strange_smell',
              'rising_stomach',
              'stiffen_then_jerk',
              'fainted',
              'post_confusion',
              'deep_sleep',
              'tongue_bite'
            },
            context: {'sleep_short', 'stress'},
          ))
          .text;
      expect(
        text,
        'Crisi di martedì 22 dicembre 2026, ore 14:30 circa. '
        'Nelle ore prima: poco sonno e una giornata stressante. '
        'Come preavviso ho notato un odore strano e una sensazione che '
        'saliva dallo stomaco. '
        'Durante la crisi il corpo si è prima irrigidito, poi sono arrivate '
        'scosse in tutto il corpo e ho perso conoscenza. '
        "Dopo c'è stata confusione, è seguito un sonno profondo e c'è stato "
        'un morso alla lingua.',
      );
    });

    test('testimone: terza persona, nota e durata', () {
      final n = narrator.narrate(ev(
        {'staring_blank', 'unresponsive_to_name'},
        reporter: Reporter.witness,
        lasted: const Duration(seconds: 125),
      ));
      expect(n.sentences[1], 'Racconto di un testimone.');
      expect(n.text, contains('fissava il vuoto, assente'));
      expect(n.text, contains('non rispondeva al proprio nome'));
      expect(n.text, contains('È durata circa 2 minuti.'));
      expect(n.text, isNot(contains('fissavo')));
    });

    test('aura autonoma: umore, durata del preavviso, confusione', () {
      final text = narrator
          .narrate(ev(
            {
              'mood_anxious',
              'deja_vu',
              'aura_duration_10_30s',
              'confusion_mild'
            },
            kind: EventKind.aura,
          ))
          .text;
      expect(text, startsWith('Aura di martedì'));
      expect(text, contains("Stato d'animo prima: ansia o agitazione."));
      expect(text, contains('Il preavviso è durato tra 10 e 30 secondi.'));
      expect(text, contains("Dopo c'è stata un po' di confusione"));
    });

    test('bozza senza dettagli: data + frase di registrazione rapida', () {
      final n = narrator.narrate(ev({}));
      expect(n.sentences, hasLength(2));
      expect(n.sentences.last, 'Registrazione rapida, senza altri dettagli.');
    });

    test('irrigidito-poi-scosse assorbe le due voci singole', () {
      final text = narrator
          .narrate(ev({'stiffen_then_jerk', 'stiffening', 'jerking_rhythmic'}))
          .text;
      expect(text, isNot(contains('scosse ritmiche')));
      expect('irrigidito'.allMatches(text), hasLength(1));
    });

    test('confusione graduata prevale su quella generica', () {
      final text =
          narrator.narrate(ev({'post_confusion', 'confusion_clear'})).text;
      expect(text, contains('con fatica a orientarsi'));
      expect("c'è stata confusione".allMatches(text), hasLength(1));
    });
  });

  group('racconto: farmaci, tono neutro', () {
    test('dose non presa con quando e quante', () {
      final text = narrator
          .narrate(ev({'meds_missed_yesterday', 'missed_doses_two'}))
          .text;
      expect(text,
          contains('Il giorno prima: due dosi non prese o prese in ritardo.'));
    });

    test('presi come previsto', () {
      expect(narrator.narrate(ev({'meds_taken_regularly'})).text,
          contains('I farmaci erano stati presi come previsto.'));
    });

    test('nessuna parola giudicante in nessuna combinazione', () {
      for (final w in EventNarrator.narratedKeys) {
        for (final r in Reporter.values) {
          final t = narrator.narrate(ev({w}, reporter: r)).text.toLowerCase();
          for (final bad in ['dimentic', 'saltat', 'colpa', 'dovevi']) {
            expect(t, isNot(contains(bad)), reason: '$w → $t');
          }
        }
      }
    });
  });

  group('racconto: copertura e regole', () {
    test('ogni descrittore del catalogo ha la sua frase', () {
      for (final d in descriptorCatalog) {
        expect(EventNarrator.narratedKeys, contains(d.key), reason: d.key);
      }
      for (final k in EventNarrator.narratedKeys) {
        if (k.startsWith('meds_') || k.startsWith('missed_doses_')) continue;
        if (k.startsWith('aura_duration_')) continue;
        expect(it.phrase(k, Reporter.self), isNotNull, reason: k);
        expect(it.phrase(k, Reporter.witness), isNotNull, reason: k);
      }
    });

    test('ogni fattore di contesto ha la sua frase', () {
      for (final f in contextFactorCatalog) {
        expect(it.contextPhrase(f.key), isNotNull, reason: f.key);
      }
    });

    test('mai categorie ILAE o diagnosi nel racconto', () {
      final all = narrator
          .narrate(ev(EventNarrator.narratedKeys.toSet(),
              context: contextFactorCatalog.map((f) => f.key).toSet(),
              lasted: const Duration(minutes: 3)))
          .text
          .toLowerCase();
      for (final bad in [
        'focale',
        'generalizzat',
        'tonico',
        'assenza',
        'diagnosi',
        'ilae',
        'epiless'
      ]) {
        expect(all, isNot(contains(bad)), reason: bad);
      }
    });

    test('neutro rispetto al genere: niente aggettivi -o/-a su chi scrive', () {
      final all = [
        for (final r in Reporter.values)
          narrator
              .narrate(ev(EventNarrator.narratedKeys.toSet(), reporter: r))
              .text
              .toLowerCase(),
      ].join(' ');
      for (final bad in [
        'confuso',
        'confusa',
        'stanco',
        'stanca',
        'lucido',
        'svenuto',
        'svenuta',
        'chiamato',
        'chiamata',
        'tranquillo'
      ]) {
        expect(all, isNot(contains(bad)), reason: bad);
      }
    });

    test('apertura con giorno, data e ora a due cifre', () {
      final e = SeizureEvent(id: 'y', startedAt: DateTime(2026, 1, 5, 1, 5));
      expect(narrator.narrate(e).sentences.first,
          'Crisi di lunedì 5 gennaio 2026, ore 01:05 circa.');
    });

    test('durata in secondi sotto il minuto', () {
      expect(it.duration(EventKind.seizure, const Duration(seconds: 40)),
          'È durata circa 40 secondi.');
    });
  });
}
