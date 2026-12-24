/// Report PDF e testi di salute in arabo (MSA, RTL). Disclaimer dal
/// glossario fisso (glossary_ar.json). Plurali ICU arabi via `Intl.plural`.
library;

import 'package:intl/intl.dart';

import '../engine/pattern_analyzer.dart' show FactorAssociation;
import '../engine/therapy_timeline.dart' show DoseCounts;
import '../model/adherence.dart';
import '../model/care.dart' show DoseStatus;
import 'report_strings.dart';

class ReportStringsAr extends ReportStrings {
  const ReportStringsAr();

  static const _disclaimer =
      'اقتراح تلقائي، يجب تأكيده مع الطبيب. هذا ليس تشخيصاً.';

  @override
  String get languageCode => 'ar';

  @override
  bool get isRtl => true;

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

  // Cifre occidentali anche nelle percentuali.
  String _pct(double share) => '${(share * 100).round()}%';

  @override
  String get notCauses =>
      'ارتباطات لوحظت في بياناتك، وليست أسباباً. من الأفضل مناقشتها مع الطبيب.';

  @override
  String get notCausesDoctor =>
      'ارتباطات لوحظت في البيانات التي سجّلها المريض، وليست أسباباً.';

  @override
  String get ilaeDisclaimer =>
      'الفئات السريرية (ILAE 2017) اقتراح تلقائي مستخلص من أوصاف المريض أو '
      'الشاهد، يجب تأكيده مع الطبيب. هذا ليس تشخيصاً.';

  @override
  String get shortDisclaimer => _disclaimer;

  @override
  String get smallSampleNote =>
      'مع قلة الأيام المسجلة، قد تتغير النسب كثيراً من شهر إلى آخر.';

  @override
  String doseStatus(DoseStatus s) => switch (s) {
        DoseStatus.taken => 'أُخذت',
        DoseStatus.late => 'أُخذت متأخرة',
        DoseStatus.skipped => 'لم تُؤخذ',
      };

  @override
  String association(FactorAssociation a) {
    final p1 = _pct(a.shareOnEventDays);
    final p2 = _pct(a.shareOnOtherDays);
    return 'في الأيام التي حدثت فيها نوبات أو أورات $p1 '
        '(${a.eventDaysWithFactor} من ${a.eventDays} يوماً) مقابل الأيام '
        'الأخرى $p2 (${a.otherDaysWithFactor} من ${a.otherDays} يوماً).';
  }

  @override
  String missedDoseBeforeEvents(int count) =>
      'نوبات أو أورات سبقتها خلال 24 ساعة جرعة لم تُؤخذ أو أُخذت '
      'متأخرة: $count. '
      'هذه ملاحظة تُعرض على الطبيب، وليست تفسيراً.';

  @override
  String get timelineHeading => 'نوبات الصرع والأورات وجرعات الأدوية المسجلة';
  @override
  String timelineMissedLine({required bool weekly}) => weekly
      ? 'جرعات لم تُؤخذ أو أُخذت متأخرة، في الأسبوع'
      : 'جرعات لم تُؤخذ أو أُخذت متأخرة، في اليوم';
  @override
  String get timelineOpenDoses => 'جرعات غير محددة: لا يُعرف إن كانت قد أُخذت';
  @override
  String get timelineNote =>
      'يعرض الرسم البياني النوبات والأورات بجانب الجرعات المسجلة. هذه ملاحظة تُعرض على الطبيب: لا تفسّر النوبات ولا تتنبأ بها.';
  @override
  String get timelineNoDoses =>
      'لا توجد جرعات مقررة أو مسجلة في هذه الفترة. إذا أضفت الأدوية مع أوقاتها فستظهر الجرعات هنا أيضاً.';
  @override
  String timelineSummary(
          String from, String to, int seizures, int auras, DoseCounts doses) =>
      'من $from إلى $to. النوبات: $seizures. الأورات: $auras. جرعات أُخذت: ${doses.taken}. متأخرة: ${doses.late}. لم تُؤخذ: ${doses.skipped}. غير محددة: ${doses.open}.';
  @override
  String get episodeDosesHeading =>
      'الجرعات المسجلة خلال الـ 24 ساعة التي سبقت كل نوبة صرع أو أورة';
  @override
  String episodeDoses(String when, String kind, DoseCounts doses) => doses
              .total ==
          0
      ? '$when، $kind. لا توجد جرعات مقررة أو مسجلة.'
      : '$when، $kind. أُخذت: ${doses.taken}. متأخرة: ${doses.late}. لم تُؤخذ: ${doses.skipped}. غير محددة: ${doses.open}.';
  @override
  String get showAllEpisodes => 'عرض جميع نوبات الصرع والأورات';
  @override
  String episodesMissingForCharts(int count) =>
      'عدد النوبات أو الأورات المتبقي لعرض الرسوم البيانية الأخرى: $count.';

