/// Racconto dalle scelte in arabo (MSA). Frasi neutre rispetto al genere:
/// verbi in prima persona (senza genere) per chi scrive, frasi impersonali o
/// sostantivi verbali per il testimone. Mai la categoria ILAE.
library;

import 'package:intl/intl.dart';

import '../model/seizure_event.dart';
import 'narrative_strings.dart';

class NarrativeStringsAr extends NarrativeStrings {
  const NarrativeStringsAr();

  static const _weekdays = [
    'الاثنين',
    'الثلاثاء',
    'الأربعاء',
    'الخميس',
    'الجمعة',
    'السبت',
    'الأحد',
  ];
  static const _months = [
    'يناير',
    'فبراير',
    'مارس',
    'أبريل',
    'مايو',
    'يونيو',
    'يوليو',
    'أغسطس',
    'سبتمبر',
    'أكتوبر',
    'نوفمبر',
    'ديسمبر',
  ];

  @override
  String opening(EventKind kind, DateTime at) {
    final what = kind == EventKind.aura ? 'أورة' : 'نوبة';
    final day = '${_weekdays[at.weekday - 1]} ${at.day} '
        '${_months[at.month - 1]} ${at.year}';
    final hh = at.hour.toString().padLeft(2, '0');
    final mm = at.minute.toString().padLeft(2, '0');
    return '$what يوم $day، نحو الساعة $hh:$mm.';
  }

  @override
  String get witnessNote => 'رواية شاهد.';

  @override
  String get noDetails => 'تسجيل سريع، دون تفاصيل أخرى.';

  @override
  String joinList(List<String> items) {
    if (items.isEmpty) return '';
    if (items.length == 1) return items.first;
    return '${items.sublist(0, items.length - 1).join('، ')} '
        'و${items.last}';
  }

  @override
  String context(List<String> items) =>
      'في الساعات السابقة: ${joinList(items)}.';

  @override
  String mood(List<String> items) =>
      'الحالة المزاجية قبل ذلك: ${joinList(items)}.';

  @override
  String aura(List<String> items, Reporter reporter) =>
      reporter == Reporter.witness
          ? 'كإنذار مسبق، تم ذكر ما يلي: ${joinList(items)}.'
          : 'كإنذار مسبق، لاحظتُ ما يلي: ${joinList(items)}.';

  @override
  String auraDuration(String key) => switch (key) {
        'aura_duration_under_10s' => 'استمر الإنذار المسبق أقل من 10 ثوانٍ.',
        'aura_duration_10_30s' =>
          'استمر الإنذار المسبق بين 10 و30 ثانية.',
        'aura_duration_30s_2m' =>
          'استمر الإنذار المسبق بين 30 ثانية و2 دقيقة.',
        _ => 'استمر الإنذار المسبق أكثر من 2 دقيقة، أو أن مدته غير معروفة.',
      };

  @override
  String ictal(EventKind kind, List<String> clauses) {
    final when = kind == EventKind.aura ? 'خلال الحدث' : 'خلال النوبة';
    return '$when ${joinList(clauses)}.';
  }

  String _plural(int n,
          {required String one,
          required String two,
          required String few,
          required String other}) =>
      Intl.plural(n,
          zero: other,
          one: one,
          two: two,
          few: few,
          many: other,
          other: other,
          locale: 'ar');

  @override
  String duration(EventKind kind, Duration d) {
    final String amount;
    if (d.inSeconds < 60) {
      final n = d.inSeconds;
      amount = _plural(n,
          one: 'ثانية واحدة',
          two: 'ثانيتين',
          few: '$n ثوانٍ',
          other: '$n ثانية');
    } else {
      final m = (d.inSeconds / 60).round();
      amount = _plural(m,
          one: 'دقيقة واحدة',
          two: 'دقيقتين',
          few: '$m دقائق',
          other: '$m دقيقة');
    }
    return 'استمرت نحو $amount.';
  }

  @override
  String seizureDuration(SeizureDuration d) => switch (d) {
        SeizureDuration.under30s => 'استمرت النوبة أقل من 30 ثانية.',
        SeizureDuration.from30sTo2m => 'استمرت النوبة بين 30 ثانية و2 دقيقة.',
        SeizureDuration.from2To5m => 'استمرت النوبة بين 2 و5 دقائق.',
        SeizureDuration.over5m => 'استمرت النوبة أكثر من 5 دقائق.',
      };

  @override
  String after(List<String> clauses) => 'بعد ذلك ${joinList(clauses)}.';

