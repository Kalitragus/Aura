/// English (international, US spelling as in the official ILAE 2017
/// terminology). Clinical labels come from the fixed glossary
/// (docs/RIFACIMENTO.md §7, lib/l10n/glossary/glossary_en.json): never a
/// free translation, always a *suggestion to be confirmed by a physician*.
///
/// The synonyms are hand-written everyday English (how a confused person or
/// a family member actually talks), not translations of the Italian lists.
/// The matcher for `en` lower-cases, removes Latin accents and turns
/// apostrophes into spaces ("didn't" → "didn t"), without stemming: every
/// inflected form a person may type is listed explicitly.
library;

import '../engine/seizure_classifier.dart' show ConfidenceLevel;
import '../model/ilae.dart';
import '../model/seizure_event.dart';
import 'domain_strings.dart';

/// First-person labels (the patient writing about themselves).
const Map<String, String> _descriptorLabels = {
  // Mood
  'mood_calm': 'I was calm',
  'mood_stressed': 'I was stressed / under pressure',
  'mood_anxious': 'I was anxious / agitated',
  'mood_tired': 'I was very tired / had slept little',
  'mood_sad': 'I was feeling low',
  'mood_angry': 'I was angry',
  // Medication
  'meds_taken_regularly': 'No, taken as planned',
  'meds_missed_unknown': 'I don\'t know / I don\'t remember',
  'meds_missed_today': 'Yes, today / the last scheduled dose',
  'meds_missed_yesterday': 'Yes, yesterday',
  'meds_missed_2_3_days': 'Yes, 2-3 days ago',
  'meds_missed_multiple_days': 'Yes, several days in a row',
  // Doses not taken
  'missed_doses_one': 'One dose',
  'missed_doses_two': 'Two doses',
  'missed_doses_more': 'More than two doses',
  'missed_doses_unknown': 'I don\'t know',
  // Senses / warning
  'strange_smell': 'I noticed a strange smell',
  'deja_vu': 'A feeling of déjà vu',
  'rising_stomach': 'A feeling rising from the stomach',
  'sudden_fear': 'Sudden fear for no reason',
  'tingling': 'Tingling in one part of the body',
  'visual_aura': 'Lights, spots or altered vision',
  'sound_aura': 'Strange or distorted sounds',
  'speech_aura': 'Difficulty speaking or finding words',
  // Confusion
  'confusion_none': 'No, I was clear-headed',
  'confusion_mild': 'A little confused but oriented',
  'confusion_clear': 'Confused / I struggled to get my bearings',
  'confusion_memory_gap': 'I have a memory gap',
  // Aura duration
  'aura_duration_under_10s': 'Less than 10 seconds',
  'aura_duration_10_30s': '10-30 seconds',
  'aura_duration_30s_2m': '30 seconds - 2 minutes',
  'aura_duration_over_2m_unknown': 'Over 2 minutes / I don\'t know',
  // Body
  'stiffening': 'The body went stiff',
  'jerking_rhythmic': 'Rhythmic jerking all over the body',
  'stiffen_then_jerk': 'First stiff, then jerking all over the body',
  'single_jerk': 'A sudden jerk (arm, leg or whole body)',
  'limp_fall': 'The body went limp / sudden fall',
  'automatisms': 'Automatic movements (lip smacking, fumbling hands)',
  // Awareness
  'fainted': 'I lost consciousness / I passed out',
  'staring_blank': 'I was staring blankly, absent',
  'aware_no_control': 'I was aware but could not control my body',
  'unresponsive_to_name': 'Did not respond when called (observed by a witness)',
  // After
  'post_confusion': 'Confusion after the seizure',
  'deep_sleep': 'Deep sleep straight afterwards',
  'tongue_bite': 'Bitten tongue',
  'incontinence': 'Loss of urine',
  'quick_recovery': 'Immediate recovery, as if nothing had happened',
};

