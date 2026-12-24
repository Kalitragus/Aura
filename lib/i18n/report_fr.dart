/// Rapport PDF et textes de santé en français (« vous »). Traduzione fedele di
/// `report_it.dart`; disclaimer e termini ILAE dal glossario fisso
/// (lib/l10n/glossary/glossary_fr.json). `\u00A0` è lo spazio unificatore che
/// il francese vuole prima di «:» e «;».
library;

import 'package:intl/intl.dart';

import '../engine/pattern_analyzer.dart' show FactorAssociation;
import '../engine/therapy_timeline.dart' show DoseCounts;
import '../model/adherence.dart';
import '../model/care.dart' show DoseStatus;
import 'intl_format.dart';
import 'report_strings.dart';

/// Fixed glossary disclaimer (docs/RIFACIMENTO.md §7).
const String _disclaimer =
    'Proposition automatique, à confirmer avec le médecin. Ce n\'est pas un diagnostic.';

class ReportStringsFr extends ReportStrings {
  const ReportStringsFr();

  @override
  String get languageCode => 'fr';

  String _plural(int n, {required String one, required String other}) =>
      Intl.plural(n, one: one, other: other, locale: 'fr');

  String _pct(double share) =>
      NumberFormat.percentPattern(intlLocale('fr')).format(share);

  @override
  String get notCauses =>
      'Associations observées dans vos données, pas des causes. Parlez-en avec votre médecin.';

  @override
  String get notCausesDoctor =>
      'Associations observées dans les données enregistrées par le patient, pas des causes.';

  @override
  String get ilaeDisclaimer =>
      'Les catégories cliniques (ILAE 2017) sont une proposition automatique établie à partir des descriptions du patient ou du témoin, à confirmer avec le médecin. Ce n\'est pas un diagnostic.';

  @override
  String get shortDisclaimer => _disclaimer;

  @override
  String get smallSampleNote =>
      'Avec peu de jours enregistrés, les pourcentages peuvent beaucoup changer d\'un mois à l\'autre.';

  @override
  String doseStatus(DoseStatus s) => switch (s) {
        DoseStatus.taken => 'Prise',
        DoseStatus.late => 'Prise en retard',
        DoseStatus.skipped => 'Non prise',
      };

  @override
  String association(FactorAssociation a) {
    final on = a.eventDaysWithFactor;
    final n = a.eventDays;
    final off = a.otherDaysWithFactor;
    final m = a.otherDays;
    final p1 = _pct(a.shareOnEventDays);
    final p2 = _pct(a.shareOnOtherDays);
    return 'Les jours avec épisodes\u00A0: $p1 ($on sur $n jours)\u00A0; les autres jours\u00A0: $p2 ($off sur $m jours).';
  }

  @override
  String missedDoseBeforeEvents(int count) =>
      'Épisodes avec une dose non prise ou prise en retard dans les 24 heures précédentes\u00A0: $count. C\'est une observation à signaler au médecin, pas une explication.';

