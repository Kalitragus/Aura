/// Звіт PDF і тексти про здоров'я українською.
///
/// Переклад з італійської (еталон: report_it.dart); дисклеймер і терміни
/// ILAE — з фіксованого глосарію `lib/l10n/glossary/glossary_uk.json`.
/// Звертання до користувача — «ви». Перед реальним використанням потрібна
/// перевірка носієм мови з медичною освітою та неврологом.
library;

import 'package:intl/intl.dart';

import '../engine/pattern_analyzer.dart' show FactorAssociation;
import '../engine/therapy_timeline.dart' show DoseCounts;
import '../model/adherence.dart';
import '../model/care.dart' show DoseStatus;
import 'intl_format.dart';
import 'report_strings.dart';

class ReportStringsUk extends ReportStrings {
  const ReportStringsUk();

  static const _disclaimer =
      'Автоматична пропозиція, яку потрібно підтвердити з лікарем. '
      'Це не діагноз.';

  @override
  String get languageCode => 'uk';

  /// Множина CLDR для української: one / few / many (other для дробів).
  String _plural(int n,
          {required String one, required String few, required String many}) =>
      Intl.plural(n, one: one, few: few, many: many, other: many, locale: 'uk');

  /// Родовий після «з»: «з 1 дня», «з 5 днів».
  String _ofDays(int n) =>
      '$n ${n % 10 == 1 && n % 100 != 11 ? 'дня' : 'днів'}';

  String _pct(double share) =>
      NumberFormat.percentPattern(intlLocale('uk')).format(share);

  @override
  String get notCauses =>
      'Зв\'язки, помічені у ваших даних, а не причини. Обговоріть це з '
      'лікарем.';

  @override
  String get notCausesDoctor =>
      'Зв\'язки, помічені в даних, записаних пацієнтом, а не причини.';

  @override
  String get ilaeDisclaimer =>
      'Клінічні категорії (ILAE 2017) — це автоматична пропозиція, отримана '
      'з описів пацієнта або свідка, яку потрібно підтвердити з лікарем. '
      'Це не діагноз.';

  @override
  String get shortDisclaimer => _disclaimer;

  @override
  String get smallSampleNote =>
      'Коли записано мало днів, відсотки можуть сильно змінюватися від '
      'місяця до місяця.';

  @override
  String doseStatus(DoseStatus s) => switch (s) {
        DoseStatus.taken => 'Прийнято',
        DoseStatus.late => 'Прийнято із запізненням',
        DoseStatus.skipped => 'Не прийнято',
      };

  @override
  String association(FactorAssociation a) {
    final p1 = _pct(a.shareOnEventDays);
    final p2 = _pct(a.shareOnOtherDays);
    return 'У дні з епізодами $p1 (${a.eventDaysWithFactor} з '
        '${_ofDays(a.eventDays)}) порівняно з іншими днями $p2 '
        '(${a.otherDaysWithFactor} з ${_ofDays(a.otherDays)}).';
  }

  @override
  String missedDoseBeforeEvents(int count) =>
      'Епізоди, коли протягом 24 годин до того дозу не прийнято або '
      'прийнято із запізненням: $count. Це спостереження, яке варто '
      'показати лікарю, а не пояснення.';

  @override
  String get timelineHeading => 'Епізоди та записані дози ліків';
  @override
  String timelineMissedLine({required bool weekly}) => weekly
      ? 'Дози, не прийняті або прийняті із запізненням, за тиждень'
      : 'Дози, не прийняті або прийняті із запізненням, за день';
  @override
  String get timelineOpenDoses => 'Дози без позначки: невідомо, чи їх прийнято';
  @override
  String get timelineNote =>
      'Графік показує поруч епізоди та записані дози. Це спостереження, яке варто показати лікарю: воно не пояснює напади і не передбачає їх.';
  @override
  String get timelineNoDoses =>
      'За цей період немає запланованих чи записаних доз. Якщо додати ліки з годинами прийому, тут зʼявляться й дози.';
  @override
  String timelineSummary(
          String from, String to, int seizures, int auras, DoseCounts doses) =>
      'Від $from до $to. Напади: $seizures. Аури: $auras. Дози прийнято: ${doses.taken}. Із запізненням: ${doses.late}. Не прийнято: ${doses.skipped}. Без позначки: ${doses.open}.';
  @override
  String get episodeDosesHeading =>
      'Що записано про дози за 24 години, які передували кожному епізоду';
  @override
  String episodeDoses(String when, String kind, DoseCounts doses) => doses
              .total ==
          0
      ? '$when, $kind. Немає запланованих чи записаних доз.'
      : '$when, $kind. Прийнято: ${doses.taken}. Із запізненням: ${doses.late}. Не прийнято: ${doses.skipped}. Без позначки: ${doses.open}.';
  @override
  String get showAllEpisodes => 'Показати всі епізоди';
  @override
  String episodesMissingForCharts(int count) =>
      'Скільки ще епізодів потрібно, щоб побачити інші графіки: $count.';

  @override
  String interval(Duration d) {
    if (d.inDays >= 2) {
      final n = d.inDays;
      return _plural(n, one: '$n день', few: '$n дні', many: '$n днів');
    }
    if (d.inHours >= 1) {
      final n = d.inHours;
      return _plural(n, one: '$n година', few: '$n години', many: '$n годин');
    }
    final n = d.inMinutes;
    return _plural(n, one: '$n хвилина', few: '$n хвилини', many: '$n хвилин');
  }

  @override
  String adherence(AdherenceSummary a) {
    if (a.total == 0) {
      return 'За цей період не записано жодного прийому ліків.';
    }
    return 'Прийнято: ${a.taken}. Із запізненням: ${a.late}. Не прийнято: '
        '${a.skipped}. Усього записано: ${a.total}. Незаписані дози не '
        'враховано.';
  }