/// Third-person labels for the witness. English adjectives have no gender;
/// where a pronoun is needed, singular "they" keeps the text gender-neutral.
/// Missing keys use the first-person label, already neutral.
const Map<String, String> _witnessDescriptorLabels = {
  'mood_calm': 'Calm',
  'mood_stressed': 'Stressed / under pressure',
  'mood_anxious': 'Anxious / agitated',
  'mood_tired': 'Very tired / had slept little',
  'mood_sad': 'Feeling low',
  'mood_angry': 'Angry',
  'meds_missed_unknown': 'I don\'t know',
  'strange_smell': 'A strange smell',
  'sudden_fear': 'Sudden fear',
  'confusion_none': 'No, they were clear-headed',
  'confusion_mild': 'A little confused but oriented',
  'confusion_clear': 'Confused / struggled to get their bearings',
  'confusion_memory_gap': 'Does not remember what happened',
  'fainted': 'Lost consciousness / passed out',
  'staring_blank': 'Staring blankly, absent',
  'aware_no_control':
      'Seemed aware but could not control their body (ask them later)',
  'unresponsive_to_name': 'Did not respond when called',
};

const Map<String, String> _contextLabels = {
  'sleep_short': 'I slept very little',
  'sleep_irregular': 'Sleep times different from usual',
  'stress': 'Stressful day',
  'strong_emotion': 'Strong emotion (good or bad)',
  'fever_illness': 'Fever or illness',
  'menstrual': 'Menstrual period',
  'intense_exercise': 'Intense physical exertion',
  'missed_meal': 'Skipped meal or fasting',
  'alcohol': 'I drank alcohol',
  'heat_dehydration': 'Heat or not enough water',
  'flashing_lights': 'Flashing lights or screens',
  'travel_jetlag': 'Travel or time zone change',
  'dose_missed_recent': 'Dose not taken or taken late (yesterday)',
  'therapy_change': 'Change of treatment or dosage',
};

const Map<String, String> _witnessContextLabels = {
  'sleep_short': 'Slept very little',
  'alcohol': 'Drank alcohol',
};

const Map<String, String> _familyLabels = {
  "Stato d'animo": 'Mood',
  'Farmaci': 'Medication',
  'Dosi saltate': 'Doses not taken',
  'Sensi / preavviso': 'Senses / warning signs',
  'Confusione': 'Confusion',
  'Durata aura': 'Aura duration',
  'Corpo': 'Body',
  'Coscienza': 'Awareness',
  'Dopo': 'Afterwards',
  'Sonno': 'Sleep',
  'Emozioni': 'Emotions',
  'Salute': 'Health',
  'Alimentazione': 'Food and drink',
  'Ambiente': 'Environment',
  'Terapia': 'Treatment',
};

/// ILAE 2017 subtypes (fixed glossary).
const Map<String, String> _subtypeLabels = {
  'tonic_clonic': 'Tonic-clonic seizure',
  'focal_to_bilateral_tonic_clonic': 'Focal to bilateral tonic-clonic seizure',
  'absence': 'Absence seizure',
  'myoclonic': 'Myoclonic seizure',
  'atonic': 'Atonic seizure',
  'tonic': 'Tonic seizure',
  'clonic': 'Clonic seizure',
  'focal_aware': 'Focal aware seizure',
  'focal_impaired_awareness': 'Focal impaired awareness seizure',
};

const Map<String, String> _conflicts = {
  'awareness_both': 'Awareness: answers both "aware" and "impaired".',
  'onset_both': 'Onset: both focal and generalized signs '
      '(it could be a focal seizure that spreads).',
};

