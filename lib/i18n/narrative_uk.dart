/// Розповідь із вибраних відповідей українською (docs/RIFACIMENTO.md §9).
///
/// Рід: минулий час в українській має рід, тому речення безособові
/// («тіло напружилося», «сталася втрата свідомості», «мені запам'яталося»)
/// або узгоджені з іменником («напад тривав», «була сплутаність»): текст не
/// передбачає статі людини. Категорії ILAE тут ніколи не з'являються; про
/// ліки — нейтральний тон.
library;

import '../model/seizure_event.dart';
import 'narrative_strings.dart';

class NarrativeStringsUk extends NarrativeStrings {
  const NarrativeStringsUk();

  /// Знахідний відмінок після «у»: «у вівторок», «у середу».
  static const _weekdays = [
    'понеділок',
    'вівторок',
    'середу',
    'четвер',
    'п\'ятницю',
    'суботу',
    'неділю',
  ];

  /// Родовий відмінок: «22 грудня».
  static const _months = [
    'січня',
    'лютого',
    'березня',
    'квітня',
    'травня',
    'червня',
    'липня',
    'серпня',
    'вересня',
    'жовтня',
    'листопада',
    'грудня',
  ];

  @override
  String opening(EventKind kind, DateTime at) {
    final what = kind == EventKind.aura ? 'Аура' : 'Напад';
    final weekday = _weekdays[at.weekday - 1];
    // Милозвучність: «Аура в суботу», але «у вівторок».
    final prep = kind == EventKind.aura && !weekday.startsWith('в') ? 'в' : 'у';
    final day = '$prep $weekday, ${at.day} ${_months[at.month - 1]} '
        '${at.year} року';
    final hh = at.hour.toString().padLeft(2, '0');
    final mm = at.minute.toString().padLeft(2, '0');
    return '$what $day, близько $hh:$mm.';
  }

  @override
  String get witnessNote => 'Розповідь свідка.';

  @override
  String get noDetails => 'Швидкий запис, без інших подробиць.';

  @override
  String joinList(List<String> items) {
    if (items.isEmpty) return '';
    if (items.length == 1) return items.first;
    return '${items.sublist(0, items.length - 1).join(', ')} '
        'і ${items.last}';
  }

  @override
  String context(List<String> items) =>
      'У попередні години: ${joinList(items)}.';

  @override
  String mood(List<String> items) => 'Настрій перед тим: ${joinList(items)}.';

  @override
  String aura(List<String> items, Reporter reporter) =>
      reporter == Reporter.witness
          ? 'Як передвісник, за словами людини: ${joinList(items)}.'
          : 'Як передвісник мені запам\'яталося: ${joinList(items)}.';

  @override
  String auraDuration(String key) => switch (key) {
        'aura_duration_under_10s' => 'Передвісник тривав менше 10 секунд.',
        'aura_duration_10_30s' => 'Передвісник тривав від 10 до 30 секунд.',
        'aura_duration_30s_2m' =>
          'Передвісник тривав від 30 секунд до 2 хвилин.',
        _ => 'Передвісник тривав понад 2 хвилини, або тривалість невідома.',
      };

  @override
  String ictal(EventKind kind, List<String> clauses) {
    final when = kind == EventKind.aura ? 'Під час події' : 'Під час нападу';
    return '$when ${joinList(clauses)}.';
  }

  /// Множина: 1, 21, 31… секунда; 2-4, 22-24… секунди; інакше секунд.
  static String _count(int n, String one, String few, String many) {
    final m10 = n % 10, m100 = n % 100;
    final word = (m10 == 1 && m100 != 11)
        ? one
        : (m10 >= 2 && m10 <= 4 && (m100 < 12 || m100 > 14))
            ? few
            : many;
    return '$n $word';
  }

  @override
  String duration(EventKind kind, Duration d) {
    final String amount;
    if (d.inSeconds < 60) {
      amount = _count(d.inSeconds, 'секунду', 'секунди', 'секунд');
    } else {
      final m = (d.inSeconds / 60).round();
      amount = _count(m, 'хвилину', 'хвилини', 'хвилин');
    }
    final what = kind == EventKind.aura ? 'Подія тривала' : 'Напад тривав';
    return '$what приблизно $amount.';
  }

  @override
  String seizureDuration(SeizureDuration d) => switch (d) {
        SeizureDuration.under30s => 'Напад тривав менше 30 секунд.',
        SeizureDuration.from30sTo2m =>
          'Напад тривав від 30 секунд до 2 хвилин.',
        SeizureDuration.from2To5m => 'Напад тривав від 2 до 5 хвилин.',
        SeizureDuration.over5m => 'Напад тривав понад 5 хвилин.',
      };

