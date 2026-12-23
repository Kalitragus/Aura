/// বাংলা (bn): চলিত ভাষা, বাংলাদেশে যেমন বলা হয়; ব্যবহারকারীর সঙ্গে "আপনি"।
///
/// Testi di dominio in bengalese. Le chiavi (descrittori, fattori, famiglie)
/// restano quelle italiane. Scelte (vedi STATO.md della traduzione):
/// - etichette per il testimone in terza persona onorifica ("ছিলেন"): in
///   bengalese verbi e pronomi non hanno genere, quindi il testo è neutro;
/// - "crisi" = "খিঁচুনি" (parola corrente in Bangladesh); le etichette ILAE
///   affiancano il termine inglese tra parentesi, come lo usano i medici;
/// - farmaci con tono neutro ("নেওয়া হয়নি বা দেরিতে নেওয়া হয়েছে");
/// - cifre occidentali 0-9, come nel resto dell'app.
///
/// Traduzione automatica rivista: prima di un uso reale serve la revisione di
/// un madrelingua sanitario e del neurologo (docs/RIFACIMENTO.md §8.2).
library;

import '../engine/seizure_classifier.dart' show ConfidenceLevel, ConflictCode;
import '../model/ilae.dart';
import 'domain_strings.dart';

/// Etichette in prima persona (chi ha avuto l'evento).
const Map<String, String> _descriptorLabels = {
  // মনের অবস্থা
  'mood_calm': 'আমি শান্ত ছিলাম',
  'mood_stressed': 'আমি মানসিক চাপে / চাপের মধ্যে ছিলাম',
  'mood_anxious': 'আমি উদ্বিগ্ন / অস্থির ছিলাম',
  'mood_tired': 'আমি খুব ক্লান্ত ছিলাম / কম ঘুমিয়েছিলাম',
  'mood_sad': 'আমার মন খারাপ ছিল',
  'mood_angry': 'আমি রেগে ছিলাম',
  // ওষুধ
  'meds_taken_regularly': 'না, নিয়ম অনুযায়ী নেওয়া হয়েছে',
  'meds_missed_unknown': 'জানি না / মনে নেই',
  'meds_missed_today': 'হ্যাঁ, আজ / শেষ নির্ধারিত ডোজ',
  'meds_missed_yesterday': 'হ্যাঁ, গতকাল',
  'meds_missed_2_3_days': 'হ্যাঁ, 2-3 দিন আগে',
  'meds_missed_multiple_days': 'হ্যাঁ, পরপর কয়েক দিন',
  // যে ডোজ নেওয়া হয়নি
  'missed_doses_one': 'একটি ডোজ',
  'missed_doses_two': 'দুটি ডোজ',
  'missed_doses_more': 'দুটির বেশি ডোজ',
  'missed_doses_unknown': 'জানি না',
  // ইন্দ্রিয় / পূর্বাভাস
  'strange_smell': 'আমি একটা অদ্ভুত গন্ধ পেয়েছিলাম',
  'deja_vu': 'দেজা-ভু-র অনুভূতি',
  'rising_stomach': 'পেট থেকে উপরে উঠে আসা একটা অনুভূতি',
  'sudden_fear': 'কোনো কারণ ছাড়াই হঠাৎ ভয়',
  'tingling': 'শরীরের একটি অংশে ঝিনঝিন',
  'visual_aura': 'আলো, দাগ বা দৃষ্টির পরিবর্তন',
  'sound_aura': 'অদ্ভুত বা বিকৃত শব্দ',
  'speech_aura': 'কথা বলতে বা শব্দ খুঁজে পেতে অসুবিধা',
  // বিভ্রান্তি
  'confusion_none': 'না, আমার মাথা পরিষ্কার ছিল',
  'confusion_mild': 'একটু বিভ্রান্ত, কিন্তু কোথায় আছি বুঝতে পারছিলাম',
  'confusion_clear': 'বিভ্রান্ত / কোথায় আছি বুঝতে কষ্ট হচ্ছিল',
  'confusion_memory_gap': 'আমার স্মৃতিতে একটা ফাঁক আছে',
  // অরার স্থায়িত্ব
  'aura_duration_under_10s': '10 সেকেন্ডের কম',
  'aura_duration_10_30s': '10-30 সেকেন্ড',
  'aura_duration_30s_2m': '30 সেকেন্ড - 2 মিনিট',
  'aura_duration_over_2m_unknown': '2 মিনিটের বেশি / জানি না',
  // শরীর
  'stiffening': 'শরীর শক্ত হয়ে গিয়েছিল',
  'jerking_rhythmic': 'সারা শরীরে তালে তালে ঝাঁকুনি',
  'stiffen_then_jerk': 'প্রথমে শক্ত হয়ে যাওয়া, তারপর সারা শরীরে ঝাঁকুনি',
  'single_jerk': 'হঠাৎ একটা ঝটকা (হাত, পা বা সারা শরীর)',
  'limp_fall': 'শরীর নিস্তেজ হয়ে গিয়েছিল / হঠাৎ পড়ে যাওয়া',
  'automatisms':
      'নিজে থেকে হওয়া অঙ্গভঙ্গি (ঠোঁট চপচপ করা, হাত দিয়ে কিছু হাতড়ানো)',
  // চেতনা
  'fainted': 'আমি জ্ঞান হারিয়েছিলাম / অজ্ঞান হয়ে গিয়েছিলাম',
  'staring_blank': 'আমি শূন্য দৃষ্টিতে তাকিয়ে ছিলাম, অন্যমনস্ক',
  'aware_no_control': 'আমি সচেতন ছিলাম কিন্তু শরীর নিয়ন্ত্রণ করতে পারছিলাম না',
  'unresponsive_to_name': 'ডাকলে সাড়া দিচ্ছিলাম না (প্রত্যক্ষদর্শী দেখেছেন)',
  // পরে
  'post_confusion': 'খিঁচুনির পরে বিভ্রান্তি',
  'deep_sleep': 'ঠিক পরেই গভীর ঘুম',
  'tongue_bite': 'জিভে কামড়',
  'incontinence': 'প্রস্রাব বেরিয়ে যাওয়া',
  'quick_recovery': 'সঙ্গে সঙ্গে স্বাভাবিক, যেন কিছুই হয়নি',
};

