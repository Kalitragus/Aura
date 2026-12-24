/// Racconto in parole dell'evento, composto **senza modello** a partire dalle
/// scelte dell'utente (descrittori, fattori di contesto, durata, chi scrive).
///
/// È generazione a modelli di frase (template): deterministica, offline,
/// testabile. Regole che non vanno violate:
///
/// - descrive ciò che è stato segnato, **mai** la categoria ILAE (quella resta
///   una proposta separata, col suo avviso);
/// - frasi **neutre rispetto al genere** di chi ha avuto l'evento ("c'è stata
///   confusione", non "ero confuso");
/// - niente "non ricordo": ciò che manca semplicemente non compare;
/// - farmaci con tono neutro ("dose non presa o presa in ritardo").
///
/// Dart puro: nessuna dipendenza da Flutter. Tutto il testo sta in
/// [NarrativeStrings], così ogni lingua è una classe sola da tradurre.
library;

import '../data/context_factors.dart';
import '../i18n/narrative_it.dart';
import '../i18n/narrative_strings.dart';
import '../model/seizure_event.dart';

// I testi stanno in lib/i18n; si riesportano perché UI e test li importano da
// qui.
export '../i18n/narrative_it.dart';
export '../i18n/narrative_strings.dart';

/// Il racconto: una frase per momento dell'evento, in ordine di tempo.
class EventNarrative {
  final List<String> sentences;
  const EventNarrative(this.sentences);

  /// Il paragrafo completo.
  String get text => sentences.join(' ');

  @override
  String toString() => text;
}

/// Compone il racconto di un evento.
class EventNarrator {
  final NarrativeStrings strings;
  const EventNarrator([this.strings = const NarrativeStringsIt()]);

  static const _moodKeys = [
    'mood_calm',
    'mood_stressed',
    'mood_anxious',
    'mood_tired',
    'mood_sad',
    'mood_angry',
  ];
  static const _auraKeys = [
    'strange_smell',
    'deja_vu',
    'rising_stomach',
    'sudden_fear',
    'tingling',
    'visual_aura',
    'sound_aura',
    'speech_aura',
  ];
  static const _auraDurationKeys = [
    'aura_duration_under_10s',
    'aura_duration_10_30s',
    'aura_duration_30s_2m',
    'aura_duration_over_2m_unknown',
  ];
  // Ordine pensato per la lettura: prima il corpo, poi la coscienza.
  static const _ictalKeys = [
    'stiffen_then_jerk',
    'stiffening',
    'jerking_rhythmic',
    'single_jerk',
    'limp_fall',
    'automatisms',
    'staring_blank',
    'aware_no_control',
    'unresponsive_to_name',
    'fainted',
  ];
  static const _confusionKeys = [
    'confusion_none',
    'confusion_mild',
    'confusion_clear',
    'confusion_memory_gap',
  ];
  static const _afterKeys = [
    'post_confusion',
    'quick_recovery',
    'deep_sleep',
    'tongue_bite',
    'incontinence',
  ];
  static const _medsWhenKeys = [
    'meds_taken_regularly',
    'meds_missed_unknown',
    'meds_missed_today',
    'meds_missed_yesterday',
    'meds_missed_2_3_days',
    'meds_missed_multiple_days',
  ];
  static const _medsCountKeys = [
    'missed_doses_one',
    'missed_doses_two',
    'missed_doses_more',
    'missed_doses_unknown',
  ];

  /// Tutte le chiavi di descrittore che il racconto sa esprimere.
  static const List<String> narratedKeys = [
    ..._moodKeys,
    ..._auraKeys,
    ..._auraDurationKeys,
    ..._ictalKeys,
    ..._confusionKeys,
    ..._afterKeys,
    ..._medsWhenKeys,
    ..._medsCountKeys,
  ];

  EventNarrative narrate(SeizureEvent e) {
    final keys = e.descriptorKeys;
    final who = e.reporter;
    final out = <String>[strings.opening(e.kind, e.startedAt)];
    if (who == Reporter.witness) out.add(strings.witnessNote);

    List<String> phrases(Iterable<String> ordered) => [
          for (final k in ordered)
            if (keys.contains(k)) strings.phrase(k, who),
        ].whereType<String>().toList();

    var detailCount = 0;
    void add(String? s) {
      if (s == null) return;
      out.add(s);
      detailCount++;
    }

    // Ordine del catalogo, non quello di selezione: racconto stabile.
    final context = contextFactorCatalog
        .map((f) => f.key)
        .where(e.contextKeys.contains)
        .map(strings.contextPhrase)
        .whereType<String>()
        .toList();
    if (context.isNotEmpty) add(strings.context(context));

    final mood = phrases(_moodKeys);
    if (mood.isNotEmpty) add(strings.mood(mood));

    final aura = phrases(_auraKeys);
    if (aura.isNotEmpty) add(strings.aura(aura, who));
    for (final k in _auraDurationKeys) {
      if (keys.contains(k)) {
        add(strings.auraDuration(k));
        break;
      }
    }

    // "Prima irrigidito, poi scosse" già contiene le due voci singole.
    final ictalKeys = keys.contains('stiffen_then_jerk')
        ? _ictalKeys.where((k) => k != 'stiffening' && k != 'jerking_rhythmic')
        : _ictalKeys;
    final ictal = phrases(ictalKeys);
    if (ictal.isNotEmpty) add(strings.ictal(e.kind, ictal));

    final d = e.duration;
    if (d != null && d > Duration.zero) add(strings.duration(e.kind, d));
    // La misura del cronometro prevale sulla stima a memoria.
    if (d == null && e.durationBand != null) {
      add(strings.seizureDuration(e.durationBand!));
    }

    // Confusione: le voci graduate prevalgono su quella generica.
    final graded = _confusionKeys.any(keys.contains);
    final after = [
      ...phrases(_confusionKeys),
      ...phrases(_afterKeys.where((k) => !(graded && k == 'post_confusion'))),
    ];
    if (after.isNotEmpty) add(strings.after(after));

    String? first(List<String> ordered) {
      for (final k in ordered) {
        if (keys.contains(k)) return k;
      }
      return null;
    }

    add(strings.medications(first(_medsWhenKeys), first(_medsCountKeys)));

    if (detailCount == 0) out.add(strings.noDetails);
    return EventNarrative(out);
  }
}