const Map<String, List<String>> _descriptorSynonyms = {
  'mood_calm': [
    'calm', 'relaxed', 'chilled', 'chilled out', 'peaceful', //
    'felt fine', 'feeling fine', 'felt good', 'in a good mood', 'at ease',
  ],
  'mood_stressed': [
    'stressed',
    'stressed out',
    'stress',
    'under pressure',
    'pressure',
    'rough day',
    'hard day',
    'heavy day',
    'busy day',
    'deadline',
    'deadlines',
    'overworked',
    'too much work',
    'swamped',
  ],
  'mood_anxious': [
    'anxious',
    'anxiety',
    'nervous',
    'worried',
    'on edge',
    'panicky',
    'restless',
    'agitated',
    'wound up',
    'tense',
    'uneasy',
    'jittery',
  ],
  'mood_tired': [
    'tired',
    'very tired',
    'exhausted',
    'worn out',
    'knackered',
    'drained',
    'shattered',
    'wiped out',
    'sleepy',
    'fatigued',
    'run down',
    'hadn t slept',
    'had slept little',
    'barely slept',
  ],
  'mood_sad': [
    'sad',
    'feeling down',
    'feeling low',
    'depressed',
    'upset',
    'fed up',
    'miserable',
    'in a bad mood',
  ],
  'mood_angry': [
    'angry',
    'mad',
    'furious',
    'annoyed',
    'irritated',
    'irritable',
    'pissed off',
    'lost my temper',
    'had an argument',
    'had a fight',
  ],
  'meds_taken_regularly': [
    'took them as usual',
    'took my meds',
    'took my medication',
    'took my tablets',
    'took my pills',
    'taken as planned',
    'taken regularly',
    'took them regularly',
    'took them all',
    'didn t miss any',
    'never missed',
    'all doses taken',
    'on time',
  ],
  'meds_missed_unknown': [
    'don t remember if i took',
    'not sure if i took',
    'can t remember if',
    'don t know if i took',
    'maybe forgot',
    'might have forgotten',
    'not sure i took',
  ],
  'meds_missed_today': [
    'forgot today',
    'missed today',
    'didn t take today',
    'today s dose',
    'this morning s dose',
    'tonight s dose',
    'forgot this morning',
    'forgot tonight',
    'missed this morning',
    'missed tonight',
    'forgot my pill today',
  ],
  'meds_missed_yesterday': [
    'forgot yesterday',
    'missed yesterday',
    'didn t take yesterday',
    'yesterday s dose',
    'last night s dose',
    'forgot last night',
    'missed last night',
  ],
  'meds_missed_2_3_days': [
    'two days ago',
    'three days ago',
    '2 days ago',
    '3 days ago',
    'couple of days ago',
    'day before yesterday',
    'a few days ago',
  ],
  'meds_missed_multiple_days': [
    'several days in a row',
    'days in a row',
    'for days',
    'all week',
    'for a week',
    'stopped taking',
    'stopped my meds',
    'stopped my medication',
    'ran out',
    'run out of',
    'came off',
  ],
  'missed_doses_one': [
    'one dose',
    '1 dose',
    'one pill',
    'one tablet',
    'a single dose',
  ],
  'missed_doses_two': [
    'two doses',
    '2 doses',
    'two pills',
    'two tablets',
    'a couple of doses',
  ],
  'missed_doses_more': [
    'more than two',
    'three doses',
    '3 doses',
    'several doses',
    'lots of doses',
    'many doses',
    'a few doses',
  ],
  'missed_doses_unknown': [
    'don t know how many',
    'not sure how many',
    'can t remember how many',
    'no idea how many',
  ],
  'strange_smell': [
    'strange smell',
    'weird smell',
    'funny smell',
    'bad smell',
    'smelled something',
    'smelt something',
    'smell of burning',
    'burning smell',
    'smelled burning',
    'smelt burning',
    'odd smell',
    'strange taste',
    'metallic taste',
    'funny taste',
  ],
  'deja_vu': [
    'deja vu',
    'been here before',
    'already lived',
    'happened before',
    'familiar feeling',
    'everything felt familiar',
    'dreamy',
    'dream like',
    'like a dream',
  ],
  'rising_stomach': [
    'rising feeling',
    'feeling in my stomach',
    'stomach feeling',
    'butterflies',
    'came up from my stomach',
    'rising from my stomach',
    'rising from the stomach',
    'churning stomach',
    'funny tummy',
    'tummy feeling',
    'sick feeling',
    'felt sick',
    'nauseous',
  ],
  'sudden_fear': [
    'sudden fear',
    'scared',
    'frightened',
    'terrified',
    'fear',
    'panic',
    'sense of doom',
    'dread',
    'felt afraid',
    'afraid for no reason',
  ],
  'tingling': [
    'tingling',
    'tingly',
    'pins and needles',
    'numb',
    'numbness',
    'buzzing',
    'prickling',
    'electric feeling',
    'went dead',
  ],
  'visual_aura': [
    'lights',
    'flashing lights',
    'flashes',
    'spots',
    'zigzags',
    'blurry',
    'blurred vision',
    'blurred',
    'saw things',
    'vision went',
    'tunnel vision',
    'couldn t see',
    'colors',
    'colours',
    'seeing stars',
  ],
  'sound_aura': [
    'strange sounds',
    'weird sounds',
    'ringing',
    'buzzing in my ears',
    'ringing in my ears',
    'heard things',
    'sounds far away',
    'sounds distorted',
    'muffled',
    'echo',
    'voices',
  ],
  'speech_aura': [
    'couldn t speak',
    'couldn t talk',
    'couldn t get the words out',
    'couldn t find the words',
    'lost my words',
    'words came out wrong',
    'talking nonsense',
    'slurred',
    'slurring',
    'speech went',
    'mixed up words',
    'stuck for words',
  ],
  'confusion_none': [
    'clear headed',
    'lucid',
    'knew where i was',
    'understood everything',
    'all clear',
    'no confusion',
    'fully aware',
  ],
  'confusion_mild': [
    'a bit confused',
    'a little confused',
    'slightly confused',
    'a bit dazed',
    'a bit foggy',
    'bit out of it',
    'a bit spaced out',
    'confused but oriented',
    'a bit muddled',
    'a bit woozy',
  ],
  'confusion_clear': [
    'confused',
    'confusion',
    'very confused',
    'disoriented',
    'disorientated',
    'dazed',
    'out of it',
    'didn t know where i was',
    'didn t know where they were',
    'didn t know where he was',
    'didn t know where she was',
    'muddled',
    'groggy',
    'foggy',
  ],
  'confusion_memory_gap': [
    'memory gap',
    'can t remember',
    'don t remember',
    'remember nothing',
    'don t remember anything',
    'can t remember anything',
    'blank',
    'mind went blank',
    'lost time',
    'doesn t remember',
    'didn t remember',
    'no memory',
    'amnesia',
    'don t know what happened',
  ],
  'aura_duration_under_10s': [
    'a few seconds',
    'few seconds',
    'a split second',
    'a moment',
    'an instant',
    'very short',
    'really quick',
    '5 seconds',
    'five seconds',
  ],
  'aura_duration_10_30s': [
    'about twenty seconds',
    '10 seconds',
    'ten seconds',
    '15 seconds',
    'fifteen seconds',
    '20 seconds',
    'twenty seconds',
    '30 seconds',
    'thirty seconds',
    'half a minute',
  ],
  'aura_duration_30s_2m': [
    'a minute',
    '1 minute',
    'one minute',
    'almost a minute',
    'nearly a minute',
    'a couple of minutes',
    'two minutes',
    '2 minutes',
    'a minute and a half',
  ],
  'aura_duration_over_2m_unknown': [
    'several minutes',
    'many minutes',
    'a few minutes',
    'five minutes',
    '5 minutes',
    'ages',
    'a long time',
    'very long',
    'went on for ages',
    'don t know how long',
    'not sure how long',
    'no idea how long',
  ],
  'stiffening': [
    'stiff',
    'went stiff',
    'stiffened',
    'stiffening',
    'rigid',
    'went rigid',
    'tensed up',
    'muscles tense',
    'arms tense',
    'stiff as a board',
  ],
  'jerking_rhythmic': [
    'jerking',
    'jerks',
    'jerked',
    'shaking',
    'shook',
    'shakes',
    'shake',
    'shaking all over',
    'trembling',
    'trembled',
    'twitching all over',
    'thrashing',
    'arms and legs jerking',
    'body jerking',
  ],
  'stiffen_then_jerk': [
    'convulsion',
    'convulsions',
    'convulsing',
    'convulsed',
    'stiff then shaking',
    'stiff then jerking',
    'went stiff then shook',
    'went stiff then jerked',
    'stiffened then shook',
    'stiffened then jerked',
    'rigid then shaking',
    'tonic clonic',
    'grand mal',
    'full blown seizure',
    'big seizure',
  ],
  'single_jerk': [
    'a jerk',
    'one jerk',
    'a sudden jerk',
    'single jerk',
    'a twitch',
    'a jolt',
    'jolted',
    'flung my arm',
    'dropped what i was holding',
    'threw what i was holding',
  ],
  'limp_fall': [
    'went limp',
    'limp',
    'floppy',
    'went floppy',
    'collapsed',
    'dropped',
    'dropped to the floor',
    'fell',
    'fell down',
    'legs gave way',
    'legs went',
    'head dropped',
    'slumped',
    'crumpled',
  ],
  'automatisms': [
    'lip smacking',
    'smacking lips',
    'smacking',
    'chewing',
    'swallowing',
    'fumbling',
    'fiddling',
    'picking at clothes',
    'rubbing hands',
    'plucking',
    'repeated movements',
    'wandering around',
    'mumbling',
  ],
  'fainted': [
    'passed out',
    'fainted',
    'blacked out',
    'blackout',
    'lost consciousness',
    'unconscious',
    'knocked out',
    'out cold',
    'came round',
    'woke up on the floor',
  ],
  'staring_blank': [
    'staring',
    'stared',
    'staring blankly',
    'blank stare',
    'stared into space',
    'spaced out',
    'zoned out',
    'switched off',
    'absent',
    'glazed',
    'glazed eyes',
    'miles away',
    'away with the fairies',
  ],
  'aware_no_control': [
    'aware but couldn t move',
    'knew what was happening',
    'couldn t control my body',
    'couldn t control',
    'body wouldn t listen',
    'could hear but couldn t answer',
    'awake but couldn t',
    'conscious but couldn t',
  ],
  'unresponsive_to_name': [
    'didn t respond',
    'didn t answer',
    'not responding',
    'unresponsive',
    'no response',
    'didn t react',
    'couldn t hear me',
    'didn t hear me',
    'called their name',
    'called my name',
    'called his name',
    'called her name',
    'ignored me',
  ],
  'post_confusion': [
    'confused afterwards',
    'confused after',
    'confused when i came round',
    'didn t know where i was after',
    'disoriented afterwards',
  ],
  'deep_sleep': [
    'fell asleep',
    'deep sleep',
    'slept afterwards',
    'slept after',
    'slept for hours',
    'went to sleep',
    'out for hours',
    'couldn t stay awake',
    'drowsy',
  ],
  'tongue_bite': [
    'bit my tongue',
    'bit their tongue',
    'bit his tongue',
    'bit her tongue',
    'bitten tongue',
    'tongue bleeding',
    'blood in mouth',
    'blood in my mouth',
    'sore tongue',
    'cheek bitten',
    'bit my cheek',
  ],
  'incontinence': [
    'wet myself',
    'wet themselves',
    'wet himself',
    'wet herself',
    'peed',
    'urinated',
    'lost bladder control',
    'incontinence',
    'soiled',
    'trousers wet',
    'pants wet',
  ],
  'quick_recovery': [
    'back to normal',
    'straight back to normal',
    'recovered quickly',
    'quick recovery',
    'as if nothing happened',
    'carried on',
    'fine straight after',
    'came back quickly',
  ],
};