/// Varianti per il testimone (terza persona onorifica, senza genere). Le
/// chiavi assenti usano l'etichetta in prima persona, già impersonale.
const Map<String, String> _witnessDescriptorLabels = {
  'mood_calm': 'শান্ত ছিলেন',
  'mood_stressed': 'মানসিক চাপে / চাপের মধ্যে ছিলেন',
  'mood_anxious': 'উদ্বিগ্ন / অস্থির ছিলেন',
  'mood_tired': 'খুব ক্লান্ত ছিলেন / কম ঘুমিয়েছিলেন',
  'mood_sad': 'মন খারাপ ছিল',
  'mood_angry': 'রেগে ছিলেন',
  'meds_missed_unknown': 'জানি না',
  'strange_smell': 'একটা অদ্ভুত গন্ধ',
  'sudden_fear': 'হঠাৎ ভয়',
  'confusion_none': 'না, মাথা পরিষ্কার ছিল',
  'confusion_mild': 'একটু বিভ্রান্ত ছিলেন, কিন্তু কোথায় আছেন বুঝতে পারছিলেন',
  'confusion_clear': 'বিভ্রান্ত ছিলেন / কোথায় আছেন বুঝতে কষ্ট হচ্ছিল',
  'confusion_memory_gap': 'কী ঘটেছে মনে করতে পারছেন না',
  'fainted': 'জ্ঞান হারিয়েছিলেন / অজ্ঞান হয়ে গিয়েছিলেন',
  'staring_blank': 'শূন্য দৃষ্টিতে তাকিয়ে ছিলেন, অন্যমনস্ক',
  'aware_no_control':
      'সচেতন মনে হচ্ছিল কিন্তু শরীর নিয়ন্ত্রণ করতে পারছিলেন না '
          '(পরে তাঁকে জিজ্ঞেস করুন)',
  'unresponsive_to_name': 'ডাকলে সাড়া দিচ্ছিলেন না',
};

