/// Récit composé à partir des réponses, en français (docs/RIFACIMENTO.md §9).
/// Traduzione fedele di `narrative_it.dart`: neutro rispetto al genere («la
/// personne»), mai categorie ILAE, tono neutro sui farmaci.
library;

import '../model/seizure_event.dart';
import 'narrative_strings.dart';

class NarrativeStringsFr extends NarrativeStrings {
  const NarrativeStringsFr();

  static const _weekdays = [
    'lundi',
    'mardi',
    'mercredi',
    'jeudi',
    'vendredi',
    'samedi',
    'dimanche',
  ];
  static const _months = [
    'janvier',
    'février',
    'mars',
    'avril',
    'mai',
    'juin',
    'juillet',
    'août',
    'septembre',
    'octobre',
    'novembre',
    'décembre',
  ];

  @override
  String opening(EventKind kind, DateTime at) {
    final what = kind == EventKind.aura ? 'Aura' : 'Crise';
    final day =
        '${_weekdays[at.weekday - 1]} ${at.day == 1 ? '1er' : at.day} ${_months[at.month - 1]} ${at.year}';
    final hh = at.hour.toString().padLeft(2, '0');
    final mm = at.minute.toString().padLeft(2, '0');
    return '$what du $day, vers $hh:$mm.';
  }

  @override
  String get witnessNote => 'Récit d\'un témoin.';

  @override
  String get noDetails => 'Enregistrement rapide, sans autres détails.';

  @override
  String joinList(List<String> items) {
    if (items.isEmpty) return '';
    if (items.length == 1) return items.first;
    return '${items.sublist(0, items.length - 1).join(', ')} et ${items.last}';
  }

  @override
  String context(List<String> items) =>
      'Dans les heures précédentes\u00A0: ${joinList(items)}.';

  @override
  String mood(List<String> items) => 'Humeur avant\u00A0: ${joinList(items)}.';

  @override
  String aura(List<String> items, Reporter reporter) => reporter ==
          Reporter.witness
      ? 'Comme signe annonciateur, la personne a signalé ${joinList(items)}.'
      : 'Comme signe annonciateur, j\'ai remarqué ${joinList(items)}.';

  @override
  String auraDuration(String key) => switch (key) {
        'aura_duration_under_10s' =>
          'Le signe annonciateur a duré moins de 10 secondes.',
        'aura_duration_10_30s' =>
          'Le signe annonciateur a duré entre 10 et 30 secondes.',
        'aura_duration_30s_2m' =>
          'Le signe annonciateur a duré entre 30 secondes et 2 minutes.',
        _ =>
          'Le signe annonciateur a duré plus de 2 minutes, ou sa durée n\'est pas connue.',
      };

  @override
  String ictal(EventKind kind, List<String> clauses) {
    final when =
        kind == EventKind.aura ? 'Pendant l\'événement,' : 'Pendant la crise,';
    return '$when ${joinList(clauses)}.';
  }

  @override
  String duration(EventKind kind, Duration d) {
    final String amount;
    if (d.inSeconds < 60) {
      amount = d.inSeconds == 1 ? '1 seconde' : '${d.inSeconds} secondes';
    } else {
      final m = (d.inSeconds / 60).round();
      amount = m == 1 ? '1 minute' : '$m minutes';
    }
    return 'La durée a été d\'environ $amount.';
  }

  @override
  String seizureDuration(SeizureDuration d) => switch (d) {
        SeizureDuration.under30s => 'La crise a duré moins de 30 secondes.',
        SeizureDuration.from30sTo2m =>
          'La crise a duré entre 30 secondes et 2 minutes.',
        SeizureDuration.from2To5m => 'La crise a duré entre 2 et 5 minutes.',
        SeizureDuration.over5m => 'La crise a duré plus de 5 minutes.',
      };

  @override
  String after(List<String> clauses) => 'Ensuite, ${joinList(clauses)}.';

