/// Racconto dalle scelte in italiano (lingua di base, frasi verificate con
/// MedGemma: docs/RIFACIMENTO.md §9).
library;

import '../model/seizure_event.dart';
import 'narrative_strings.dart';

/// Italiano: lingua di base.
class NarrativeStringsIt extends NarrativeStrings {
  const NarrativeStringsIt();

  static const _weekdays = [
    'lunedì',
    'martedì',
    'mercoledì',
    'giovedì',
    'venerdì',
    'sabato',
    'domenica',
  ];
  static const _months = [
    'gennaio',
    'febbraio',
    'marzo',
    'aprile',
    'maggio',
    'giugno',
    'luglio',
    'agosto',
    'settembre',
    'ottobre',
    'novembre',
    'dicembre',
  ];

  @override
  String opening(EventKind kind, DateTime at) {
    final what = kind == EventKind.aura ? 'Aura' : 'Crisi';
    final day = '${_weekdays[at.weekday - 1]} ${at.day} '
        '${_months[at.month - 1]} ${at.year}';
    final hh = at.hour.toString().padLeft(2, '0');
    final mm = at.minute.toString().padLeft(2, '0');
    return '$what di $day, ore $hh:$mm circa.';
  }

  @override
  String get witnessNote => 'Racconto di un testimone.';

  @override
  String get noDetails => 'Registrazione rapida, senza altri dettagli.';

  @override
  String joinList(List<String> items) {
    if (items.isEmpty) return '';
    if (items.length == 1) return items.first;
    return '${items.sublist(0, items.length - 1).join(', ')} '
        'e ${items.last}';
  }

  @override
  String context(List<String> items) => 'Nelle ore prima: ${joinList(items)}.';

  @override
  String mood(List<String> items) => "Stato d'animo prima: ${joinList(items)}.";

  @override
  String aura(List<String> items, Reporter reporter) =>
      reporter == Reporter.witness
          ? 'Come preavviso ha riferito ${joinList(items)}.'
          : 'Come preavviso ho notato ${joinList(items)}.';

  @override
  String auraDuration(String key) => switch (key) {
        'aura_duration_under_10s' =>
          'Il preavviso è durato meno di 10 secondi.',
        'aura_duration_10_30s' => 'Il preavviso è durato tra 10 e 30 secondi.',
        'aura_duration_30s_2m' =>
          'Il preavviso è durato tra 30 secondi e 2 minuti.',
        _ =>
          'Il preavviso è durato più di 2 minuti, oppure la durata non è nota.',
      };

  @override
  String ictal(EventKind kind, List<String> clauses) {
    final when =
        kind == EventKind.aura ? "Durante l'evento" : 'Durante la crisi';
    return '$when ${joinList(clauses)}.';
  }

  @override
  String duration(EventKind kind, Duration d) {
    final String amount;
    if (d.inSeconds < 60) {
      amount = d.inSeconds == 1 ? '1 secondo' : '${d.inSeconds} secondi';
    } else {
      final m = (d.inSeconds / 60).round();
      amount = m == 1 ? '1 minuto' : '$m minuti';
    }
    return 'È durata circa $amount.';
  }

  @override
  String seizureDuration(SeizureDuration d) => switch (d) {
        SeizureDuration.under30s => 'La crisi è durata meno di 30 secondi.',
        SeizureDuration.from30sTo2m =>
          'La crisi è durata tra 30 secondi e 2 minuti.',
        SeizureDuration.from2To5m => 'La crisi è durata tra 2 e 5 minuti.',
        SeizureDuration.over5m => 'La crisi è durata più di 5 minuti.',
      };

  @override
  String after(List<String> clauses) => 'Dopo ${joinList(clauses)}.';

  @override
  String? medications(String? when, String? count) {
    if (when == 'meds_taken_regularly') {
      return 'I farmaci erano stati presi come previsto.';
    }
    if (when == 'meds_missed_unknown' && count == null) {
      return 'Non è noto se ci siano state dosi non prese.';
    }
    final whenText = switch (when) {
      'meds_missed_today' => "Nel giorno dell'evento",
      'meds_missed_yesterday' => 'Il giorno prima',
      'meds_missed_2_3_days' => '2-3 giorni prima',
      'meds_missed_multiple_days' => 'Per più giorni di seguito',
      _ => null,
    };
    final countText = switch (count) {
      'missed_doses_one' => 'una dose non presa o presa in ritardo',
      'missed_doses_two' => 'due dosi non prese o prese in ritardo',
      'missed_doses_more' => 'più di due dosi non prese o prese in ritardo',
      _ => null,
    };
    if (whenText == null && countText == null) return null;
    return '${whenText ?? 'Nei giorni prima'}: '
        '${countText ?? 'dosi non prese o prese in ritardo'}.';
  }