const Map<String, String> _contextLabels = {
  'sleep_short': 'আমি কম ঘুমিয়েছিলাম',
  'sleep_irregular': 'ঘুমের সময় স্বাভাবিকের চেয়ে আলাদা',
  'stress': 'মানসিক চাপের দিন',
  'strong_emotion': 'তীব্র আবেগ (ভালো বা খারাপ)',
  'fever_illness': 'জ্বর বা অসুস্থতা',
  'menstrual': 'মাসিক (পিরিয়ড)',
  'intense_exercise': 'কঠোর শারীরিক পরিশ্রম',
  'missed_meal': 'খাবার না খাওয়া বা উপোস',
  'alcohol': 'আমি মদ্যপান করেছিলাম',
  'heat_dehydration': 'গরম বা কম পানি পান',
  'flashing_lights': 'জ্বলা-নেভা আলো বা স্ক্রিন',
  'travel_jetlag': 'ভ্রমণ বা টাইম জোন পরিবর্তন',
  'dose_missed_recent': 'ডোজ নেওয়া হয়নি বা দেরিতে নেওয়া হয়েছে (গতকাল)',
  'therapy_change': 'চিকিৎসা বা ডোজের পরিবর্তন',
};

const Map<String, String> _witnessContextLabels = {
  'sleep_short': 'কম ঘুমিয়েছিলেন',
  'alcohol': 'মদ্যপান করেছিলেন',
};

const Map<String, String> _familyLabels = {
  "Stato d'animo": 'মনের অবস্থা',
  'Farmaci': 'ওষুধ',
  'Dosi saltate': 'যে ডোজ নেওয়া হয়নি',
  'Sensi / preavviso': 'ইন্দ্রিয় / পূর্বাভাস',
  'Confusione': 'বিভ্রান্তি',
  'Durata aura': 'অরার স্থায়িত্ব',
  'Corpo': 'শরীর',
  'Coscienza': 'চেতনা',
  'Dopo': 'পরে',
  'Sonno': 'ঘুম',
  'Emozioni': 'আবেগ',
  'Salute': 'স্বাস্থ্য',
  'Alimentazione': 'খাওয়াদাওয়া',
  'Ambiente': 'পরিবেশ',
  'Terapia': 'চিকিৎসা',
};

