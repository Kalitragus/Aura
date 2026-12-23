/// Report PDF e testi di salute in cinese semplificato.
///
/// Disclaimer e termini ILAE dal glossario fisso
/// (`lib/l10n/glossary/glossary_zh.json`). Il cinese non ha plurali
/// grammaticali (CLDR: solo "other"): niente `Intl.plural`.
library;

import 'package:intl/intl.dart';

import '../engine/pattern_analyzer.dart' show FactorAssociation;
import '../model/adherence.dart';
import '../model/care.dart' show DoseStatus;
import 'intl_format.dart';
import 'report_strings.dart';

class ReportStringsZh extends ReportStrings {
  const ReportStringsZh();

  @override
  String get languageCode => 'zh';

  String _pct(double share) =>
      NumberFormat.percentPattern(intlLocale('zh')).format(share);

  @override
  String get notCauses => '这些是在你的数据中观察到的关联，不是原因。请和医生谈谈。';

  @override
  String get notCausesDoctor => '这些是在患者记录的数据中观察到的关联，不是原因。';

  @override
  String get ilaeDisclaimer =>
      '临床类别（ILAE 2017）是根据患者或目击者的描述自动生成的建议，需经医生确认。这不是诊断。';

  @override
  String get shortDisclaimer => '自动生成的建议，需经医生确认。这不是诊断。';

  @override
  String get smallSampleNote => '记录的天数较少时，百分比在不同月份之间可能变化很大。';

  @override
  String doseStatus(DoseStatus s) => switch (s) {
        DoseStatus.taken => '已服用',
        DoseStatus.late => '延迟服用',
        DoseStatus.skipped => '未服用',
      };

  @override
  String association(FactorAssociation a) {
    final on = a.eventDaysWithFactor;
    final n = a.eventDays;
    final off = a.otherDaysWithFactor;
    final m = a.otherDays;
    final p1 = _pct(a.shareOnEventDays);
    final p2 = _pct(a.shareOnOtherDays);
    return '有事件的日子：$p1（$n天中有$on天）；其他日子：$p2（$m天中有$off天）。';
  }

  @override
  String missedDoseBeforeEvents(int count) => '之前24小时内有一剂药未服或延迟服用的事件次数：$count。'
      '这是需要告诉医生的观察，不是解释。';

  @override
  String interval(Duration d) {
    if (d.inDays >= 2) return '${d.inDays}天';
    if (d.inHours >= 1) return '${d.inHours}小时';
    return '${d.inMinutes}分钟';
  }

  @override
  String adherence(AdherenceSummary a) {
    if (a.total == 0) return '本期间没有记录服药情况。';
    final t = a.taken, l = a.late, s = a.skipped, n = a.total;
    return '已服用：$t。延迟服用：$l。未服用：$s。记录总数：$n。'
        '未记录的剂量不计算在内。';
  }

  @override
  String joinList(Iterable<String> items) => items.join('；');

  @override
  String timedDuration(Duration d) {
    final m = d.inMinutes;
    final s = d.inSeconds % 60;
    if (m == 0) return '计时：$s秒';
    if (s == 0) return '计时：$m分钟';
    return '计时：$m分$s秒';
  }

  @override
  String get title => '癫痫事件日记 - 报告';
  @override
  String generatedOn(String dateTime, String period) =>
      '生成时间：$dateTime。期间：$period。';
  @override
  String get periodWholeDiary => '整个日记';
  @override
  String periodWholeDiarySince(String date) => '整个日记，自$date起';
  @override
  String periodRange(String from, String to) => '$from至$to';

  @override
  String get statSeizures => '期间内的发作';
  @override
  String get statAuras => '期间内的先兆';
  @override
  String get statWitnessed => '由目击者记录';
  @override
  String get statDrafts => '待完成';

  @override
  String get therapyHeading => '目前的治疗（由患者填写）';
  @override
  String get therapyNone => '应用中没有填写药物。';
  @override
  String get colMedication => '药物';
  @override
  String get colDose => '剂量';
  @override
  String get colTimes => '时间';
  @override
  String get colStatus => '状态';
  @override
  String get medActive => '正在服用';
  @override
  String get medSuspended => '已停用';

  @override
  String get adherenceHeading => '本期间记录的服药情况';

  @override
  String get patternsHeading => '变化趋势摘要';
  @override
  String get patternsUnavailable => '摘要不可用。';
  @override
  String patternsNotEnough(int seizures, int auras) => '数据还不足以描述本期间的变化趋势。'
      '已记录的发作：$seizures。已记录的先兆：$auras。';
  @override
  String get patternsIntro => '记录数据的描述性统计：不能预测未来的发作，也不表示原因。';
  @override
  String medianInterval(String interval) => '相邻两次发作之间的中位间隔（不含先兆）：$interval。';
  @override
  String get medianIntervalNone => '相邻两次发作之间的中位间隔：无法计算（至少需要2次发作）。';
  @override
  String seizuresByDayPart(String distribution) => '按时段统计的发作：$distribution。';
  @override
  String aurasByDayPart(String distribution) => '按时段统计的先兆：$distribution。';
  @override
  String seizuresByWeekday(String distribution) => '按星期几统计的发作：$distribution。';
  @override
  String get factorsHeading => '早晨签到中的因素（有事件的日子与其他日子对比，两者都有签到）：';
  @override
  String factorLine(String factor, String sentence) => '$factor：$sentence';
  @override
  String get eventContextHeading => '事件记录中注明的情况';
  @override
  String eventContextItem(String factor, int count) => '$factor：在$count次事件中';
  @override
  String get eventContextNote => '统计每种情况在事件记录中被注明的次数。这不是与其他日子的对比，也不表示原因。';
  @override
  String get associationsNotEnough => '签到次数还不足以对比有事件的日子和其他日子（每部分至少需要5天有签到）。';
  @override
  String dayPart(String key) => switch (key) {
        'notte' => '夜间（0-6）',
        'mattina' => '上午（6-12）',
        'pomeriggio' => '下午（12-18）',
        'sera' => '晚上（18-24）',
        _ => key,
      };
  @override
  String distributionItem(String label, int count) => '$label：$count';

  @override
  String get eventsHeading => '事件';
  @override
  String get eventsNone => '本期间没有记录事件。';
  @override
  String get narrativesHeading => '事件经过叙述';
  @override
  String get narrativesNote => '根据记录的回答自动组成的句子，不含解读：描述的是记录下来的内容，不是诊断。';
  @override
  List<String> get eventColumns => const [
        '日期 / 时间',
        '类型',
        '建议的类别',
        '目击者',
        '相关因素',
        '心情',
        '药物',
        '未服的剂量',
        '持续时间',
        '意识混乱',
        '描述的症状',
        '备注',
        '状态',
      ];
  @override
  String get kindSeizure => '发作';
  @override
  String get kindAura => '先兆';
  @override
  String get auraDraft => '待完成的先兆';
  @override
  String get auraRecorded => '已记录的先兆';
  @override
  String proposedCategory(String clinicalLabel, String confidence) =>
      '$clinicalLabel（建议，可信度：$confidence）';
  @override
  String proposedCategoryWithDoubts(
          String clinicalLabel, String confidence, String conflicts) =>
      '$clinicalLabel（建议，可信度：$confidence）。待澄清：$conflicts';
  @override
  String get yes => '是';
  @override
  String get no => '否';
  @override
  String get statusDraft => '草稿';
  @override
  String get statusCompleted => '已完成';
  @override
  String get empty => '-';
  @override
  String pageFooter(int page, int pages) =>
      '第$page页，共$pages页。自动生成的建议，需经医生确认。这不是诊断。';
}