  @override
  String? medications(String? when, String? count) {
    if (when == 'meds_taken_regularly') {
      return 'كانت الأدوية قد أُخذت كما هو مقرر.';
    }
    if (when == 'meds_missed_unknown' && count == null) {
      return 'من غير المعروف ما إذا كانت هناك جرعات لم تُؤخذ.';
    }
    final whenText = switch (when) {
      'meds_missed_today' => 'في يوم الحدث',
      'meds_missed_yesterday' => 'في اليوم السابق',
      'meds_missed_2_3_days' => 'قبل 2-3 أيام',
      'meds_missed_multiple_days' => 'لعدة أيام متتالية',
      _ => null,
    };
    final countText = switch (count) {
      'missed_doses_one' => 'جرعة واحدة لم تُؤخذ أو أُخذت متأخرة',
      'missed_doses_two' => 'جرعتان لم تُؤخذا أو أُخذتا متأخرتين',
      'missed_doses_more' => 'أكثر من جرعتين لم تُؤخذ أو أُخذت متأخرة',
      _ => null,
    };
    if (whenText == null && countText == null) return null;
    return '${whenText ?? 'في الأيام السابقة'}: '
        '${countText ?? 'جرعات لم تُؤخذ أو أُخذت متأخرة'}.';
  }

  @override
  String? phrase(String key, Reporter reporter) {
    final w = reporter == Reporter.witness;
    return switch (key) {
      // Stato d'animo: sostantivi.
      'mood_calm' => 'هدوء',
      'mood_stressed' => 'ضغط نفسي',
      'mood_anxious' => 'قلق أو توتر',
      'mood_tired' => 'تعب أو قلة نوم',
      'mood_sad' => 'معنويات منخفضة',
      'mood_angry' => 'غضب',
      // Preavviso.
      'strange_smell' => 'رائحة غريبة',
      'deja_vu' => 'إحساس بسبق الرؤية (ديجا فو)',
      'rising_stomach' => 'إحساس كان يصعد من المعدة',
      'sudden_fear' => 'خوف مفاجئ بلا سبب',
      'tingling' => 'تنميل في جزء من الجسم',
      'visual_aura' => 'أضواء أو بقع أو اضطراب في الرؤية',
      'sound_aura' => 'أصوات غريبة أو مشوَّهة',
      'speech_aura' => 'صعوبة في الكلام أو في إيجاد الكلمات',
      // Corpo: frasi impersonali.
      'stiffening' => 'تصلَّب الجسم',
      'jerking_rhythmic' => 'حدثت هزّات منتظمة في الجسم كله',
      'stiffen_then_jerk' =>
        'تصلَّب الجسم أولاً، ثم جاءت هزّات في الجسم كله',
      'single_jerk' => 'حدثت انتفاضة مفاجئة واحدة',
      'limp_fall' => 'ارتخى الجسم وحدث سقوط مفاجئ',
      'automatisms' =>
        'حدثت حركات تلقائية، مثل طقطقة الشفتين أو يدين تعبثان بالأشياء',
      // Coscienza.
      'staring_blank' => w
          ? 'كان هناك تحديق في الفراغ وغياب عن المحيط'
          : 'كنتُ أحدّق في الفراغ، بلا انتباه لما حولي',
      'aware_no_control' => w
          ? 'كان الوعي حاضراً لكن دون تحكم في الجسم'
          : 'كنتُ بوعيي لكنني لم أكن أتحكم في جسمي',
      'unresponsive_to_name' => w
          ? 'لم تكن هناك استجابة عند المناداة بالاسم'
          : 'لم أكن أستجيب عند مناداتي باسمي، بحسب من كانوا حاضرين',
      'fainted' => w ? 'حدث فقدان للوعي' : 'فقدتُ الوعي',
      // Dopo.
      'confusion_none' => 'لم يكن هناك تشوّش',
      'confusion_mild' => 'كان هناك بعض التشوّش، لكن دون فقدان التوجّه',
      'confusion_clear' => 'كان هناك تشوّش، مع صعوبة في التوجّه',
      'confusion_memory_gap' => 'بقيت فجوة في الذاكرة',
      'post_confusion' => 'كان هناك تشوّش',
      'quick_recovery' => 'كان التعافي فورياً',
      'deep_sleep' => 'تبع ذلك نوم عميق',
      'tongue_bite' => 'حدث عضّ للسان',
      'incontinence' => 'حدث تسرّب للبول',
      _ => null,
    };
  }

  @override
  String? contextPhrase(String key) => switch (key) {
        'sleep_short' => 'قلة النوم',
        'sleep_irregular' => 'مواعيد نوم مختلفة عن المعتاد',
        'stress' => 'يوم مليء بالضغط',
        'strong_emotion' => 'انفعال قوي',
        'fever_illness' => 'حمّى أو مرض',
        'menstrual' => 'الدورة الشهرية',
        'intense_exercise' => 'مجهود بدني شديد',
        'missed_meal' => 'وجبة لم تُتناول أو صيام',
        'alcohol' => 'مشروبات كحولية',
        'heat_dehydration' => 'حرّ أو قلة شرب الماء',
        'flashing_lights' => 'أضواء وامضة أو شاشات',
        'travel_jetlag' => 'سفر أو فرق في التوقيت',
        'dose_missed_recent' =>
          'جرعة لم تُؤخذ أو أُخذت متأخرة في اليوم السابق',
        'therapy_change' => 'تغيير في العلاج أو في الجرعة',
        _ => null,
      };
}