/// Sinonimi colloquiali scritti a mano: come scrive davvero una persona
/// confusa o un familiare in Bangladesh (anche parole inglesi d'uso comune,
/// es. "টেনশন", "মিস"). Il matcher confronta parola per parola, senza radice:
/// per questo ci sono più forme verbali.
const Map<String, List<String>> _descriptorSynonyms = {
  'mood_calm': [
    'শান্ত ছিলাম',
    'শান্ত',
    'ভালো ছিলাম',
    'মন ভালো ছিল',
    'রিল্যাক্স'
  ],
  'mood_stressed': [
    'টেনশন', 'টেনশনে ছিলাম', 'চাপে ছিলাম', 'মানসিক চাপ', 'স্ট্রেস', //
    'কাজের চাপ', 'প্রেশার',
  ],
  'mood_anxious': [
    'দুশ্চিন্তা', 'উদ্বিগ্ন', 'অস্থির', 'অস্থির লাগছিল', 'ভয় ভয় লাগছিল', //
    'বুক ধড়ফড়', 'নার্ভাস',
  ],
  'mood_tired': [
    'ক্লান্ত', 'খুব ক্লান্ত', 'ক্লান্ত লাগছিল', 'শরীর ভেঙে আসছিল', //
    'ঘুম হয়নি', 'কম ঘুম', 'অবসন্ন',
  ],
  'mood_sad': [
    'মন খারাপ',
    'মন খারাপ ছিল',
    'দুঃখ',
    'বিষণ্ণ',
    'ডিপ্রেসড',
    'কান্না পাচ্ছিল',
  ],
  'mood_angry': [
    'রাগ', 'রেগে ছিলাম', 'রাগ হয়েছিল', 'মেজাজ খারাপ', 'বিরক্ত', //
    'রেগে গিয়েছিলাম',
  ],
  'meds_taken_regularly': [
    'ওষুধ ঠিকমতো খেয়েছি', 'নিয়মিত ওষুধ খাই', 'সব ডোজ নিয়েছি', //
    'ঠিক সময়ে ওষুধ', 'ওষুধ মিস হয়নি',
  ],
  'meds_missed_unknown': [
    'মনে নেই ওষুধ খেয়েছি কিনা',
    'ওষুধের কথা মনে নেই',
    'ওষুধ খেয়েছি কিনা জানি না',
  ],
  'meds_missed_today': [
    'আজ ওষুধ খাইনি',
    'আজ ওষুধ খাওয়া হয়নি',
    'আজকের ডোজ',
    'আজ ওষুধ মিস',
  ],
  'meds_missed_yesterday': [
    'গতকাল ওষুধ খাইনি',
    'কাল ওষুধ খাইনি',
    'গতকালের ডোজ',
    'কাল ওষুধ মিস',
  ],
  'meds_missed_2_3_days': [
    'দুই তিন দিন আগে',
    'দু তিন দিন আগে',
    '2 3 দিন আগে',
    'পরশু ওষুধ খাইনি',
  ],
  'meds_missed_multiple_days': [
    'কয়েক দিন ওষুধ খাইনি', 'অনেক দিন ওষুধ খাইনি', 'কয়েক দিন ধরে ওষুধ বন্ধ', //
    'পরপর কয়েক দিন',
  ],
  'missed_doses_one': ['একটা ডোজ', 'এক ডোজ', 'একটি ডোজ', 'একবার খাইনি'],
  'missed_doses_two': ['দুটো ডোজ', 'দুই ডোজ', 'দুটি ডোজ', 'দুবার খাইনি'],
  'missed_doses_more': [
    'অনেকগুলো ডোজ',
    'দুটোর বেশি ডোজ',
    'কয়েকটা ডোজ',
    'তিনটা ডোজ',
  ],
  'missed_doses_unknown': ['কয়টা ডোজ জানি না', 'কতগুলো ডোজ মনে নেই'],
  'strange_smell': [
    'অদ্ভুত গন্ধ', 'বাজে গন্ধ', 'পোড়া গন্ধ', 'গন্ধ পাচ্ছিলাম', 'আজব গন্ধ', //
    'পচা গন্ধ',
  ],
  'deja_vu': [
    'দেজা ভু', 'আগেও ঘটেছে', 'আগে দেখেছি মনে হচ্ছিল', 'সব চেনা চেনা লাগছিল', //
    'আগেও এমন হয়েছে',
  ],
  'rising_stomach': [
    'পেট থেকে উঠে আসছিল', 'পেটের ভেতর থেকে উপরে উঠছিল', //
    'বুকের দিকে উঠে আসছিল', 'পেট থেকে কিছু উঠছিল', 'পেটে অদ্ভুত লাগছিল',
  ],
  'sudden_fear': [
    'হঠাৎ ভয়', 'কারণ ছাড়া ভয়', 'কোনো কারণ ছাড়া ভয়',
    'কোনো কারণ ছাড়াই ভয়', //
    'ভয় পেয়ে গেলাম', 'আতঙ্ক', 'বুক কেঁপে উঠল',
  ],
  'tingling': [
    'ঝিনঝিন', 'ঝিঁঝিঁ', 'শিরশির', 'অবশ লাগছিল', 'পিন ফোটার মতো', //
    'হাতে ঝিনঝিন', 'পায়ে ঝিনঝিন',
  ],
  'visual_aura': [
    'চোখে আলো', 'আলোর ঝলক', 'চোখে দাগ', 'ঝাপসা দেখছিলাম', 'চোখে অন্ধকার', //
    'রঙিন আলো', 'উল্টাপাল্টা দেখছিলাম',
  ],
  'sound_aura': [
    'অদ্ভুত শব্দ', 'কানে শব্দ', 'কানে ভোঁ ভোঁ', 'আওয়াজ শুনছিলাম', //
    'শব্দ বিকৃত', 'কান বন্ধ হয়ে',
  ],
  'speech_aura': [
    'কথা বলতে পারছিলাম না', 'কথা আটকে যাচ্ছিল', 'শব্দ খুঁজে পাচ্ছিলাম না', //
    'কথা জড়িয়ে যাচ্ছিল', 'মুখে কথা আসছিল না',
  ],
  'confusion_none': [
    'মাথা পরিষ্কার ছিল', 'সব বুঝতে পারছিলাম', 'স্বাভাবিক ছিলাম', //
    'বিভ্রান্ত ছিলাম না',
  ],
  'confusion_mild': [
    'একটু বিভ্রান্ত', 'একটু এলোমেলো', 'হালকা ঘোর', 'একটু গুলিয়ে যাচ্ছিল', //
    'মাথা একটু ভার',
  ],
  'confusion_clear': [
    'খুব বিভ্রান্ত', 'কোথায় আছি বুঝতে পারছিলাম না', //
    'কিছু চিনতে পারছিলাম না', 'মাথা কাজ করছিল না', 'ঘোরের মধ্যে', //
    'সব গুলিয়ে গিয়েছিল',
  ],
  'confusion_memory_gap': [
    'কিছু মনে নেই', 'মনে করতে পারছি না', 'স্মৃতি ফাঁকা', 'স্মৃতিতে ফাঁক', //
    'কী হয়েছিল মনে নেই', 'মাঝখানের কিছু মনে নেই',
  ],
  'aura_duration_under_10s': [
    'কয়েক সেকেন্ড',
    'খুব অল্প সময়',
    'এক মুহূর্ত',
    '10 সেকেন্ডের কম',
  ],
  'aura_duration_10_30s': [
    '10 থেকে 30 সেকেন্ড',
    'দশ সেকেন্ড',
    'বিশ সেকেন্ড',
    'আধা মিনিটের কম',
  ],
  'aura_duration_30s_2m': [
    'এক মিনিট',
    'এক দুই মিনিট',
    'আধা মিনিট',
    'দুই মিনিটের কম',
  ],
  'aura_duration_over_2m_unknown': [
    'অনেকক্ষণ',
    'দুই মিনিটের বেশি',
    'অনেক সময় ধরে',
    'কতক্ষণ জানি না',
  ],
  'stiffening': [
    'শরীর শক্ত', 'শক্ত হয়ে গেল', 'শক্ত হয়ে গিয়েছিল', 'কাঠ হয়ে গেল', //
    'শরীর টানটান', 'হাত পা শক্ত',
  ],
  'jerking_rhythmic': [
    'খিঁচুনি', 'ঝাঁকুনি', 'সারা শরীর কাঁপছিল', 'হাত পা ঝাঁকাচ্ছিল', //
    'শরীর ঝাঁকুনি দিচ্ছিল', 'তালে তালে ঝাঁকুনি', 'হাত পা ছুড়ছিল',
  ],
  'stiffen_then_jerk': [
    'প্রথমে শক্ত তারপর ঝাঁকুনি', 'শক্ত হয়ে তারপর কাঁপতে শুরু', //
    'শক্ত হয়ে গেল তারপর খিঁচুনি', 'আগে শক্ত পরে ঝাঁকুনি',
  ],
  'single_jerk': [
    'একটা ঝটকা', 'হঠাৎ ঝটকা', 'চমকে উঠল', 'এক ঝাঁকুনি', 'হাত ছিটকে গেল', //
    'লাফিয়ে উঠল',
  ],
  'limp_fall': [
    'ধপ করে পড়ে গেল', 'হঠাৎ পড়ে গেলাম', 'শরীর নেতিয়ে পড়ল', //
    'নিস্তেজ হয়ে পড়ে', 'লুটিয়ে পড়ল', 'পড়ে গিয়েছিলাম',
  ],
  'automatisms': [
    'ঠোঁট চাটছিল', 'ঠোঁট চপচপ', 'মুখ নাড়ছিল', 'চিবানোর মতো', //
    'হাত দিয়ে কিছু খুঁটছিল', 'জামা টানছিল', 'একই কাজ বারবার',
  ],
  'fainted': [
    'জ্ঞান হারিয়েছিলাম', 'জ্ঞান হারালাম', 'অজ্ঞান হয়ে গেলাম', 'অজ্ঞান', //
    'বেহুঁশ', 'হুঁশ ছিল না', 'জ্ঞান ছিল না',
  ],
  'staring_blank': [
    'শূন্যে তাকিয়ে', 'ফ্যালফ্যাল করে তাকিয়ে', 'এক দৃষ্টিতে তাকিয়ে', //
    'চোখ স্থির', 'অন্যমনস্ক', 'যেন কোথাও নেই', 'ফাঁকা দৃষ্টি',
  ],
  // Niente "কিন্তু" nei sinonimi: è una parola di confine del matcher.
  'aware_no_control': [
    'সব বুঝছিলাম শরীর নড়ছিল না', 'শরীর নিয়ন্ত্রণ করতে পারছিলাম না', //
    'নিজের শরীর বশে ছিল না', 'সজাগ ছিলাম নড়তে পারছিলাম না', //
    'শরীর কথা শুনছিল না',
  ],
  'unresponsive_to_name': [
    'ডাকলে সাড়া দেয়নি', 'ডাকলে সাড়া দিচ্ছিল না', 'সাড়া দিচ্ছিল না', //
    'নাম ধরে ডাকলেও', 'কোনো সাড়া নেই', 'সাড়া দিচ্ছিলেন না',
  ],
  'post_confusion': [
    'পরে বিভ্রান্ত', 'পরে কিছু বুঝতে পারছিলাম না', 'ঘোর লাগা', //
    'পরে এলোমেলো লাগছিল', 'পরে মাথা ঘোলাটে',
  ],
  'deep_sleep': [
    'গভীর ঘুম', 'ঘুমিয়ে পড়লাম', 'অনেকক্ষণ ঘুমিয়েছি', 'পরে খুব ঘুম', //
    'ঘুমিয়ে পড়েছিল',
  ],
  'tongue_bite': [
    'জিভ কামড়',
    'জিভ কেটে',
    'জিভে কামড়',
    'জিহ্বা কামড়',
    'মুখে রক্ত'
  ],
  'incontinence': [
    'প্রস্রাব হয়ে গেছে', 'প্রস্রাব বেরিয়ে', 'কাপড় ভিজে', 'প্যান্ট ভিজে', //
    'পেশাব হয়ে',
  ],
  'quick_recovery': [
    'সঙ্গে সঙ্গে ঠিক', 'সাথে সাথে স্বাভাবিক', 'যেন কিছুই হয়নি', //
    'তাড়াতাড়ি ঠিক হয়ে গেলাম', 'সাথে সাথে ভালো',
  ],
};