  @override
  String joinList(Iterable<String> items) => items.join('; ');

  @override
  String timedDuration(Duration d) {
    final m = d.inMinutes;
    final s = d.inSeconds % 60;
    if (m == 0) return 'За секундоміром: $s с';
    if (s == 0) return 'За секундоміром: $m хв';
    return 'За секундоміром: $m хв $s с';
  }

  @override
  String get title => 'Щоденник епілептичних подій — звіт';
  @override
  String generatedOn(String dateTime, String period) =>
      'Створено $dateTime. Період: $period.';
  @override
  String get periodWholeDiary => 'увесь щоденник';
  @override
  String periodWholeDiarySince(String date) => 'увесь щоденник, від $date';
  @override
  String periodRange(String from, String to) => 'з $from до $to';

  @override
  String get statSeizures => 'Напади за період';
  @override
  String get statAuras => 'Аури за період';
  @override
  String get statWitnessed => 'Записано свідком';
  @override
  String get statDrafts => 'Потрібно завершити';

  @override
  String get therapyHeading => 'Поточне лікування (за даними пацієнта)';
  @override
  String get therapyNone => 'У застосунку не вказано жодних ліків.';
  @override
  String get colMedication => 'Препарат';
  @override
  String get colDose => 'Доза';
  @override
  String get colTimes => 'Час прийому';
  @override
  String get colStatus => 'Статус';
  @override
  String get medActive => 'Приймається';
  @override
  String get medSuspended => 'Призупинено';

  @override
  String get adherenceHeading => 'Прийоми ліків, записані за період';

  @override
  String get patternsHeading => 'Підсумок динаміки';
  @override
  String get patternsUnavailable => 'Підсумок недоступний.';
  @override
  String patternsNotEnough(int seizures, int auras) =>
      'Поки недостатньо даних, щоб описати динаміку за період. Записано '
      'нападів: $seizures. Записано аур: $auras.';
  @override
  String get patternsIntro =>
      'Описова статистика записаних даних: вона не передбачає майбутніх '
      'нападів і не вказує на причини.';
  @override
  String medianInterval(String interval) =>
      'Медіанний інтервал між послідовними нападами (без аур): $interval.';
  @override
  String get medianIntervalNone =>
      'Медіанний інтервал між послідовними нападами: неможливо обчислити '
      '(потрібно щонайменше 2 напади).';
  @override
  String seizuresByDayPart(String distribution) =>
      'Напади за часом доби: $distribution.';
  @override
  String aurasByDayPart(String distribution) =>
      'Аури за часом доби: $distribution.';
  @override
  String seizuresByWeekday(String distribution) =>
      'Напади за днями тижня: $distribution.';
  @override
  String get factorsHeading =>
      'Фактори ранкової відмітки (дні з епізодами порівняно з іншими днями, '
      'в обох випадках із відміткою):';
  @override
  String factorLine(String factor, String sentence) => '$factor: $sentence';
  @override
  String get eventContextHeading => 'Обставини, зазначені в епізодах';
  @override
  String eventContextItem(String factor, int count) => _plural(
        count,
        one: '$factor: у $count епізоді',
        few: '$factor: у $count епізодах',
        many: '$factor: у $count епізодах',
      );
  @override
  String get eventContextNote =>
      'Підрахунок того, скільки разів кожну обставину було зазначено в '
      'епізодах. Це не порівняння з іншими днями і не вказівка на причини.';
  @override
  String get associationsNotEnough =>
      'Поки що недостатньо ранкових відміток, щоб порівняти дні з епізодами '
      'та інші дні (потрібно щонайменше 5 днів із відміткою для кожної '
      'групи).';
  @override
  String dayPart(String key) => switch (key) {
        'notte' => 'ніч (0-6)',
        'mattina' => 'ранок (6-12)',
        'pomeriggio' => 'день (12-18)',
        'sera' => 'вечір (18-24)',
        _ => key,
      };
  @override
  String distributionItem(String label, int count) => '$label: $count';

  @override
  String get eventsHeading => 'Події';
  @override
  String get eventsNone => 'За період не записано жодної події.';
  @override
  String get narrativesHeading => 'Розповідь про епізоди';
  @override
  String get narrativesNote =>
      'Речення автоматично складено із записаних відповідей, без тлумачень: '
      'вони описують те, що було позначено, а не діагноз.';
  @override
  List<String> get eventColumns => const [
        'Дата / час',
        'Тип',
        'Запропонована категорія',
        'Свідок',
        'Фактори контексту',
        'Настрій',
        'Ліки',
        'Неприйняті дози',
        'Тривалість',
        'Сплутаність',
        'Описані симптоми',
        'Примітки',
        'Статус',
      ];
  @override
  String get kindSeizure => 'Напад';
  @override
  String get kindAura => 'Аура';
  @override
  String get auraDraft => 'Аура, яку потрібно завершити';
  @override
  String get auraRecorded => 'Аура записана';
  @override
  String proposedCategory(String clinicalLabel, String confidence) =>
      '$clinicalLabel (пропозиція, впевненість: $confidence)';
  @override
  String proposedCategoryWithDoubts(
          String clinicalLabel, String confidence, String conflicts) =>
      '$clinicalLabel (пропозиція, впевненість: $confidence). Потрібно '
      'уточнити: $conflicts';
  @override
  String get yes => 'Так';
  @override
  String get no => 'Ні';
  @override
  String get statusDraft => 'Чернетка';
  @override
  String get statusCompleted => 'Завершено';
  @override
  String get empty => '-';
  @override
  String pageFooter(int page, int pages) =>
      'Сторінка $page з $pages. $_disclaimer';
}