  @override
  String get timelineHeading => 'Épisodes et doses de médicaments';
  @override
  String timelineMissedLine({required bool weekly}) => weekly
      ? 'Doses non prises ou prises en retard, par semaine'
      : 'Doses non prises ou prises en retard, par jour';
  @override
  String get timelineOpenDoses =>
      'Doses non indiquées\u00A0: on ne sait pas si elles ont été prises';
  @override
  String get timelineNote =>
      'Le graphique rapproche les épisodes et les doses enregistrées. C\'est une observation à signaler au médecin\u00A0: elle n\'explique pas les crises et ne les prédit pas.';
  @override
  String get timelineNoDoses =>
      'Aucune dose prévue ou enregistrée sur la période. Si vous ajoutez vos médicaments avec leurs horaires, les doses apparaîtront aussi ici.';
  @override
  String timelineSummary(
          String from, String to, int seizures, int auras, DoseCounts doses) =>
      'Du $from au $to. Crises\u00A0: $seizures. Auras\u00A0: $auras. Doses prises\u00A0: ${doses.taken}. En retard\u00A0: ${doses.late}. Non prises\u00A0: ${doses.skipped}. Non indiquées\u00A0: ${doses.open}.';
  @override
  String get episodeDosesHeading =>
      'Doses dans les 24 heures précédant chaque épisode';
  @override
  String episodeDoses(String when, String kind, DoseCounts doses) => doses
              .total ==
          0
      ? '$when, $kind. Aucune dose prévue ou enregistrée.'
      : '$when, $kind. Prises\u00A0: ${doses.taken}. En retard\u00A0: ${doses.late}. Non prises\u00A0: ${doses.skipped}. Non indiquées\u00A0: ${doses.open}.';
  @override
  String get showAllEpisodes => 'Afficher tous les épisodes';
  @override
  String episodesMissingForCharts(int count) =>
      'Épisodes manquants pour voir les autres graphiques\u00A0: $count.';

  @override
  String interval(Duration d) {
    if (d.inDays >= 2) {
      final n = d.inDays;
      return _plural(n, one: '$n jour', other: '$n jours');
    }
    if (d.inHours >= 1) {
      final n = d.inHours;
      return _plural(n, one: '$n heure', other: '$n heures');
    }
    final n = d.inMinutes;
    return _plural(n, one: '$n minute', other: '$n minutes');
  }

  @override
  String adherence(AdherenceSummary a) {
    if (a.total == 0) return 'Aucune prise enregistrée sur la période.';
    final t = a.taken, l = a.late, s = a.skipped, n = a.total;
    return 'Prises\u00A0: $t. En retard\u00A0: $l. Non prises\u00A0: $s. Total des doses enregistrées\u00A0: $n. Les doses non enregistrées ne sont pas comptées.';
  }

  @override
  String joinList(Iterable<String> items) => items.join('\u00A0; ');

  @override
  String timedDuration(Duration d) {
    final m = d.inMinutes;
    final s = d.inSeconds % 60;
    if (m == 0) return 'Chronométrée\u00A0: $s s';
    if (s == 0) return 'Chronométrée\u00A0: $m min';
    return 'Chronométrée\u00A0: $m min $s s';
  }

  @override
  String get title => 'Journal des événements épileptiques - Rapport';
  @override
  String generatedOn(String dateTime, String period) =>
      'Généré le $dateTime. Période\u00A0: $period.';
  @override
  String get periodWholeDiary => 'tout le journal';
  @override
  String periodWholeDiarySince(String date) =>
      'tout le journal, depuis le $date';
  @override
  String periodRange(String from, String to) => 'du $from au $to';

  @override
  String get statSeizures => 'Crises sur la période';
  @override
  String get statAuras => 'Auras sur la période';
  @override
  String get statWitnessed => 'Enregistrés par un témoin';
  @override
  String get statDrafts => 'À compléter';

  @override
  String get therapyHeading =>
      'Traitement actuel (tel que saisi par le patient)';
  @override
  String get therapyNone => 'Aucun médicament saisi dans l\'application.';
  @override
  String get colMedication => 'Médicament';
  @override
  String get colDose => 'Dose';
  @override
  String get colTimes => 'Horaires';
  @override
  String get colStatus => 'Statut';
  @override
  String get medActive => 'En cours';
  @override
  String get medSuspended => 'Suspendu';

  @override
  String get adherenceHeading => 'Prises enregistrées sur la période';

