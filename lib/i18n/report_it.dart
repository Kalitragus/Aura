/// Report PDF e testi di salute in italiano (lingua di riferimento).
library;

import 'package:intl/intl.dart';

import '../engine/pattern_analyzer.dart' show FactorAssociation;
import '../engine/therapy_timeline.dart' show DoseCounts;
import '../model/adherence.dart';
import '../model/care.dart' show DoseStatus;
import 'intl_format.dart';
import 'report_strings.dart';

/// Italiano (lingua di riferimento, testi verificati con MedGemma).
class ReportStringsIt extends ReportStrings {
  const ReportStringsIt();

  @override
  String get languageCode => 'it';

  String _plural(int n, {required String one, required String other}) =>
      Intl.plural(n, one: one, other: other, locale: 'it');

  String _pct(double share) =>
      NumberFormat.percentPattern(intlLocale('it')).format(share);

  @override
  String get notCauses =>
      'Associazioni osservate nei tuoi dati, non cause. Parlane col medico.';

  @override
  String get notCausesDoctor =>
      'Associazioni osservate nei dati registrati dal paziente, non cause.';

  @override
  String get ilaeDisclaimer =>
      'Le categorie cliniche (ILAE 2017) sono una proposta automatica '
      'derivata dalle descrizioni del paziente o del testimone, da confermare '
      'col medico. Non è una diagnosi.';

  @override
  String get shortDisclaimer =>
      'Proposta automatica, da confermare col medico. Non è una diagnosi.';

  @override
  String get smallSampleNote =>
      'Con pochi giorni registrati le percentuali possono cambiare molto da '
      'un mese all\'altro.';

  @override
  String doseStatus(DoseStatus s) => switch (s) {
        DoseStatus.taken => 'Presa',
        DoseStatus.late => 'Presa in ritardo',
        DoseStatus.skipped => 'Non presa',
      };

  @override
  String association(FactorAssociation a) {
    final on = a.eventDaysWithFactor;
    final n = a.eventDays;
    final off = a.otherDaysWithFactor;
    final m = a.otherDays;
    final p1 = _pct(a.shareOnEventDays);
    final p2 = _pct(a.shareOnOtherDays);
    return 'Nei giorni con episodi $p1 ($on su $n giorni) vs altri giorni '
        '$p2 ($off su $m giorni).';
  }

  @override
  String missedDoseBeforeEvents(int count) => _plural(
        count,
        one: 'Episodi con una dose non presa o presa in ritardo nelle 24 ore '
            'prima: 1. È un\'osservazione da portare al medico, non una '
            'spiegazione.',
        other: 'Episodi con una dose non presa o presa in ritardo nelle 24 '
            'ore prima: $count. È un\'osservazione da portare al medico, non '
            'una spiegazione.',
      );

  @override
  String get timelineHeading => 'Episodi e dosi dei farmaci';
  @override
  String timelineMissedLine({required bool weekly}) => weekly
      ? 'Dosi non prese o in ritardo, per settimana'
      : 'Dosi non prese o in ritardo, per giorno';
  @override
  String get timelineOpenDoses =>
      'Dosi non indicate: non si sa se sono state prese';
  @override
  String get timelineNote =>
      'Il grafico mette vicini gli episodi e le dosi segnate. È un\'osservazione da portare al medico: non spiega le crisi e non le prevede.';
  @override
  String get timelineNoDoses =>
      'Nessuna dose prevista o segnata nel periodo. Se aggiungi i farmaci con i loro orari, qui compaiono anche le dosi.';
  @override
  String timelineSummary(
          String from, String to, int seizures, int auras, DoseCounts doses) =>
      'Dal $from al $to. Crisi: $seizures. Aure: $auras. Dosi prese: ${doses.taken}. In ritardo: ${doses.late}. Non prese: ${doses.skipped}. Non indicate: ${doses.open}.';
  @override
  String get episodeDosesHeading => 'Dosi nelle 24 ore prima di ogni episodio';
  @override
  String episodeDoses(String when, String kind, DoseCounts doses) => doses
              .total ==
          0
      ? '$when, $kind. Nessuna dose prevista o segnata.'
      : '$when, $kind. Prese: ${doses.taken}. In ritardo: ${doses.late}. Non prese: ${doses.skipped}. Non indicate: ${doses.open}.';
  @override
  String get showAllEpisodes => 'Mostra tutti gli episodi';
  @override
  String episodesMissingForCharts(int count) =>
      'Episodi che mancano per vedere gli altri grafici: $count.';

  @override
  String interval(Duration d) {
    if (d.inDays >= 2) {
      final n = d.inDays;
      return _plural(n, one: '1 giorno', other: '$n giorni');
    }
    if (d.inHours >= 1) {
      final n = d.inHours;
      return _plural(n, one: '1 ora', other: '$n ore');
    }
    final n = d.inMinutes;
    return _plural(n, one: '1 minuto', other: '$n minuti');
  }

  @override
  String adherence(AdherenceSummary a) {
    if (a.total == 0) return 'Nessuna assunzione registrata nel periodo.';
    final t = a.taken, l = a.late, s = a.skipped, n = a.total;
    return 'Prese: $t. In ritardo: $l. Non prese: $s. Totale registrate: $n. '
        'Le dosi non registrate non sono conteggiate.';
  }

  @override
  String joinList(Iterable<String> items) => items.join('; ');