const Map<String, List<String>> _contextSynonyms = {
  'sleep_short': [
    'কম ঘুম', 'ঘুম কম হয়েছে', 'রাতে ঘুম হয়নি', 'রাত জেগে', 'ঘুমাইনি', //
    'কম ঘুমিয়েছি',
  ],
  'sleep_irregular': [
    'অনিয়মিত ঘুম', 'দেরিতে ঘুমিয়েছি', 'ঘুমের সময় এলোমেলো', 'নাইট ডিউটি', //
    'রাতের শিফট',
  ],
  'stress': ['টেনশন', 'চাপ', 'স্ট্রেস', 'কাজের চাপ', 'পরীক্ষা', 'ঝামেলার দিন'],
  'strong_emotion': [
    'খুব খুশি', 'খুব কষ্ট', 'ঝগড়া', 'দুঃসংবাদ', 'খুব উত্তেজিত', //
    'কান্নাকাটি', 'খারাপ খবর',
  ],
  'fever_illness': [
    'জ্বর',
    'অসুস্থ',
    'সর্দি',
    'ঠান্ডা লেগেছে',
    'পেট খারাপ',
    'বমি',
    'ইনফেকশন',
  ],
  'menstrual': ['মাসিক', 'পিরিয়ড', 'ঋতুস্রাব', 'মাসিকের সময়'],
  'intense_exercise': [
    'ব্যায়াম',
    'খেলাধুলা',
    'ভারী কাজ',
    'জিম',
    'দৌড়',
    'অনেক পরিশ্রম',
  ],
  'missed_meal': [
    'কিছু খাইনি', 'ভাত খাইনি', 'না খেয়ে', 'রোজা', 'উপোস', 'খাবার বাদ', //
    'নাস্তা করিনি',
  ],
  'alcohol': ['মদ', 'মদ খেয়েছি', 'অ্যালকোহল', 'বিয়ার', 'ড্রিংক'],
  'heat_dehydration': ['গরম', 'পানি কম', 'পানিশূন্যতা', 'রোদে', 'পানি খাইনি'],
  'flashing_lights': [
    'জ্বলা নেভা আলো', 'মোবাইল স্ক্রিন', 'টিভি', 'ভিডিও গেম', 'ঝিকমিক আলো', //
    'ডিস্কো লাইট', 'কম্পিউটার',
  ],
  'travel_jetlag': [
    'ভ্রমণ',
    'সফর',
    'জেট ল্যাগ',
    'বিমান',
    'লম্বা যাত্রা',
    'টাইম জোন'
  ],
  'dose_missed_recent': ['ওষুধ খাইনি', 'ডোজ মিস', 'ওষুধ দেরিতে', 'ওষুধ বাদ'],
  'therapy_change': [
    'নতুন ওষুধ', 'ওষুধ বদলেছে', 'ডোজ বদলেছে', 'ডোজ কমিয়েছে', //
    'ডোজ বাড়িয়েছে', 'ওষুধ পাল্টানো',
  ],
};