  @override
  String get patternsHeading => 'Résumé de l\'évolution';
  @override
  String get patternsUnavailable => 'Résumé non disponible.';
  @override
  String patternsNotEnough(int seizures, int auras) =>
      'Données encore insuffisantes pour décrire une évolution sur la période. Crises enregistrées\u00A0: $seizures. Auras enregistrées\u00A0: $auras.';
  @override
  String get patternsIntro =>
      'Statistiques descriptives des données enregistrées\u00A0: elles ne prédisent pas de futures crises et n\'indiquent pas de causes.';
  @override
  String medianInterval(String interval) =>
      'Intervalle médian entre crises consécutives (auras exclues)\u00A0: $interval.';
  @override
  String get medianIntervalNone =>
      'Intervalle médian entre crises consécutives\u00A0: non calculable (il faut au moins 2 crises).';
  @override
  String seizuresByDayPart(String distribution) =>
      'Crises par tranche horaire\u00A0: $distribution.';
  @override
  String aurasByDayPart(String distribution) =>
      'Auras par tranche horaire\u00A0: $distribution.';
  @override
  String seizuresByWeekday(String distribution) =>
      'Crises par jour de la semaine\u00A0: $distribution.';
  @override
  String get factorsHeading =>
      'Facteurs du bilan du matin (jours avec épisodes et autres jours, tous avec bilan)\u00A0:';
  @override
  String factorLine(String factor, String sentence) =>
      '$factor\u00A0: $sentence';
  @override
  String get eventContextHeading => 'Circonstances notées dans les épisodes';
  @override
  String eventContextItem(String factor, int count) => _plural(
        count,
        one: '$factor\u00A0: dans $count épisode',
        other: '$factor\u00A0: dans $count épisodes',
      );
  @override
  String get eventContextNote =>
      'Nombre de fois où chaque circonstance a été notée dans les épisodes. Ce n\'est pas une comparaison avec les autres jours et cela n\'indique pas de causes.';
  @override
  String get associationsNotEnough =>
      'Il n\'y a pas encore assez de bilans du matin pour comparer les jours avec épisodes et les autres jours (il faut au moins 5 jours avec bilan de chaque côté).';
  @override
  String dayPart(String key) => switch (key) {
        'notte' => 'nuit (0-6)',
        'mattina' => 'matin (6-12)',
        'pomeriggio' => 'après-midi (12-18)',
        'sera' => 'soir (18-24)',
        _ => key,
      };
  @override
  String distributionItem(String label, int count) => '$label\u00A0: $count';

  @override
  String get eventsHeading => 'Événements';
  @override
  String get eventsNone => 'Aucun événement enregistré sur la période.';
  @override
  String get narrativesHeading => 'Récit des épisodes';
  @override
  String get narrativesNote =>
      'Phrases composées automatiquement à partir des réponses enregistrées, sans interprétation\u00A0: elles décrivent ce qui a été noté, pas un diagnostic.';
  @override
  List<String> get eventColumns => const [
        'Date / heure',
        'Type',
        'Catégorie proposée',
        'Témoin',
        'Facteurs de contexte',
        'Humeur',
        'Médicaments',
        'Doses non prises',
        'Durée',
        'Confusion',
        'Symptômes décrits',
        'Notes',
        'Statut',
      ];
  @override
  String get kindSeizure => 'Crise';
  @override
  String get kindAura => 'Aura';
  @override
  String get auraDraft => 'Aura à compléter';
  @override
  String get auraRecorded => 'Aura enregistrée';
  @override
  String proposedCategory(String clinicalLabel, String confidence) =>
      '$clinicalLabel (proposition, niveau de confiance\u00A0: $confidence)';
  @override
  String proposedCategoryWithDoubts(
          String clinicalLabel, String confidence, String conflicts) =>
      '$clinicalLabel (proposition, niveau de confiance\u00A0: $confidence). À clarifier\u00A0: $conflicts';
  @override
  String get yes => 'Oui';
  @override
  String get no => 'Non';
  @override
  String get statusDraft => 'Brouillon';
  @override
  String get statusCompleted => 'Complet';
  @override
  String get empty => '-';
  @override
  String pageFooter(int page, int pages) =>
      'Page $page sur $pages. $_disclaimer';
}
