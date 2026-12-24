/// PDF report and shared health texts in English. Faithful translation of
/// `report_it.dart`; the ILAE disclaimer comes from the fixed glossary
/// (lib/l10n/glossary/glossary_en.json).
library;

import 'package:intl/intl.dart';

import '../engine/pattern_analyzer.dart' show FactorAssociation;
import '../engine/therapy_timeline.dart' show DoseCounts;
import '../model/adherence.dart';
import '../model/care.dart' show DoseStatus;
import 'intl_format.dart';
import 'report_strings.dart';

/// Fixed glossary disclaimer (docs/RIFACIMENTO.md §7).
const String _disclaimer = 'Automatically generated suggestion, to be '
    'confirmed by a physician. This is not a diagnosis.';

class ReportStringsEn extends ReportStrings {
  const ReportStringsEn();

  @override
  String get languageCode => 'en';

  String _plural(int n, {required String one, required String other}) =>
      Intl.plural(n, one: one, other: other, locale: 'en');

  String _pct(double share) =>
      NumberFormat.percentPattern(intlLocale('en')).format(share);

  @override
  String get notCauses =>
      'Associations observed in your data, not causes. Talk to your doctor '
      'about them.';

  @override
  String get notCausesDoctor =>
      'Associations observed in the data recorded by the patient, not causes.';

  @override
  String get ilaeDisclaimer =>
      'The clinical categories (ILAE 2017) are an automatically generated '
      'suggestion derived from the descriptions given by the patient or the '
      'witness, to be confirmed by a physician. This is not a diagnosis.';

  @override
  String get shortDisclaimer => _disclaimer;

  @override
  String get smallSampleNote =>
      'With only a few days recorded, the percentages can change a lot from '
      'one month to the next.';

  @override
  String doseStatus(DoseStatus s) => switch (s) {
        DoseStatus.taken => 'Taken',
        DoseStatus.late => 'Taken late',
        DoseStatus.skipped => 'Not taken',
      };

  @override
  String association(FactorAssociation a) {
    final on = a.eventDaysWithFactor;
    final n = a.eventDays;
    final off = a.otherDaysWithFactor;
    final m = a.otherDays;
    final p1 = _pct(a.shareOnEventDays);
    final p2 = _pct(a.shareOnOtherDays);
    return 'On days with episodes $p1 ($on of $n days) vs other days '
        '$p2 ($off of $m days).';
  }

  @override
  String missedDoseBeforeEvents(int count) => _plural(
        count,
        one: 'Episodes with a dose not taken or taken late in the previous '
            '24 hours: 1. This is an observation to bring to the doctor, '
            'not an explanation.',
        other: 'Episodes with a dose not taken or taken late in the previous '
            '24 hours: $count. This is an observation to bring to the '
            'doctor, not an explanation.',
      );

  @override
  String get timelineHeading => 'Episodes and medication doses';
  @override
  String timelineMissedLine({required bool weekly}) => weekly
      ? 'Doses not taken or taken late, per week'
      : 'Doses not taken or taken late, per day';
  @override
  String get timelineOpenDoses =>
      'Doses not marked: it is not known whether they were taken';
  @override
  String get timelineNote =>
      'The chart shows episodes and recorded doses side by side. This is an observation to bring to the doctor: it does not explain seizures and does not predict them.';
  @override
  String get timelineNoDoses =>
      'No doses scheduled or recorded in the period. If you add your medications with their times, the doses will appear here too.';
  @override
  String timelineSummary(
          String from, String to, int seizures, int auras, DoseCounts doses) =>
      'From $from to $to. Seizures: $seizures. Auras: $auras. Doses taken: ${doses.taken}. Late: ${doses.late}. Not taken: ${doses.skipped}. Not marked: ${doses.open}.';
  @override
  String get episodeDosesHeading => 'Doses in the 24 hours before each episode';
  @override
  String episodeDoses(String when, String kind, DoseCounts doses) => doses
              .total ==
          0
      ? '$when, $kind. No doses scheduled or recorded.'
      : '$when, $kind. Taken: ${doses.taken}. Late: ${doses.late}. Not taken: ${doses.skipped}. Not marked: ${doses.open}.';
  @override
  String get showAllEpisodes => 'Show all episodes';
  @override
  String episodesMissingForCharts(int count) =>
      'Episodes still needed to see the other charts: $count.';

  @override
  String interval(Duration d) {
    if (d.inDays >= 2) {
      final n = d.inDays;
      return _plural(n, one: '1 day', other: '$n days');
    }
    if (d.inHours >= 1) {
      final n = d.inHours;
      return _plural(n, one: '1 hour', other: '$n hours');
    }
    final n = d.inMinutes;
    return _plural(n, one: '1 minute', other: '$n minutes');
  }

  @override
  String adherence(AdherenceSummary a) {
    if (a.total == 0) return 'No doses recorded in the period.';
    final t = a.taken, l = a.late, s = a.skipped, n = a.total;
    return 'Taken: $t. Late: $l. Not taken: $s. Total recorded: $n. '
        'Doses that were not recorded are not counted.';
  }

  @override
  String joinList(Iterable<String> items) => items.join('; ');

