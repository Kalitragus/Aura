/// Racconto dalle scelte in bengalese (চলিত ভাষা, Bangladesh). Traduzione
/// fedele di `narrative_it.dart`: frasi neutre rispetto al genere (in
/// bengalese verbi e pronomi non hanno genere; il testimone usa la terza
/// persona onorifica "-েন"), mai la categoria ILAE, tono neutro sui farmaci.
/// Cifre occidentali 0-9, come nel resto dell'app.
library;

import '../model/seizure_event.dart';
import 'narrative_strings.dart';

class NarrativeStringsBn extends NarrativeStrings {
  const NarrativeStringsBn();

  static const _weekdays = [
    'সোমবার',
    'মঙ্গলবার',
    'বুধবার',
    'বৃহস্পতিবার',
    'শুক্রবার',
    'শনিবার',
    'রবিবার',
  ];
  static const _months = [
    'জানুয়ারি',
    'ফেব্রুয়ারি',
    'মার্চ',
    'এপ্রিল',
    'মে',
    'জুন',
    'জুলাই',
    'আগস্ট',
    'সেপ্টেম্বর',
    'অক্টোবর',
    'নভেম্বর',
    'ডিসেম্বর',
  ];

  @override
  String opening(EventKind kind, DateTime at) {
    final what = kind == EventKind.aura ? 'অরা' : 'খিঁচুনি';
    final day = '${_weekdays[at.weekday - 1]}, ${at.day} '
        '${_months[at.month - 1]} ${at.year}';
    final hh = at.hour.toString().padLeft(2, '0');
    final mm = at.minute.toString().padLeft(2, '0');
    return '$what: $day, আনুমানিক $hh:$mm।';
  }

  @override
  String get witnessNote => 'একজন প্রত্যক্ষদর্শীর বিবরণ।';

  @override
  String get noDetails => 'দ্রুত নথিভুক্তি, আর কোনো বিবরণ নেই।';

  @override
  String joinList(List<String> items) {
    if (items.isEmpty) return '';
    if (items.length == 1) return items.first;
    return '${items.sublist(0, items.length - 1).join(', ')} '
        'এবং ${items.last}';
  }

  @override
  String context(List<String> items) =>
      'আগের কয়েক ঘণ্টায়: ${joinList(items)}।';

  @override
  String mood(List<String> items) => 'আগে মনের অবস্থা: ${joinList(items)}।';

  @override
  String aura(List<String> items, Reporter reporter) =>
      reporter == Reporter.witness
          ? 'পূর্বাভাস হিসেবে জানিয়েছেন: ${joinList(items)}।'
          : 'পূর্বাভাস হিসেবে আমি লক্ষ করেছি: ${joinList(items)}।';

  @override
  String auraDuration(String key) => switch (key) {
        'aura_duration_under_10s' =>
          'পূর্বাভাস 10 সেকেন্ডের কম সময় স্থায়ী ছিল।',
        'aura_duration_10_30s' => 'পূর্বাভাস 10 থেকে 30 সেকেন্ড স্থায়ী ছিল।',
        'aura_duration_30s_2m' =>
          'পূর্বাভাস 30 সেকেন্ড থেকে 2 মিনিট স্থায়ী ছিল।',
        _ => 'পূর্বাভাস 2 মিনিটের বেশি স্থায়ী ছিল, অথবা স্থায়িত্ব জানা নেই।',
      };

  @override
  String ictal(EventKind kind, List<String> clauses) {
    final when = kind == EventKind.aura ? 'ঘটনার সময়' : 'খিঁচুনির সময়';
    return '$when: ${joinList(clauses)}।';
  }

  @override
  String duration(EventKind kind, Duration d) {
    final String amount;
    if (d.inSeconds < 60) {
      amount = '${d.inSeconds} সেকেন্ড';
    } else {
      final m = (d.inSeconds / 60).round();
      amount = '$m মিনিট';
    }
    return 'আনুমানিক $amount স্থায়ী হয়েছিল।';
  }

  @override
  String after(List<String> clauses) => 'পরে: ${joinList(clauses)}।';

  @override
  String? medications(String? when, String? count) {
    if (when == 'meds_taken_regularly') {
      return 'ওষুধ নিয়ম অনুযায়ী নেওয়া হয়েছিল।';
    }
    if (when == 'meds_missed_unknown' && count == null) {
      return 'কোনো ডোজ নেওয়া হয়নি কিনা, তা জানা নেই।';
    }
    final whenText = switch (when) {
      'meds_missed_today' => 'ঘটনার দিন',
      'meds_missed_yesterday' => 'আগের দিন',
      'meds_missed_2_3_days' => '2-3 দিন আগে',
      'meds_missed_multiple_days' => 'পরপর কয়েক দিন',
      _ => null,
    };
    final countText = switch (count) {
      'missed_doses_one' => 'একটি ডোজ নেওয়া হয়নি বা দেরিতে নেওয়া হয়েছে',
      'missed_doses_two' => 'দুটি ডোজ নেওয়া হয়নি বা দেরিতে নেওয়া হয়েছে',
      'missed_doses_more' =>
        'দুটির বেশি ডোজ নেওয়া হয়নি বা দেরিতে নেওয়া হয়েছে',
      _ => null,
    };
    if (whenText == null && countText == null) return null;
    return '${whenText ?? 'আগের কয়েক দিনে'}: '
        '${countText ?? 'কিছু ডোজ নেওয়া হয়নি বা দেরিতে নেওয়া হয়েছে'}।';
  }