/// Etichette ILAE (glossario fisso: lib/l10n/glossary/glossary_bn.json),
/// con il termine inglese tra parentesi come lo usano i medici.
const Map<String, String> _subtypeLabels = {
  'tonic_clonic': 'টনিক-ক্লোনিক খিঁচুনি (tonic-clonic seizure)',
  'focal_to_bilateral_tonic_clonic':
      'ফোকাল খিঁচুনি, যা দ্বিপার্শ্বিক টনিক-ক্লোনিক (bilateral tonic-clonic) '
          'খিঁচুনিতে রূপ নেয় (focal to bilateral tonic-clonic)',
  'absence': 'অ্যাবসেন্স (absence)',
  'myoclonic': 'মায়োক্লোনিক খিঁচুনি (myoclonic seizure)',
  'atonic': 'অ্যাটোনিক খিঁচুনি (atonic seizure)',
  'tonic': 'টনিক খিঁচুনি (tonic seizure)',
  'clonic': 'ক্লোনিক খিঁচুনি (clonic seizure)',
  'focal_aware': 'ফোকাল খিঁচুনি, সচেতনতা বজায় (focal aware)',
  'focal_impaired_awareness':
      'ফোকাল খিঁচুনি, সচেতনতা ব্যাহত (focal impaired awareness)',
};