  @override
  String interval(Duration d) {
    if (d.inDays >= 2) {
      final n = d.inDays;
      return _plural(n,
          one: 'يوم واحد', two: 'يومان', few: '$n أيام', other: '$n يوماً');
    }
    if (d.inHours >= 1) {
      final n = d.inHours;
      return _plural(n,
          one: 'ساعة واحدة', two: 'ساعتان', few: '$n ساعات', other: '$n ساعة');
    }
    final n = d.inMinutes;
    return _plural(n,
        one: 'دقيقة واحدة', two: 'دقيقتان', few: '$n دقائق', other: '$n دقيقة');
  }

  @override
  String adherence(AdherenceSummary a) {
    if (a.total == 0) return 'لا توجد جرعات مسجلة في هذه الفترة.';
    return 'أُخذت: ${a.taken}. متأخرة: ${a.late}. لم تُؤخذ: ${a.skipped}. '
        'إجمالي المسجَّل: ${a.total}. الجرعات غير المسجلة لا تُحتسب.';
  }

  @override
  String joinList(Iterable<String> items) => items.join('؛ ');

  @override
  String timedDuration(Duration d) {
    final m = d.inMinutes;
    final s = d.inSeconds % 60;
    if (m == 0) return 'المدة المقيسة: $s ث';
    if (s == 0) return 'المدة المقيسة: $m د';
    return 'المدة المقيسة: $m د $s ث';
  }

  @override
  String get title => 'مذكرات نوبات الصرع - تقرير';
  @override
  String generatedOn(String dateTime, String period) =>
      'أُنشئ في $dateTime. الفترة: $period.';
  @override
  String get periodWholeDiary => 'المذكرات كاملة';
  @override
  String periodWholeDiarySince(String date) => 'المذكرات كاملة، منذ $date';
  @override
  String periodRange(String from, String to) => 'من $from إلى $to';

  @override
  String get statSeizures => 'النوبات في الفترة';
  @override
  String get statAuras => 'الأورات في الفترة';
  @override
  String get statWitnessed => 'سجّلها شاهد';
  @override
  String get statDrafts => 'بحاجة إلى إكمال';

  @override
  String get therapyHeading => 'العلاج الحالي (كما أدخله المريض)';
  @override
  String get therapyNone => 'لم يُدخَل أي دواء في التطبيق.';
  @override
  String get colMedication => 'الدواء';
  @override
  String get colDose => 'الجرعة';
  @override
  String get colTimes => 'أوقات الجرعات';
  @override
  String get colStatus => 'الحالة';
  @override
  String get medActive => 'قيد الاستعمال';
  @override
  String get medSuspended => 'موقوف';

  @override
  String get adherenceHeading => 'الجرعات المسجلة في الفترة';