  @override
  String timedDuration(Duration d) {
    final m = d.inMinutes;
    final s = d.inSeconds % 60;
    if (m == 0) return 'Timed: $s s';
    if (s == 0) return 'Timed: $m min';
    return 'Timed: $m min $s s';
  }

  @override
  String get title => 'Epileptic events diary - Report';
  @override
  String generatedOn(String dateTime, String period) =>
      'Generated on $dateTime. Period: $period.';
  @override
  String get periodWholeDiary => 'the whole diary';
  @override
  String periodWholeDiarySince(String date) => 'the whole diary, since $date';
  @override
  String periodRange(String from, String to) => 'from $from to $to';

  @override
  String get statSeizures => 'Seizures in the period';
  @override
  String get statAuras => 'Auras in the period';
  @override
  String get statWitnessed => 'Recorded by a witness';
  @override
  String get statDrafts => 'To be completed';

  @override
  String get therapyHeading => 'Current treatment (as entered by the patient)';
  @override
  String get therapyNone => 'No medication entered in the app.';
  @override
  String get colMedication => 'Medication';
  @override
  String get colDose => 'Dose';
  @override
  String get colTimes => 'Times';
  @override
  String get colStatus => 'Status';
  @override
  String get medActive => 'Current';
  @override
  String get medSuspended => 'Suspended';

  @override
  String get adherenceHeading => 'Doses recorded in the period';

  @override
  String get patternsHeading => 'Summary of the pattern';
  @override
  String get patternsUnavailable => 'Summary not available.';
  @override
  String patternsNotEnough(int seizures, int auras) =>
      'Not enough data yet to describe a pattern in the period. '
      'Seizures recorded: $seizures. Auras recorded: $auras.';
  @override
  String get patternsIntro =>
      'Descriptive statistics of the recorded data: they do not predict '
      'future seizures and do not indicate causes.';
  @override
  String medianInterval(String interval) =>
      'Median interval between consecutive seizures (auras excluded): '
      '$interval.';
  @override
  String get medianIntervalNone =>
      'Median interval between consecutive seizures: cannot be calculated '
      '(at least 2 seizures are needed).';
  @override
  String seizuresByDayPart(String distribution) =>
      'Seizures by time of day: $distribution.';
  @override
  String aurasByDayPart(String distribution) =>
      'Auras by time of day: $distribution.';
  @override
  String seizuresByWeekday(String distribution) =>
      'Seizures by day of the week: $distribution.';
  @override
  String get factorsHeading =>
      'Morning check-in factors (days with episodes vs other days, both '
      'with a check-in):';
  @override
  String factorLine(String factor, String sentence) => '$factor: $sentence';
  @override
  String get eventContextHeading => 'Circumstances noted in the episodes';
  @override
  String eventContextItem(String factor, int count) => _plural(
        count,
        one: '$factor: in 1 episode',
        other: '$factor: in $count episodes',
      );
  @override
  String get eventContextNote =>
      'Count of how many times each circumstance was noted in the episodes. '
      'It is not a comparison with the other days and does not indicate '
      'causes.';
  @override
  String get associationsNotEnough =>
      'There are not enough check-ins yet to compare days with episodes and '
      'other days (at least 5 days with a check-in are needed for each '
      'group).';
  @override
  String dayPart(String key) => switch (key) {
        'notte' => 'night (0-6)',
        'mattina' => 'morning (6-12)',
        'pomeriggio' => 'afternoon (12-18)',
        'sera' => 'evening (18-24)',
        _ => key,
      };
  @override
  String distributionItem(String label, int count) => '$label: $count';

  @override
  String get eventsHeading => 'Events';
  @override
  String get eventsNone => 'No events recorded in the period.';
  @override
  String get narrativesHeading => 'Account of the episodes';
  @override
  String get narrativesNote =>
      'Sentences composed automatically from the recorded answers, without '
      'interpretation: they describe what was marked, not a diagnosis.';
  @override
  List<String> get eventColumns => const [
        'Date / time',
        'Type',
        'Suggested category',
        'Witness',
        'Context factors',
        'Mood',
        'Medication',
        'Doses not taken',
        'Duration',
        'Confusion',
        'Symptoms described',
        'Notes',
        'Status',
      ];
  @override
  String get kindSeizure => 'Seizure';
  @override
  String get kindAura => 'Aura';
  @override
  String get auraDraft => 'Aura to be completed';
  @override
  String get auraRecorded => 'Aura recorded';
  @override
  String proposedCategory(String clinicalLabel, String confidence) =>
      '$clinicalLabel (suggestion, confidence: $confidence)';
  @override
  String proposedCategoryWithDoubts(
          String clinicalLabel, String confidence, String conflicts) =>
      '$clinicalLabel (suggestion, confidence: $confidence). To be clarified: '
      '$conflicts';
  @override
  String get yes => 'Yes';
  @override
  String get no => 'No';
  @override
  String get statusDraft => 'Draft';
  @override
  String get statusCompleted => 'Complete';
  @override
  String get empty => '-';
  @override
  String pageFooter(int page, int pages) =>
      'Page $page of $pages. $_disclaimer';
}
