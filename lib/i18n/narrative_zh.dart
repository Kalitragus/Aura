/// Racconto dalle scelte in cinese semplificato (docs/RIFACIMENTO.md §9).
///
/// Frasi senza soggetto per il testimone (他/她 marcano il genere), mai la
/// categoria ILAE, tono neutro sui farmaci ("未服或延迟服用").
library;

import '../model/seizure_event.dart';
import 'narrative_strings.dart';

class NarrativeStringsZh extends NarrativeStrings {
  const NarrativeStringsZh();

  static const _weekdays = ['星期一', '星期二', '星期三', '星期四', '星期五', '星期六', '星期日'];

  @override
  String opening(EventKind kind, DateTime at) {
    final what = kind == EventKind.aura ? '先兆' : '发作';
    final hh = at.hour.toString().padLeft(2, '0');
    final mm = at.minute.toString().padLeft(2, '0');
    return '$what：${at.year}年${at.month}月${at.day}日'
        '${_weekdays[at.weekday - 1]}，约$hh:$mm。';
  }

  @override
  String get witnessNote => '由目击者讲述。';

  @override
  String get noDetails => '快速记录，没有其他细节。';

  /// "a、b和c" (elenco di sintagmi).
  @override
  String joinList(List<String> items) {
    if (items.isEmpty) return '';
    if (items.length == 1) return items.first;
    return '${items.sublist(0, items.length - 1).join('、')}和${items.last}';
  }

  /// Proposizioni complete: separate da punto e virgola, senza congiunzione.
  String _clauses(List<String> items) => items.join('；');

  @override
  String context(List<String> items) => '之前几小时：${joinList(items)}。';

  @override
  String mood(List<String> items) => '之前的心情：${joinList(items)}。';

  @override
  String aura(List<String> items, Reporter reporter) =>
      reporter == Reporter.witness
          ? '作为先兆，本人提到了${joinList(items)}。'
          : '作为先兆，我注意到了${joinList(items)}。';

  @override
  String auraDuration(String key) => switch (key) {
        'aura_duration_under_10s' => '先兆持续不到10秒。',
        'aura_duration_10_30s' => '先兆持续10到30秒。',
        'aura_duration_30s_2m' => '先兆持续30秒到2分钟。',
        _ => '先兆持续超过2分钟，或持续时间不明。',
      };

  @override
  String ictal(EventKind kind, List<String> clauses) {
    final when = kind == EventKind.aura ? '事件期间' : '发作期间';
    return '$when：${_clauses(clauses)}。';
  }

  @override
  String duration(EventKind kind, Duration d) {
    final String amount;
    if (d.inSeconds < 60) {
      amount = '${d.inSeconds}秒';
    } else {
      final m = (d.inSeconds / 60).round();
      amount = '$m分钟';
    }
    return '持续了约$amount。';
  }

  @override
  String after(List<String> clauses) => '之后：${_clauses(clauses)}。';

  @override
  String? medications(String? when, String? count) {
    if (when == 'meds_taken_regularly') {
      return '药物已按计划服用。';
    }
    if (when == 'meds_missed_unknown' && count == null) {
      return '不清楚是否有未服的剂量。';
    }
    final whenText = switch (when) {
      'meds_missed_today' => '事件当天',
      'meds_missed_yesterday' => '前一天',
      'meds_missed_2_3_days' => '2-3天前',
      'meds_missed_multiple_days' => '连续多天',
      _ => null,
    };
    final countText = switch (count) {
      'missed_doses_one' => '一剂药未服或延迟服用',
      'missed_doses_two' => '两剂药未服或延迟服用',
      'missed_doses_more' => '超过两剂药未服或延迟服用',
      _ => null,
    };
    if (whenText == null && countText == null) return null;
    return '${whenText ?? '之前几天'}：'
        '${countText ?? '有剂量未服或延迟服用'}。';
  }

  @override
  String? phrase(String key, Reporter reporter) {
    final w = reporter == Reporter.witness;
    return switch (key) {
      // 心情: sintagmi nominali.
      'mood_calm' => '平静',
      'mood_stressed' => '压力或紧迫感',
      'mood_anxious' => '焦虑或坐立不安',
      'mood_tired' => '疲惫或睡眠不足',
      'mood_sad' => '情绪低落',
      'mood_angry' => '愤怒',
      // 先兆: oggetto di "注意到" / "提到".
      'strange_smell' => '一股奇怪的气味',
      'deja_vu' => '一种似曾相识的感觉',
      'rising_stomach' => '一种从胃部往上升的感觉',
      'sudden_fear' => '一种无缘无故的突然恐惧',
      'tingling' => '身体某个部位发麻',
      'visual_aura' => '闪光、斑点或视物异常',
      'sound_aura' => '奇怪或失真的声音',
      'speech_aura' => '说话困难或找不到词',
      // 身体: proposizioni impersonali.
      'stiffening' => '身体变僵硬了',
      'jerking_rhythmic' => '全身出现有节律的抽搐',
      'stiffen_then_jerk' => '身体先是变僵硬，然后全身出现抽搐',
      'single_jerk' => '出现了一次突然的猛烈抽动',
      'limp_fall' => '身体变软，突然倒下',
      'automatisms' => '出现了自动动作，比如咂嘴或手无目的地摸弄',
      // 意识: soggetto omesso per il testimone, "我" per chi scrive.
      'staring_blank' => w ? '两眼发直，神情恍惚' : '我两眼发直，神情恍惚',
      'aware_no_control' => w ? '意识清醒，但控制不了身体' : '我意识清醒，但控制不了身体',
      'unresponsive_to_name' => w ? '叫名字时没有反应' : '据在场的人说，叫我名字时我没有反应',
      'fainted' => w ? '失去了意识' : '我失去了意识',
      // 之后.
      'confusion_none' => '没有出现意识混乱',
      'confusion_mild' => '有一点意识混乱，但仍知道自己在哪里',
      'confusion_clear' => '出现了意识混乱，很难辨别自己在哪里',
      'confusion_memory_gap' => '留下了一段记忆空白',
      'post_confusion' => '出现了意识混乱',
      'quick_recovery' => '马上就恢复了',
      'deep_sleep' => '随后进入了沉睡',
      'tongue_bite' => '咬到了舌头',
      'incontinence' => '出现了尿失禁',
      _ => null,
    };
  }

  @override
  String? contextPhrase(String key) => switch (key) {
        'sleep_short' => '睡眠不足',
        'sleep_irregular' => '睡眠时间和平时不同',
        'stress' => '压力很大的一天',
        'strong_emotion' => '强烈的情绪',
        'fever_illness' => '发烧或生病',
        'menstrual' => '月经期',
        'intense_exercise' => '剧烈的体力活动',
        'missed_meal' => '少吃一顿饭或空腹',
        'alcohol' => '饮酒',
        'heat_dehydration' => '天热或喝水少',
        'flashing_lights' => '闪烁的灯光或屏幕',
        'travel_jetlag' => '旅行或时差变化',
        'dose_missed_recent' => '前一天有一剂药未服或延迟服用',
        'therapy_change' => '治疗方案或剂量的变化',
        _ => null,
      };
}