  @override
  String get patternsHeading => 'ملخص المسار';
  @override
  String get patternsUnavailable => 'الملخص غير متوفر.';
  @override
  String patternsNotEnough(int seizures, int auras) =>
      'البيانات غير كافية بعد لوصف مسار خلال الفترة. '
      'النوبات المسجلة: $seizures. الأورات المسجلة: $auras.';
  @override
  String get patternsIntro =>
      'إحصاءات وصفية للبيانات المسجلة: لا تتنبأ بنوبات مستقبلية ولا تشير '
      'إلى أسباب.';
  @override
  String medianInterval(String interval) =>
      'الفاصل الوسيط بين نوبات متتالية (دون الأورات): $interval.';
  @override
  String get medianIntervalNone =>
      'الفاصل الوسيط بين نوبات متتالية: لا يمكن حسابه (تلزم نوبتان (2) '
      'على الأقل).';
  @override
  String seizuresByDayPart(String distribution) =>
      'النوبات حسب فترة اليوم: $distribution.';
  @override
  String aurasByDayPart(String distribution) =>
      'الأورات حسب فترة اليوم: $distribution.';
  @override
  String seizuresByWeekday(String distribution) =>
      'النوبات حسب يوم الأسبوع: $distribution.';
  @override
  String get factorsHeading =>
      'عوامل التسجيل الصباحي (أيام فيها نوبات أو أورات مقابل أيام أخرى، '
      'وكلاهما فيه تسجيل صباحي):';
  @override
  String factorLine(String factor, String sentence) => '$factor: $sentence';
  @override
  String get eventContextHeading => 'الظروف المدوَّنة في النوبات والأورات';
  @override
  String eventContextItem(String factor, int count) => _plural(count,
      one: '$factor: مرة واحدة (1)',
      two: '$factor: مرتان (2)',
      few: '$factor: $count مرات',
      other: '$factor: $count مرة');
  @override
  String get eventContextNote =>
      'عدد المرات التي دُوِّن فيها كل ظرف في النوبات والأورات. ليست مقارنة '
      'مع الأيام '
      'الأخرى ولا تشير إلى أسباب.';
  @override
  String get associationsNotEnough =>
      'لا توجد بعد تسجيلات صباحية كافية للمقارنة بين الأيام التي فيها نوبات '
      'أو أورات والأيام الأخرى (يلزم 5 أيام على الأقل فيها '
      'تسجيل صباحي لكل جانب).';
  @override
  String dayPart(String key) => switch (key) {
        'notte' => 'الليل (0-6)',
        'mattina' => 'الصباح (6-12)',
        'pomeriggio' => 'بعد الظهر (12-18)',
        'sera' => 'المساء (18-24)',
        _ => key,
      };
  @override
  String distributionItem(String label, int count) => '$label: $count';

  @override
  String get eventsHeading => 'الأحداث';
  @override
  String get eventsNone => 'لا توجد أحداث مسجلة في الفترة.';
  @override
  String get narrativesHeading => 'رواية النوبات والأورات';
  @override
  String get narrativesNote =>
      'جمل مركّبة تلقائياً من الإجابات المسجلة، دون تفسير: تصف ما تم '
      'تدوينه، وليست تشخيصاً.';
  @override
  List<String> get eventColumns => const [
        'التاريخ / الوقت',
        'النوع',
        'الفئة المقترحة',
        'شاهد',
        'عوامل السياق',
        'الحالة المزاجية',
        'الأدوية',
        'جرعات لم تُؤخذ',
        'المدة',
        'التشوّش',
        'الأعراض الموصوفة',
        'ملاحظات',
        'الحالة',
      ];
  @override
  String get kindSeizure => 'نوبة';
  @override
  String get kindAura => 'أورة';
  @override
  String get auraDraft => 'أورة بحاجة إلى إكمال';
  @override
  String get auraRecorded => 'أورة مسجلة';
  @override
  String proposedCategory(String clinicalLabel, String confidence) =>
      '$clinicalLabel (اقتراح، درجة الثقة: $confidence)';
  @override
  String proposedCategoryWithDoubts(
          String clinicalLabel, String confidence, String conflicts) =>
      '$clinicalLabel (اقتراح، درجة الثقة: $confidence). بحاجة إلى توضيح: '
      '$conflicts';
  @override
  String get yes => 'نعم';
  @override
  String get no => 'لا';
  @override
  String get statusDraft => 'مسودة';
  @override
  String get statusCompleted => 'مكتمل';
  @override
  String get empty => '-';
  @override
  String pageFooter(int page, int pages) =>
      'صفحة $page من $pages. $_disclaimer';
}