  @override
  String? phrase(String key, Reporter reporter) {
    final w = reporter == Reporter.witness;
    return switch (key) {
      // Stato d'animo: sintagmi nominali, neutri.
      'mood_calm' => 'tranquillità',
      'mood_stressed' => 'stress o pressione',
      'mood_anxious' => 'ansia o agitazione',
      'mood_tired' => 'stanchezza o poco sonno',
      'mood_sad' => 'umore giù',
      'mood_angry' => 'rabbia',
      // Preavviso: oggetto di "ho notato" / "ha riferito".
      'strange_smell' => 'un odore strano',
      'deja_vu' => 'una sensazione di déjà-vu',
      'rising_stomach' => 'una sensazione che saliva dallo stomaco',
      'sudden_fear' => 'una paura improvvisa, senza motivo',
      'tingling' => 'un formicolio in una parte del corpo',
      'visual_aura' => 'luci, macchie o una visione alterata',
      'sound_aura' => 'suoni strani o distorti',
      'speech_aura' => 'difficoltà a parlare o a trovare le parole',
      // Corpo: proposizioni impersonali.
      'stiffening' => 'il corpo si è irrigidito',
      'jerking_rhythmic' => 'ci sono state scosse ritmiche in tutto il corpo',
      'stiffen_then_jerk' =>
        'il corpo si è prima irrigidito, poi sono arrivate scosse in tutto '
            'il corpo',
      'single_jerk' => "c'è stato uno scatto brusco",
      'limp_fall' => 'il corpo è diventato molle, con una caduta improvvisa',
      'automatisms' =>
        'ci sono stati gesti automatici, come schiocchi delle labbra o mani '
            'che armeggiano',
      // Coscienza: persona del verbo secondo chi scrive; aggettivi invariabili.
      'staring_blank' =>
        w ? 'fissava il vuoto, assente' : 'fissavo il vuoto, assente',
      'aware_no_control' => w
          ? 'era cosciente ma non controllava il corpo'
          : 'ero cosciente ma non controllavo il corpo',
      'unresponsive_to_name' => w
          ? 'non rispondeva al proprio nome'
          : 'non rispondevo al mio nome, secondo chi era presente',
      'fainted' => w ? 'ha perso conoscenza' : 'ho perso conoscenza',
      // Dopo.
      'confusion_none' => "non c'è stata confusione",
      'confusion_mild' => "c'è stata un po' di confusione, ma senza perdere "
          "l'orientamento",
      'confusion_clear' => "c'è stata confusione, con fatica a orientarsi",
      'confusion_memory_gap' => 'è rimasto un vuoto di memoria',
      'post_confusion' => "c'è stata confusione",
      'quick_recovery' => 'la ripresa è stata immediata',
      'deep_sleep' => 'è seguito un sonno profondo',
      'tongue_bite' => "c'è stato un morso alla lingua",
      'incontinence' => "c'è stata una perdita di urina",
      _ => null,
    };
  }

  @override
  String? contextPhrase(String key) => switch (key) {
        'sleep_short' => 'poco sonno',
        'sleep_irregular' => 'orari di sonno diversi dal solito',
        'stress' => 'una giornata stressante',
        'strong_emotion' => "un'emozione forte",
        'fever_illness' => 'febbre o malattia',
        'menstrual' => 'il ciclo mestruale',
        'intense_exercise' => 'uno sforzo fisico intenso',
        'missed_meal' => 'un pasto saltato o digiuno',
        'alcohol' => 'alcolici',
        'heat_dehydration' => 'caldo o poca acqua',
        'flashing_lights' => 'luci lampeggianti o schermi',
        'travel_jetlag' => 'un viaggio o un cambio di fuso',
        'dose_missed_recent' =>
          'una dose non presa o presa in ritardo il giorno prima',
        'therapy_change' => 'un cambio di terapia o di dosaggio',
        _ => null,
      };
}