  @override
  String? medications(String? when, String? count) {
    if (when == 'meds_taken_regularly') {
      return 'Les médicaments avaient été pris comme prévu.';
    }
    if (when == 'meds_missed_unknown' && count == null) {
      return 'On ne sait pas s\'il y a eu des doses non prises.';
    }
    final whenText = switch (when) {
      'meds_missed_today' => 'Le jour de l\'événement',
      'meds_missed_yesterday' => 'La veille',
      'meds_missed_2_3_days' => '2-3 jours avant',
      'meds_missed_multiple_days' => 'Plusieurs jours de suite',
      _ => null,
    };
    final countText = switch (count) {
      'missed_doses_one' => 'une dose non prise ou prise en retard',
      'missed_doses_two' => 'deux doses non prises ou prises en retard',
      'missed_doses_more' =>
        'plus de deux doses non prises ou prises en retard',
      _ => null,
    };
    if (whenText == null && countText == null) return null;
    return '${whenText ?? 'Dans les jours précédents'}\u00A0: ${countText ?? 'doses non prises ou prises en retard'}.';
  }

  @override
  String? phrase(String key, Reporter reporter) {
    final w = reporter == Reporter.witness;
    return switch (key) {
      'mood_calm' => 'calme',
      'mood_stressed' => 'stress ou pression',
      'mood_anxious' => 'anxiété ou agitation',
      'mood_tired' => 'fatigue ou manque de sommeil',
      'mood_sad' => 'moral bas',
      'mood_angry' => 'colère',
      'strange_smell' => 'une odeur étrange',
      'deja_vu' => 'une sensation de déjà-vu',
      'rising_stomach' => 'une sensation qui remontait de l\'estomac',
      'sudden_fear' => 'une peur soudaine, sans raison',
      'tingling' => 'des fourmillements dans une partie du corps',
      'visual_aura' => 'des lumières, des taches ou une vision altérée',
      'sound_aura' => 'des sons étranges ou déformés',
      'speech_aura' => 'des difficultés à parler ou à trouver les mots',
      'stiffening' => 'le corps s\'est raidi',
      'jerking_rhythmic' =>
        'il y a eu des secousses rythmiques dans tout le corps',
      'stiffen_then_jerk' =>
        'le corps s\'est d\'abord raidi, puis des secousses sont apparues dans tout le corps',
      'single_jerk' => 'il y a eu une secousse brusque',
      'limp_fall' => 'le corps est devenu mou, avec une chute soudaine',
      'automatisms' =>
        'il y a eu des gestes automatiques, comme des claquements de lèvres ou des mains qui tripotent',
      'staring_blank' => w
          ? 'la personne fixait le vide, absente'
          : 'je fixais le vide, absent(e)',
      'aware_no_control' => w
          ? 'la personne était consciente mais ne contrôlait pas son corps'
          : 'j\'étais conscient(e) mais je ne contrôlais pas mon corps',
      'unresponsive_to_name' => w
          ? 'la personne ne répondait pas à son nom'
          : 'je ne répondais pas à mon nom, selon les personnes présentes',
      'fainted' =>
        w ? 'la personne a perdu connaissance' : 'j\'ai perdu connaissance',
      'confusion_none' => 'il n\'y a pas eu de confusion',
      'confusion_mild' =>
        'il y a eu un peu de confusion, mais sans perte de l\'orientation',
      'confusion_clear' =>
        'il y a eu de la confusion, avec des difficultés à s\'orienter',
      'confusion_memory_gap' => 'il est resté un trou de mémoire',
      'post_confusion' => 'il y a eu de la confusion',
      'quick_recovery' => 'la récupération a été immédiate',
      'deep_sleep' => 'un sommeil profond a suivi',
      'tongue_bite' => 'il y a eu une morsure de la langue',
      'incontinence' => 'il y a eu une perte d\'urine',
      _ => null,
    };
  }

  @override
  String? contextPhrase(String key) => switch (key) {
        'sleep_short' => 'peu de sommeil',
        'sleep_irregular' => 'horaires de sommeil inhabituels',
        'stress' => 'une journée stressante',
        'strong_emotion' => 'une émotion forte',
        'fever_illness' => 'fièvre ou maladie',
        'menstrual' => 'les règles',
        'intense_exercise' => 'un effort physique intense',
        'missed_meal' => 'un repas sauté ou un jeûne',
        'alcohol' => 'alcool',
        'heat_dehydration' => 'chaleur ou manque d\'eau',
        'flashing_lights' => 'lumières clignotantes ou écrans',
        'travel_jetlag' => 'un voyage ou un décalage horaire',
        'dose_missed_recent' =>
          'une dose non prise ou prise en retard la veille',
        'therapy_change' => 'un changement de traitement ou de dosage',
        _ => null,
      };
}
