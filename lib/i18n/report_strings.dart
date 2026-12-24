/// Testi del report PDF e testi di salute condivisi con la UI (Andamento,
/// Farmaci, Report): un solo punto per lingua. Dart puro.
library;

import '../engine/pattern_analyzer.dart' show FactorAssociation;
import '../engine/therapy_timeline.dart' show DoseCounts;
import '../model/adherence.dart';
import '../model/care.dart' show DoseStatus;
import 'report_ar.dart';
import 'report_en.dart';
import 'report_es.dart';
import 'report_fr.dart';
import 'report_uk.dart';
import 'report_it.dart';

// ===========================================================================
// Testi del report e testi di salute condivisi con la UI (Andamento, Farmaci,
// Report): UN SOLO PUNTO per lingua. Ogni stringa è una frase intera con
// segnaposto; i plurali passano da `Intl.plural`; date e numeri da `intl`
// col locale della lingua scelta. La traduzione aggiungerà una sottoclasse
// per lingua (en, ar, uk, fr, es) e la registrerà in [reportStringsFor].
// ===========================================================================

/// Testi di salute e del report in una lingua.
abstract class ReportStrings {
  const ReportStrings();

  /// Codice lingua (es. 'it', 'ar').
  String get languageCode;

  /// Lingua scritta da destra a sinistra (arabo).
  bool get isRtl => false;

  // ------------------------------------------------- testi condivisi con UI

  /// Frase fissa per l'utente: descrizione, mai causalità né predizione.
  String get notCauses;

  /// Variante per il medico (terza persona), nel PDF.
  String get notCausesDoctor;

  /// Disclaimer non violabile sulla categoria ILAE.
  String get ilaeDisclaimer;

  /// Versione breve.
  String get shortDisclaimer;

  String get smallSampleNote;

  /// Etichette neutre, mai colpevolizzanti.
  String doseStatus(DoseStatus s);

  /// "Nei giorni con episodi X% (a su n giorni) vs altri giorni Y% (…)".
  String association(FactorAssociation a);

  String missedDoseBeforeEvents(int count);

  // Episodi e dosi sullo stesso calendario (vedi TherapyTimeline). Conteggi,
  // mai una stima della probabilità di una crisi.
  String get timelineHeading;
  String timelineMissedLine({required bool weekly});
  String get timelineOpenDoses;
  String get timelineNote;
  String get timelineNoDoses;

  /// Il grafico in parole, per lo screen reader.
  String timelineSummary(
      String from, String to, int seizures, int auras, DoseCounts doses);
  String get episodeDosesHeading;
  String episodeDoses(String when, String kind, DoseCounts doses);
  String get showAllEpisodes;

  /// Quanti episodi servono ancora per vedere gli altri grafici.
  String episodesMissingForCharts(int count);

  /// Intervallo leggibile (giorni, ore o minuti).
  String interval(Duration d);

  /// Riepilogo delle assunzioni registrate nel periodo.
  String adherence(AdherenceSummary a);

  /// Unisce un elenco con il separatore della lingua.
  String joinList(Iterable<String> items);

  /// Durata cronometrata (minuti e secondi).
  String timedDuration(Duration d);

  // ----------------------------------------------------------------- PDF

  String get title;
  String generatedOn(String dateTime, String period);
  String get periodWholeDiary;
  String periodWholeDiarySince(String date);
  String periodRange(String from, String to);

  String get statSeizures;
  String get statAuras;
  String get statWitnessed;
  String get statDrafts;

  String get therapyHeading;
  String get therapyNone;
  String get colMedication;
  String get colDose;
  String get colTimes;
  String get colStatus;
  String get medActive;
  String get medSuspended;

  String get adherenceHeading;

  String get patternsHeading;
  String get patternsUnavailable;
  String patternsNotEnough(int seizures, int auras);
  String get patternsIntro;
  String medianInterval(String interval);
  String get medianIntervalNone;
  String seizuresByDayPart(String distribution);
  String aurasByDayPart(String distribution);
  String seizuresByWeekday(String distribution);
  String get factorsHeading;
  String factorLine(String factor, String sentence);

  /// Titolo neutro delle circostanze annotate negli episodi ("Cosa c'era
  /// prima?"): conteggio semplice, non confrontato con altri giorni.
  String get eventContextHeading;

  /// "Sonno scarso: in 3 episodi".
  String eventContextItem(String factor, int count);

  /// Nota sotto il conteggio: non è un confronto e non indica cause.
  String get eventContextNote;

  /// Pochi check-in per il confronto (UI Andamento).
  String get associationsNotEnough;

  /// Fascia oraria ('notte', 'mattina', 'pomeriggio', 'sera') con orari.
  String dayPart(String key);

  /// "nome: valore" per le distribuzioni.
  String distributionItem(String label, int count);

  String get eventsHeading;
  String get eventsNone;

  /// Sezione "racconto degli episodi" (composto dalle scelte, senza modello).
  String get narrativesHeading;
  String get narrativesNote;
  List<String> get eventColumns;
  String get kindSeizure;
  String get kindAura;
  String get auraDraft;
  String get auraRecorded;
  String proposedCategory(String clinicalLabel, String confidence);
  String proposedCategoryWithDoubts(
      String clinicalLabel, String confidence, String conflicts);
  String get yes;
  String get no;
  String get statusDraft;
  String get statusCompleted;
  String get empty;
  String pageFooter(int page, int pages);
}

/// Lingue in cui si può generare il PDF (docs/RIFACIMENTO.md §8): le stesse
/// dell'app.
const List<String> reportLanguageCodes = ['it', 'en', 'ar', 'uk', 'fr', 'es'];

/// Lingua effettiva del PDF: [languageCode] se è fra [reportLanguageCodes],
/// altrimenti l'italiano (es. 'xx' → 'it').
String resolveReportLanguage(String? languageCode) =>
    reportLanguageCodes.contains(languageCode) ? languageCode! : 'it';

/// Lingue disponibili per il PDF (codice → nome nella lingua stessa). La
/// traduzione aggiungerà le voci insieme alle sottoclassi di [ReportStrings].
const Map<String, String> reportLanguages = {
  'it': 'Italiano',
  'en': 'English',
  'ar': 'العربية',
  'uk': 'Українська',
  'fr': 'Français',
  'es': 'Español',
};

/// Restituisce i testi nella lingua richiesta; italiano se non disponibile.
ReportStrings reportStringsFor(String languageCode) =>
    switch (resolveReportLanguage(languageCode)) {
      'ar' => const ReportStringsAr(),
      'en' => const ReportStringsEn(),
      'uk' => const ReportStringsUk(),
      'fr' => const ReportStringsFr(),
      'es' => const ReportStringsEs(),
      _ => const ReportStringsIt(),
    };