  @override
  String timedDuration(Duration d) {
    final m = d.inMinutes;
    final s = d.inSeconds % 60;
    if (m == 0) return 'Cronometrata: $s s';
    if (s == 0) return 'Cronometrata: $m min';
    return 'Cronometrata: $m min $s s';
  }

  @override
  String get title => 'Diario eventi epilettici - Report';
  @override
  String generatedOn(String dateTime, String period) =>
      'Generato il $dateTime. Periodo: $period.';
  @override
  String get periodWholeDiary => 'tutto il diario';
  @override
  String periodWholeDiarySince(String date) => 'tutto il diario, dal $date';
  @override
  String periodRange(String from, String to) => 'dal $from al $to';

  @override
  String get statSeizures => 'Crisi nel periodo';
  @override
  String get statAuras => 'Aure nel periodo';
  @override
  String get statWitnessed => 'Registrati da un testimone';
  @override
  String get statDrafts => 'Da completare';

  @override
  String get therapyHeading => 'Terapia attuale (come inserita dal paziente)';
  @override
  String get therapyNone => 'Nessun farmaco inserito nell\'app.';
  @override
  String get colMedication => 'Farmaco';
  @override
  String get colDose => 'Dose';
  @override
  String get colTimes => 'Orari';
  @override
  String get colStatus => 'Stato';
  @override
  String get medActive => 'In terapia';
  @override
  String get medSuspended => 'Sospeso';

  @override
  String get adherenceHeading => 'Assunzioni registrate nel periodo';

  @override
  String get patternsHeading => 'Riepilogo dell\'andamento';
  @override
  String get patternsUnavailable => 'Riepilogo non disponibile.';
  @override
  String patternsNotEnough(int seizures, int auras) =>
      'Dati non ancora sufficienti per descrivere un andamento nel periodo. '
      'Crisi registrate: $seizures. Aure registrate: $auras.';
  @override
  String get patternsIntro =>
      'Statistiche descrittive dei dati registrati: non predicono crisi '
      'future e non indicano cause.';
  @override
  String medianInterval(String interval) =>
      'Intervallo mediano fra crisi consecutive (aure escluse): $interval.';
  @override
  String get medianIntervalNone =>
      'Intervallo mediano fra crisi consecutive: non calcolabile (servono '
      'almeno 2 crisi).';
  @override
  String seizuresByDayPart(String distribution) =>
      'Crisi per fascia oraria: $distribution.';
  @override
  String aurasByDayPart(String distribution) =>
      'Aure per fascia oraria: $distribution.';
  @override
  String seizuresByWeekday(String distribution) =>
      'Crisi per giorno della settimana: $distribution.';
  @override
  String get factorsHeading =>
      'Fattori del check-in mattutino (giorni con episodi vs altri giorni, '
      'entrambi con check-in):';
  @override
  String factorLine(String factor, String sentence) => '$factor: $sentence';
  @override
  String get eventContextHeading => 'Circostanze annotate negli episodi';
  @override
  String eventContextItem(String factor, int count) => _plural(
        count,
        one: '$factor: in 1 episodio',
        other: '$factor: in $count episodi',
      );
  @override
  String get eventContextNote =>
      'Conteggio di quante volte ogni circostanza è stata annotata negli '
      'episodi. Non è un confronto con gli altri giorni e non indica cause.';
  @override
  String get associationsNotEnough =>
      'Non ci sono ancora abbastanza check-in per confrontare i giorni con '
      'episodi e gli altri giorni (servono almeno 5 giorni con check-in per '
      'parte).';
  @override
  String dayPart(String key) => switch (key) {
        'notte' => 'notte (0-6)',
        'mattina' => 'mattina (6-12)',
        'pomeriggio' => 'pomeriggio (12-18)',
        'sera' => 'sera (18-24)',
        _ => key,
      };
  @override
  String distributionItem(String label, int count) => '$label: $count';

  @override
  String get eventsHeading => 'Eventi';
  @override
  String get eventsNone => 'Nessun evento registrato nel periodo.';
  @override
  String get narrativesHeading => 'Racconto degli episodi';
  @override
  String get narrativesNote =>
      'Frasi composte automaticamente dalle risposte registrate, senza '
      'interpretazioni: descrivono cosa è stato segnato, non una diagnosi.';
  @override
  List<String> get eventColumns => const [
        'Data / ora',
        'Tipo',
        'Categoria proposta',
        'Testimone',
        'Fattori di contesto',
        'Stato d\'animo',
        'Farmaci',
        'Dosi non prese',
        'Durata',
        'Confusione',
        'Sintomi descritti',
        'Note',
        'Stato',
      ];
  @override
  String get kindSeizure => 'Crisi';
  @override
  String get kindAura => 'Aura';
  @override
  String get auraDraft => 'Aura da completare';
  @override
  String get auraRecorded => 'Aura registrata';
  @override
  String proposedCategory(String clinicalLabel, String confidence) =>
      '$clinicalLabel (proposta, confidenza $confidence)';
  @override
  String proposedCategoryWithDoubts(
          String clinicalLabel, String confidence, String conflicts) =>
      '$clinicalLabel (proposta, confidenza $confidence). Da chiarire: '
      '$conflicts';
  @override
  String get yes => 'Sì';
  @override
  String get no => 'No';
  @override
  String get statusDraft => 'Bozza';
  @override
  String get statusCompleted => 'Completo';
  @override
  String get empty => '-';
  @override
  String pageFooter(int page, int pages) =>
      'Pagina $page di $pages. Proposta automatica, da confermare col '
      'medico. Non è una diagnosi.';
}
