/// Account built from the answers, in English (docs/RIFACIMENTO.md §9).
/// Faithful translation of `narrative_it.dart`: gender-neutral ("the
/// person", singular "their"), never the ILAE category, neutral tone on
/// medication.
library;

import '../model/seizure_event.dart';
import 'narrative_strings.dart';

class NarrativeStringsEn extends NarrativeStrings {
  const NarrativeStringsEn();

  static const _weekdays = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday',
  ];
  static const _months = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];

  @override
  String opening(EventKind kind, DateTime at) {
    final what = kind == EventKind.aura ? 'Aura' : 'Seizure';
    final day = '${_weekdays[at.weekday - 1]} ${at.day} '
        '${_months[at.month - 1]} ${at.year}';
    final hh = at.hour.toString().padLeft(2, '0');
    final mm = at.minute.toString().padLeft(2, '0');
    return '$what on $day, at about $hh:$mm.';
  }

  @override
  String get witnessNote => 'Account given by a witness.';

  @override
  String get noDetails => 'Quick entry, with no other details.';

  @override
  String joinList(List<String> items) {
    if (items.isEmpty) return '';
    if (items.length == 1) return items.first;
    return '${items.sublist(0, items.length - 1).join(', ')} '
        'and ${items.last}';
  }

  @override
  String context(List<String> items) =>
      'In the hours before: ${joinList(items)}.';

  @override
  String mood(List<String> items) => 'Mood beforehand: ${joinList(items)}.';

  @override
  String aura(List<String> items, Reporter reporter) =>
      reporter == Reporter.witness
          ? 'As a warning sign, the person reported ${joinList(items)}.'
          : 'As a warning sign, I noticed ${joinList(items)}.';

  @override
  String auraDuration(String key) => switch (key) {
        'aura_duration_under_10s' =>
          'The warning sign lasted less than 10 seconds.',
        'aura_duration_10_30s' =>
          'The warning sign lasted between 10 and 30 seconds.',
        'aura_duration_30s_2m' =>
          'The warning sign lasted between 30 seconds and 2 minutes.',
        _ => 'The warning sign lasted more than 2 minutes, or the duration '
            'is not known.',
      };

  @override
  String ictal(EventKind kind, List<String> clauses) {
    final when =
        kind == EventKind.aura ? 'During the event' : 'During the seizure';
    return '$when ${joinList(clauses)}.';
  }

  @override
  String duration(EventKind kind, Duration d) {
    final String amount;
    if (d.inSeconds < 60) {
      amount = d.inSeconds == 1 ? '1 second' : '${d.inSeconds} seconds';
    } else {
      final m = (d.inSeconds / 60).round();
      amount = m == 1 ? '1 minute' : '$m minutes';
    }
    return 'It lasted about $amount.';
  }

  @override
  String seizureDuration(SeizureDuration d) => switch (d) {
        SeizureDuration.under30s => 'The seizure lasted less than 30 seconds.',
        SeizureDuration.from30sTo2m =>
          'The seizure lasted between 30 seconds and 2 minutes.',
        SeizureDuration.from2To5m =>
          'The seizure lasted between 2 and 5 minutes.',
        SeizureDuration.over5m => 'The seizure lasted more than 5 minutes.',
      };

  @override
  String after(List<String> clauses) => 'Afterwards ${joinList(clauses)}.';

  @override
  String? medications(String? when, String? count) {
    if (when == 'meds_taken_regularly') {
      return 'The medication had been taken as planned.';
    }
    if (when == 'meds_missed_unknown' && count == null) {
      return 'It is not known whether any doses were not taken.';
    }
    final whenText = switch (when) {
      'meds_missed_today' => 'On the day of the event',
      'meds_missed_yesterday' => 'The day before',
      'meds_missed_2_3_days' => '2-3 days before',
      'meds_missed_multiple_days' => 'For several days in a row',
      _ => null,
    };
    final countText = switch (count) {
      'missed_doses_one' => 'one dose not taken or taken late',
      'missed_doses_two' => 'two doses not taken or taken late',
      'missed_doses_more' => 'more than two doses not taken or taken late',
      _ => null,
    };
    if (whenText == null && countText == null) return null;
    return '${whenText ?? 'In the days before'}: '
        '${countText ?? 'doses not taken or taken late'}.';
  }

  @override
  String? phrase(String key, Reporter reporter) {
    final w = reporter == Reporter.witness;
    return switch (key) {
      // Mood: noun phrases, neutral.
      'mood_calm' => 'calm',
      'mood_stressed' => 'stress or pressure',
      'mood_anxious' => 'anxiety or agitation',
      'mood_tired' => 'tiredness or little sleep',
      'mood_sad' => 'low mood',
      'mood_angry' => 'anger',
      // Warning sign: object of "I noticed" / "the person reported".
      'strange_smell' => 'a strange smell',
      'deja_vu' => 'a feeling of déjà vu',
      'rising_stomach' => 'a feeling rising from the stomach',
      'sudden_fear' => 'sudden fear, for no reason',
      'tingling' => 'tingling in one part of the body',
      'visual_aura' => 'lights, spots or altered vision',
      'sound_aura' => 'strange or distorted sounds',
      'speech_aura' => 'difficulty speaking or finding words',
      // Body: impersonal clauses.
      'stiffening' => 'the body went stiff',
      'jerking_rhythmic' => 'there was rhythmic jerking all over the body',
      'stiffen_then_jerk' =>
        'the body first went stiff, then jerking started all over the body',
      'single_jerk' => 'there was a sudden jerk',
      'limp_fall' => 'the body went limp, with a sudden fall',
      'automatisms' => 'there were automatic movements, such as lip '
          'smacking or fumbling hands',
      // Awareness: subject depends on who is writing.
      'staring_blank' => w
          ? 'the person was staring blankly, absent'
          : 'I was staring blankly, absent',
      'aware_no_control' => w
          ? 'the person was aware but could not control their body'
          : 'I was aware but could not control my body',
      'unresponsive_to_name' => w
          ? 'the person did not respond to their own name'
          : 'I did not respond to my name, according to those present',
      'fainted' => w ? 'the person lost consciousness' : 'I lost consciousness',
      // After.
      'confusion_none' => 'there was no confusion',
      'confusion_mild' =>
        'there was a little confusion, but without losing orientation',
      'confusion_clear' =>
        'there was confusion, with difficulty getting oriented',
      'confusion_memory_gap' => 'a memory gap remained',
      'post_confusion' => 'there was confusion',
      'quick_recovery' => 'recovery was immediate',
      'deep_sleep' => 'deep sleep followed',
      'tongue_bite' => 'the tongue was bitten',
      'incontinence' => 'there was a loss of urine',
      _ => null,
    };
  }

  @override
  String? contextPhrase(String key) => switch (key) {
        'sleep_short' => 'little sleep',
        'sleep_irregular' => 'sleep times different from usual',
        'stress' => 'a stressful day',
        'strong_emotion' => 'a strong emotion',
        'fever_illness' => 'fever or illness',
        'menstrual' => 'the menstrual period',
        'intense_exercise' => 'intense physical exertion',
        'missed_meal' => 'a skipped meal or fasting',
        'alcohol' => 'alcohol',
        'heat_dehydration' => 'heat or not enough water',
        'flashing_lights' => 'flashing lights or screens',
        'travel_jetlag' => 'travel or a time zone change',
        'dose_missed_recent' => 'a dose not taken or taken late the day before',
        'therapy_change' => 'a change of treatment or dosage',
        _ => null,
      };
}