const Map<String, List<String>> _contextSynonyms = {
  'sleep_short': [
    'slept badly',
    'slept little',
    'didn t sleep',
    'hardly slept',
    'barely slept',
    'no sleep',
    'not enough sleep',
    'few hours sleep',
    'up all night',
    'sleepless night',
    'insomnia',
    'couldn t sleep',
  ],
  'sleep_irregular': [
    'late night',
    'went to bed late',
    'stayed up late',
    'up early',
    'got up early',
    'night shift',
    'shift work',
    'odd hours',
    'messed up sleep',
    'lie in',
  ],
  'stress': [
    'stress',
    'stressed',
    'stressful',
    'stressed out',
    'under pressure',
    'rough day',
    'hard day',
    'exams',
    'exam',
    'deadline',
    'work pressure',
  ],
  'strong_emotion': [
    'emotional',
    'upset',
    'excited',
    'shock',
    'bad news',
    'good news',
    'argument',
    'crying',
    'cried',
    'big news',
    'grief',
  ],
  'fever_illness': [
    'fever',
    'temperature',
    'high temperature',
    'ill',
    'unwell',
    'sick',
    'flu',
    'infection',
    'virus',
    'covid',
    'tummy bug',
  ],
  'menstrual': [
    'period',
    'my period',
    'on my period',
    'time of the month',
    'menstrual',
    'menstruation',
  ],
  'intense_exercise': [
    'exercise',
    'workout',
    'worked out',
    'gym',
    'running',
    'training',
    'football',
    'sport',
    'heavy lifting',
    'overexerted',
  ],
  'missed_meal': [
    'skipped a meal',
    'skipped breakfast',
    'skipped lunch',
    'skipped dinner',
    'didn t eat',
    'hadn t eaten',
    'not eaten',
    'fasting',
    'fasted',
    'hungry',
    'empty stomach',
    'ramadan',
  ],
  'alcohol': [
    'alcohol',
    'drinking',
    'drank',
    'drinks',
    'beer',
    'beers',
    'wine',
    'spirits',
    'vodka',
    'hungover',
    'hangover',
    'drunk',
    'night out',
  ],
  'heat_dehydration': [
    'heat',
    'very hot',
    'too hot',
    'heatwave',
    'dehydrated',
    'thirsty',
    'not enough water',
    'didn t drink enough',
    'too much sun',
  ],
  'flashing_lights': [
    'flashing lights',
    'flashing',
    'strobe',
    'strobe lights',
    'screen',
    'screens',
    'video games',
    'gaming',
    'tv',
    'flickering',
    'disco',
  ],
  'travel_jetlag': [
    'travel',
    'travelling',
    'traveling',
    'trip',
    'flight',
    'flew',
    'jet lag',
    'jetlag',
    'time difference',
    'time zone',
    'holiday',
  ],
  'dose_missed_recent': [
    'missed a dose',
    'missed dose',
    'forgot my meds',
    'forgot my tablets',
    'forgot my pills',
    'took it late',
    'late dose',
    'dose late',
    'forgot my medication',
  ],
  'therapy_change': [
    'new medication',
    'new meds',
    'changed my meds',
    'changed medication',
    'dose changed',
    'new dose',
    'higher dose',
    'lower dose',
    'dose increased',
    'dose reduced',
    'switched meds',
  ],
};