class DomainStringsBn extends DomainStrings {
  const DomainStringsBn();

  @override
  String get languageCode => 'bn';

  @override
  String descriptorLabel(String key, {bool witness = false}) {
    if (witness) {
      final w = _witnessDescriptorLabels[key];
      if (w != null) return w;
    }
    return _descriptorLabels[key] ?? key;
  }

  @override
  String contextLabel(String key, {bool witness = false}) {
    if (witness) {
      final w = _witnessContextLabels[key];
      if (w != null) return w;
    }
    return _contextLabels[key] ?? key;
  }

  @override
  String familyLabel(String family) => _familyLabels[family] ?? family;

  @override
  List<String> descriptorSynonyms(String key) =>
      _descriptorSynonyms[key] ?? const [];

  @override
  List<String> contextSynonyms(String key) => _contextSynonyms[key] ?? const [];

  @override
  String clinicalLabel(IlaeClass c) {
    final subtype = c.subtype;
    if (subtype != null) return _subtypeLabels[subtype] ?? subtype;
    final parts = <String>[
      switch (c.onset) {
        Onset.focal => 'ফোকাল সূচনা (focal onset)',
        Onset.generalized => 'জেনারেলাইজড সূচনা (generalized onset)',
        Onset.unknown => 'অজানা সূচনা (unknown onset)',
      },
      if (c.motor == MotorClass.motor) 'মোটর (motor)',
      if (c.motor == MotorClass.nonMotor) 'নন-মোটর (non-motor)',
      if (c.awareness == Awareness.aware) 'সচেতনতা বজায় (aware)',
      if (c.awareness == Awareness.impaired)
        'সচেতনতা ব্যাহত (impaired awareness)',
    ];
    return 'খিঁচুনি: ${parts.join(', ')}';
  }