  @override
  String? phrase(String key, Reporter reporter) {
    final w = reporter == Reporter.witness;
    return switch (key) {
      // মনের অবস্থা: বিশেষ্য, লিঙ্গ-নিরপেক্ষ।
      'mood_calm' => 'শান্ত ভাব',
      'mood_stressed' => 'মানসিক চাপ বা চাপ',
      'mood_anxious' => 'উদ্বেগ বা অস্থিরতা',
      'mood_tired' => 'ক্লান্তি বা কম ঘুম',
      'mood_sad' => 'মন খারাপ',
      'mood_angry' => 'রাগ',
      // পূর্বাভাস।
      'strange_smell' => 'একটা অদ্ভুত গন্ধ',
      'deja_vu' => 'দেজা-ভু-র অনুভূতি',
      'rising_stomach' => 'পেট থেকে উপরে উঠে আসা একটা অনুভূতি',
      'sudden_fear' => 'কোনো কারণ ছাড়াই হঠাৎ ভয়',
      'tingling' => 'শরীরের একটি অংশে ঝিনঝিন',
      'visual_aura' => 'আলো, দাগ বা দৃষ্টির পরিবর্তন',
      'sound_aura' => 'অদ্ভুত বা বিকৃত শব্দ',
      'speech_aura' => 'কথা বলতে বা শব্দ খুঁজে পেতে অসুবিধা',
      // শরীর: নৈর্ব্যক্তিক বাক্যাংশ।
      'stiffening' => 'শরীর শক্ত হয়ে গিয়েছিল',
      'jerking_rhythmic' => 'সারা শরীরে তালে তালে ঝাঁকুনি হয়েছিল',
      'stiffen_then_jerk' =>
        'শরীর প্রথমে শক্ত হয়ে গিয়েছিল, তারপর সারা শরীরে ঝাঁকুনি শুরু '
            'হয়েছিল',
      'single_jerk' => 'হঠাৎ একটা ঝটকা হয়েছিল',
      'limp_fall' => 'শরীর নিস্তেজ হয়ে গিয়েছিল, সঙ্গে হঠাৎ পড়ে যাওয়া',
      'automatisms' => 'নিজে থেকে কিছু অঙ্গভঙ্গি হয়েছিল, যেমন ঠোঁট চপচপ '
          'করা বা হাত দিয়ে কিছু হাতড়ানো',
      // চেতনা: কে লিখছেন সেই অনুযায়ী ক্রিয়ার পুরুষ।
      'staring_blank' => w
          ? 'শূন্য দৃষ্টিতে তাকিয়ে ছিলেন, অন্যমনস্ক'
          : 'আমি শূন্য দৃষ্টিতে তাকিয়ে ছিলাম, অন্যমনস্ক',
      'aware_no_control' => w
          ? 'সচেতন ছিলেন কিন্তু শরীর নিয়ন্ত্রণ করতে পারছিলেন না'
          : 'আমি সচেতন ছিলাম কিন্তু শরীর নিয়ন্ত্রণ করতে পারছিলাম না',
      'unresponsive_to_name' => w
          ? 'নিজের নাম ধরে ডাকলে সাড়া দিচ্ছিলেন না'
          : 'উপস্থিত ব্যক্তিদের মতে, আমার নাম ধরে ডাকলে আমি সাড়া '
              'দিচ্ছিলাম না',
      'fainted' => w ? 'জ্ঞান হারিয়েছিলেন' : 'আমি জ্ঞান হারিয়েছিলাম',
      // পরে।
      'confusion_none' => 'কোনো বিভ্রান্তি ছিল না',
      'confusion_mild' => 'কিছুটা বিভ্রান্তি ছিল, তবে স্থান-কালের বোধ হারায়নি',
      'confusion_clear' => 'বিভ্রান্তি ছিল, স্থান-কাল বুঝতে কষ্ট হচ্ছিল',
      'confusion_memory_gap' => 'স্মৃতিতে একটা ফাঁক থেকে গেছে',
      'post_confusion' => 'বিভ্রান্তি ছিল',
      'quick_recovery' => 'সঙ্গে সঙ্গে স্বাভাবিক অবস্থা ফিরে এসেছিল',
      'deep_sleep' => 'এরপর গভীর ঘুম হয়েছিল',
      'tongue_bite' => 'জিভে কামড় লেগেছিল',
      'incontinence' => 'প্রস্রাব বেরিয়ে গিয়েছিল',
      _ => null,
    };
  }

  @override
  String? contextPhrase(String key) => switch (key) {
        'sleep_short' => 'কম ঘুম',
        'sleep_irregular' => 'স্বাভাবিকের চেয়ে আলাদা সময়ে ঘুম',
        'stress' => 'মানসিক চাপের একটি দিন',
        'strong_emotion' => 'একটি তীব্র আবেগ',
        'fever_illness' => 'জ্বর বা অসুস্থতা',
        'menstrual' => 'মাসিক (পিরিয়ড)',
        'intense_exercise' => 'কঠোর শারীরিক পরিশ্রম',
        'missed_meal' => 'খাবার না খাওয়া বা উপোস',
        'alcohol' => 'মদ্যপান',
        'heat_dehydration' => 'গরম বা কম পানি পান',
        'flashing_lights' => 'জ্বলা-নেভা আলো বা স্ক্রিন',
        'travel_jetlag' => 'ভ্রমণ বা টাইম জোন পরিবর্তন',
        'dose_missed_recent' =>
          'আগের দিন একটি ডোজ নেওয়া হয়নি বা দেরিতে নেওয়া হয়েছে',
        'therapy_change' => 'চিকিৎসা বা ডোজের পরিবর্তন',
        _ => null,
      };
}