class DomainStringsEn extends DomainStrings {
  const DomainStringsEn();

  @override
  String get languageCode => 'en';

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

  /// ILAE 2017 operational terms: "Focal aware motor seizure", "Focal
  /// impaired awareness seizure", "Generalized onset motor seizure",
  /// "Unknown onset seizure".
  @override
  String clinicalLabel(IlaeClass c) {
    if (c.subtype != null) return _subtypeLabels[c.subtype] ?? c.subtype!;
    final motor = switch (c.motor) {
      MotorClass.motor => ' motor',
      MotorClass.nonMotor => ' non-motor',
      MotorClass.unknown => '',
    };
    if (c.onset == Onset.focal) {
      final awareness = switch (c.awareness) {
        Awareness.aware => ' aware',
        Awareness.impaired => ' impaired awareness',
        Awareness.unknown => '',
      };
      if (awareness.isEmpty && motor.isEmpty) return 'Focal onset seizure';
      return 'Focal$awareness$motor seizure';
    }
    final onset =
        c.onset == Onset.generalized ? 'Generalized onset' : 'Unknown onset';
    final awareness = switch (c.awareness) {
      Awareness.aware => ', aware',
      Awareness.impaired => ', impaired awareness',
      Awareness.unknown => '',
    };
    return '$onset$motor seizure$awareness';
  }