  @override
  String confidenceLabel(ConfidenceLevel level) => switch (level) {
        ConfidenceLevel.none => 'নেই',
        ConfidenceLevel.low => 'কম',
        ConfidenceLevel.medium => 'মাঝারি',
        ConfidenceLevel.high => 'বেশি',
      };

  @override
  String conflict(String code) => switch (code) {
        ConflictCode.awarenessBoth =>
          'সচেতনতা: উত্তরে "বজায়" এবং "ব্যাহত" দুটোই আছে।',
        ConflictCode.onsetBoth => 'সূচনা: ফোকাল এবং জেনারেলাইজড দুই ধরনের '
            'লক্ষণই আছে (এটি ছড়িয়ে পড়া একটি ফোকাল খিঁচুনি হতে পারে)।',
        _ => code,
      };

  // ------------------------------------------------- regole del matcher
  //
  // In bengalese la negazione segue di solito il verbo ("হয়নি", "ছিল না"),
  // mentre il matcher guarda solo indietro: qui stanno solo le negazioni che
  // precedono ("কোনো ... নেই", "বিনা"). Le forme negate più comuni sono già
  // dentro i sinonimi ("জ্ঞান ছিল না"). L'utente conferma sempre.

  @override
  List<String> get negations => const ['কোনো', 'বিনা'];

  @override
  List<String> get stopWords => const [
        'আমি', 'আমার', 'আমাকে', 'আমরা', 'সে', 'তিনি', 'তার', 'তাঁর', //
        'তাকে', 'তাঁকে', 'ও', 'এবং', 'আর', 'যে', 'কি', //
        'কী', 'তো', 'যদি', 'কিনা', 'যেমন', 'এই', 'সেই',
      ];

  @override
  List<String> get boundaryWords => const ['কিন্তু', 'তবে', 'বরং'];

  @override
  List<String> get negationStoppers =>
      const ['তারপর', 'পরে', 'এরপর', 'তখন', 'তাই'];

  @override
  List<String> get doubtMarkers => const ['যদি', 'কিনা'];
}