  @override
  String after(List<String> clauses) => 'Після цього ${joinList(clauses)}.';

  @override
  String? medications(String? when, String? count) {
    if (when == 'meds_taken_regularly') {
      return 'Ліки було прийнято як заплановано.';
    }
    if (when == 'meds_missed_unknown' && count == null) {
      return 'Невідомо, чи були неприйняті дози.';
    }
    final whenText = switch (when) {
      'meds_missed_today' => 'У день події',
      'meds_missed_yesterday' => 'Напередодні',
      'meds_missed_2_3_days' => 'За 2-3 дні до того',
      'meds_missed_multiple_days' => 'Кілька днів поспіль',
      _ => null,
    };
    final countText = switch (count) {
      'missed_doses_one' => 'одну дозу не прийнято або прийнято із запізненням',
      'missed_doses_two' => 'дві дози не прийнято або прийнято із запізненням',
      'missed_doses_more' =>
        'більше двох доз не прийнято або прийнято із запізненням',
      _ => null,
    };
    if (whenText == null && countText == null) return null;
    return '${whenText ?? 'У попередні дні'}: '
        '${countText ?? 'дози не прийнято або прийнято із запізненням'}.';
  }

  @override
  String? phrase(String key, Reporter reporter) {
    final w = reporter == Reporter.witness;
    return switch (key) {
      // Настрій: іменники в називному відмінку.
      'mood_calm' => 'спокій',
      'mood_stressed' => 'стрес або тиск',
      'mood_anxious' => 'тривога або неспокій',
      'mood_tired' => 'втома або мало сну',
      'mood_sad' => 'пригнічений настрій',
      'mood_angry' => 'злість',
      // Передвісник: називний відмінок (після двокрапки).
      'strange_smell' => 'дивний запах',
      'deja_vu' => 'відчуття дежавю',
      'rising_stomach' => 'відчуття, що щось піднімається від шлунка',
      'sudden_fear' => 'раптовий страх без причини',
      'tingling' => 'поколювання в одній частині тіла',
      'visual_aura' => 'вогники, плями або змінений зір',
      'sound_aura' => 'дивні або спотворені звуки',
      'speech_aura' => 'труднощі з мовленням або з добором слів',
      // Тіло: безособові речення.
      'stiffening' => 'тіло стало твердим і напруженим',
      'jerking_rhythmic' => 'були ритмічні посмикування в усьому тілі',
      'stiffen_then_jerk' =>
        'тіло спочатку напружилося, а потім почалися посмикування в усьому '
            'тілі',
      'single_jerk' => 'був один різкий посмик',
      'limp_fall' => 'тіло обм\'якло, з раптовим падінням',
      'automatisms' =>
        'були автоматичні рухи, як-от плямкання губами або руки, що щось '
            'перебирають',
      // Свідомість: без роду; особа — через «моє» / «власне».
      'staring_blank' => 'погляд застиг у порожнечі, ніби «не тут»',
      'aware_no_control' => 'свідомість зберігалася, але тіло не слухалося',
      'unresponsive_to_name' => w
          ? 'не було реакції на власне ім\'я'
          : 'не було реакції на моє ім\'я, за словами присутніх',
      'fainted' => 'сталася втрата свідомості',
      // Після.
      'confusion_none' => 'сплутаності не було',
      'confusion_mild' => 'була легка сплутаність, але без втрати орієнтації',
      'confusion_clear' => 'була сплутаність, важко було зорієнтуватися',
      'confusion_memory_gap' => 'залишився провал у пам\'яті',
      'post_confusion' => 'була сплутаність',
      'quick_recovery' => 'відновлення було миттєвим',
      'deep_sleep' => 'настав глибокий сон',
      'tongue_bite' => 'був прикушений язик',
      'incontinence' => 'було мимовільне сечовипускання',
      _ => null,
    };
  }

  @override
  String? contextPhrase(String key) => switch (key) {
        'sleep_short' => 'мало сну',
        'sleep_irregular' => 'інший, ніж зазвичай, режим сну',
        'stress' => 'напружений день',
        'strong_emotion' => 'сильна емоція',
        'fever_illness' => 'температура або хвороба',
        'menstrual' => 'менструація',
        'intense_exercise' => 'інтенсивне фізичне навантаження',
        'missed_meal' => 'пропущений прийом їжі або голодування',
        'alcohol' => 'алкоголь',
        'heat_dehydration' => 'спека або мало води',
        'flashing_lights' => 'мерехтливе світло або екрани',
        'travel_jetlag' => 'подорож або зміна часового поясу',
        'dose_missed_recent' =>
          'доза, не прийнята або прийнята із запізненням напередодні',
        'therapy_change' => 'зміна лікування або дозування',
        _ => null,
      };
}