  @override
  String seizureDurationLabel(SeizureDuration d) => switch (d) {
        SeizureDuration.under30s => 'Less than 30 seconds',
        SeizureDuration.from30sTo2m => '30 seconds - 2 minutes',
        SeizureDuration.from2To5m => '2-5 minutes',
        SeizureDuration.over5m => 'Over 5 minutes',
      };

  @override
  String confidenceLabel(ConfidenceLevel level) => switch (level) {
        ConfidenceLevel.none => 'none',
        ConfidenceLevel.low => 'low',
        ConfidenceLevel.medium => 'medium',
        ConfidenceLevel.high => 'high',
      };

  @override
  String conflict(String code) => _conflicts[code] ?? code;

  // Matcher rules. Apostrophes become spaces, so "didn't" is "didn t": the
  // lone "t" covers every n't contraction.

  @override
  List<String> get negations => const [
        'not', 'no', 'never', 'without', 'none', 'nothing', 'nobody', //
        'neither', 'nor', 'cannot', 't',
      ];

  @override
  List<String> get stopWords => const [
        'a', 'an', 'the', //
        'i', 'me', 'my', 'myself', 'you', 'your', 'he', 'him', 'his', //
        'she', 'her', 'they', 'them', 'their', 'it', 'its', 'we', 'our', //
        'of', 'to', 'in', 'on', 'at', 'by', 'for', 'with', 'from', 'into',
        'was', 'were', 'is', 'am', 'are', 'be', 'been', 'being', //
        'had', 'has', 'have', 'do', 'did', 'does', //
        's', 'm', 'd', 'll', 've', 're', //
        'and', 'or', 'that', 'this', 'who', 'which', 'as', 'also', 'just',
      ];

  @override
  List<String> get boundaryWords =>
      const ['but', 'however', 'though', 'although', 'whereas'];

  @override
  List<String> get negationStoppers =>
      const ['then', 'after', 'afterwards', 'later', 'so'];

  @override
  List<String> get doubtMarkers => const ['if', 'whether'];
}
