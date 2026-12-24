import 'dart:typed_data';

import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../data/descriptor_catalog.dart';
import '../engine/event_narrator.dart';
import '../engine/pattern_analyzer.dart';
import '../engine/seizure_classifier.dart';
import '../i18n/domain_strings.dart';
import '../i18n/intl_format.dart';
import '../i18n/report_strings.dart';
import '../model/adherence.dart';
import '../model/care.dart';
import '../model/seizure_event.dart';
import 'pdf_fonts.dart';

// Testi, formati e conteggi stanno in lib/i18n e lib/model (Dart puro); si
// riesportano qui perché UI e test li importano da questo file.
export '../i18n/intl_format.dart';
export '../i18n/report_it.dart';
export '../i18n/report_strings.dart';
export '../model/adherence.dart';
export 'pdf_fonts.dart';

/// Circostanze annotate negli episodi, dalla più frequente (a parità, per
/// chiave): stesso ordine in Andamento e nel PDF.
List<MapEntry<String, int>> sortedEventContext(Map<String, int> counts) =>
    counts.entries.toList()
      ..sort((a, b) {
        final c = b.value.compareTo(a.value);
        return c != 0 ? c : a.key.compareTo(b.key);
      });

/// Etichette dei fattori di contesto nella lingua [languageCode] (default
/// italiano, cioè le etichette del catalogo).
List<String> contextLabelList(Iterable<String> keys,
    [String languageCode = 'it']) {
  final d = domainStringsFor(languageCode);
  return [for (final k in keys) d.contextLabel(k)];
}

// ===========================================================================
// PDF
// ===========================================================================

/// Costruisce il PDF del diario da inviare al medico, nella lingua
/// [languageCode] (indipendente da quella dell'app: es. app in arabo, medico
/// italiano).
///
/// Contiene: intestazione col periodo, disclaimer, riepilogo, terapia attuale,
/// assunzioni del periodo, riepilogo dell'andamento (con la frase "non
/// cause"), tabella cronologica degli eventi (categoria proposta, testimone,
/// fattori di contesto, stato d'animo, sintomi, note) e di nuovo il
/// disclaimer.
///
/// [from]/[to] limitano eventi e assunzioni (null = nessun limite).
///
/// Lingua: [languageCode] passa da [resolveReportLanguage] (codice
/// sconosciuto → italiano). Testi del report da [reportStringsFor],
/// etichette di descrittori/fattori, categoria ILAE, confidenza e conflitti
/// da `domainStringsFor`, racconto da [narrativeStringsFor]: tutti nella
/// lingua del report.
///
/// Font: senza [font] si usano i font standard del PDF (solo Latin-1, i
/// caratteri fuori vengono sostituiti da [pdfSafe]). Per le lingue che ne
/// hanno bisogno ([pdfNeedsUnicodeFonts]: arabo, ucraino, francese,
/// spagnolo) i font Noto
/// vengono caricati dagli asset con [loadPdfFonts] se non sono passati:
/// mai font scaricati a runtime.
Future<Uint8List> buildReportPdf(
  List<SeizureEvent> events, {
  List<Medication> medications = const [],
  List<DoseLog> doseLogs = const [],
  PatternReport? patterns,
  DateTime? from,
  DateTime? to,
  String languageCode = 'it',
  pw.Font? font,
  pw.Font? boldFont,
  List<pw.Font> fontFallback = const [],
}) async {
  final lang = resolveReportLanguage(languageCode);
  // Anche un report in italiano può contenere note in arabo, cirillico o con
  // «œ»: coi font standard quei caratteri sparirebbero in silenzio.
  final freeText = [
    for (final e in events) e.note ?? '',
    for (final m in medications) ...[m.name, m.doseLabel],
  ];
  if (font == null &&
      (pdfNeedsUnicodeFonts(lang) || freeText.any(pdfSafeLosesText))) {
    final f = await loadPdfFonts(lang);
    font = f.base;
    boldFont ??= f.bold;
    if (fontFallback.isEmpty) fontFallback = f.fallback;
  }
  final s = reportStringsFor(lang);
  final ds = domainStringsFor(lang);
  final loc = s.languageCode;
  const classifier = SeizureClassifier();
  final standardFonts = font == null;
  String safe(String v) => standardFonts ? pdfSafe(v) : v;
  final direction = s.isRtl ? pw.TextDirection.rtl : pw.TextDirection.ltr;

  final doc = pw.Document(
    theme: standardFonts
        ? null
        : pw.ThemeData.withFont(
            base: font,
            bold: boldFont ?? font,
            fontFallback: fontFallback,
          ),
  );

  bool inPeriod(DateTime t) =>
      (from == null || !t.isBefore(from)) && (to == null || !t.isAfter(to));

  // Ordine cronologico crescente per la lettura del medico.
  final sorted = events.where((e) => inPeriod(e.startedAt)).toList()
    ..sort((a, b) => a.startedAt.compareTo(b.startedAt));

  String familyLabels(SeizureEvent e, String family) {
    final labels = _labelsForFamily(e, family, ds);
    return labels.isEmpty ? s.empty : s.joinList(labels);
  }

  final narrator = EventNarrator(narrativeStringsFor(lang));
  // Testo libero in arabo dentro un report da sinistra a destra: serve la
  // direzione giusta, e il font arabo come base (non come ripiego), altrimenti
  // le lettere escono staccate.
  Object cell(String v) => !standardFonts && !s.isRtl && _hasArabic(v)
      ? pw.Text(v,
          style: pw.TextStyle(
            fontSize: 8,
            font: fontFallback.firstOrNull,
            fontFallback: [if (font != null) font],
          ),
          textDirection: pw.TextDirection.rtl)
      : safe(v);
  // Il pacchetto pdf dispone sempre le colonne da sinistra: in arabo la prima
  // (data, farmaco) deve stare a destra.
  List<T> columns<T>(Iterable<T> v) =>
      s.isRtl ? v.toList().reversed.toList() : v.toList();
  final rows = <List<Object>>[];
  for (final e in sorted) {
    final r = classifier.classify(e.descriptorKeys);
    final String category;
    if (e.kind == EventKind.aura) {
      category = e.isDraft ? s.auraDraft : s.auraRecorded;
    } else if (r.confidence <= 0) {
      category = s.empty;
    } else if (r.conflictCodes.isEmpty) {
      category = s.proposedCategory(
          ds.clinicalLabel(r.primary), ds.confidenceLabel(r.level));
    } else {
      category = s.proposedCategoryWithDoubts(
          ds.clinicalLabel(r.primary),
          ds.confidenceLabel(r.level),
          r.conflictCodes.map(ds.conflict).join(' '));
    }
    final timed = e.duration;
    final durationParts = [
      if (timed != null) s.timedDuration(timed),
      if (timed == null && e.durationBand != null)
        ds.seizureDurationLabel(e.durationBand!),
      ..._labelsForFamily(e, 'Durata aura', ds),
    ];
    final clinical = _clinicalLabels(e, ds);
    final note = e.note?.trim() ?? '';
    rows.add([
      formatDateTime(e.startedAt, loc),
      e.kind == EventKind.aura ? s.kindAura : s.kindSeizure,
      category,
      e.reporter == Reporter.witness ? s.yes : s.no,
      e.contextKeys.isEmpty
          ? s.empty
          : s.joinList([
              for (final k in e.contextKeys)
                ds.contextLabel(k, witness: e.reporter == Reporter.witness)
            ]),
      familyLabels(e, "Stato d'animo"),
      familyLabels(e, 'Farmaci'),
      familyLabels(e, 'Dosi saltate'),
      durationParts.isEmpty ? s.empty : s.joinList(durationParts),
      familyLabels(e, 'Confusione'),
      clinical.isEmpty ? s.empty : s.joinList(clinical),
      note.isEmpty ? s.empty : note,
      e.isDraft ? s.statusDraft : s.statusCompleted,
    ].map(cell).toList());
  }

  final now = DateTime.now();
  final seizures = sorted.where((e) => e.kind == EventKind.seizure).length;
  final auras = sorted.length - seizures;
  final witnessed = sorted.where((e) => e.reporter == Reporter.witness).length;
  final adherence = AdherenceSummary.of(doseLogs, from: from, to: to);
  final periodLabel = from != null
      ? s.periodRange(formatDate(from, loc), formatDate(to ?? now, loc))
      : (sorted.isEmpty
          ? s.periodWholeDiary
          : s.periodWholeDiarySince(formatDate(sorted.first.startedAt, loc)));
  final numbers = NumberFormat.decimalPattern(intlLocale(loc));

  pw.Widget text(String v,
          {double size = 10, bool bold = false, PdfColor? color}) =>
      pw.Text(
        safe(v),
        style: pw.TextStyle(
          fontSize: size,
          fontWeight: bold ? pw.FontWeight.bold : null,
          color: color,
        ),
      );

  pw.Widget heading(String v) => pw.Padding(
        padding: const pw.EdgeInsetsDirectional.only(top: 14, bottom: 6),
        child: text(v, size: 13, bold: true),
      );

  pw.Widget bullet(String v) => pw.Padding(
        padding: const pw.EdgeInsetsDirectional.only(start: 8, top: 2),
        child: pw.Row(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Container(
              width: 4,
              height: 4,
              margin: const pw.EdgeInsetsDirectional.only(top: 4, end: 6),
              decoration: const pw.BoxDecoration(
                  color: PdfColors.grey800, shape: pw.BoxShape.circle),
            ),
            pw.Expanded(child: text(v)),
          ],
        ),
      );

  pw.Widget disclaimerBox() => pw.Container(
        padding: const pw.EdgeInsets.all(10),
        decoration: pw.BoxDecoration(
          color: PdfColors.amber50,
          border: pw.Border.all(color: PdfColors.amber),
          borderRadius: pw.BorderRadius.circular(6),
        ),
        child: text(s.ilaeDisclaimer, size: 9, bold: true),
      );

  pw.Widget stat(String label, int value) => pw.Expanded(
        child: pw.Container(
          margin: const pw.EdgeInsetsDirectional.only(end: 8),
          padding: const pw.EdgeInsets.all(10),
          decoration: pw.BoxDecoration(
            color: PdfColors.grey100,
            borderRadius: pw.BorderRadius.circular(6),
          ),
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              text(numbers.format(value), size: 16, bold: true),
              text(label, size: 9),
            ],
          ),
        ),
      );

  List<pw.Widget> patternSection() {
    final p = patterns;
    if (p == null) return [text(s.patternsUnavailable)];
    if (!p.enoughData) {
      return [text(s.patternsNotEnough(p.seizureCount, p.auraCount))];
    }
    String dayParts(Map<String, int> m) => s.joinList([
          for (final k in PatternAnalyzer.dayParts)
            s.distributionItem(s.dayPart(k), m[k] ?? 0),
        ]);
    // Nomi dei giorni dal locale: 2 gennaio 2023 era un lunedì.
    final weekdayFormat = DateFormat.E(intlLocale(loc));
    String weekdays(Map<int, int> m) => s.joinList([
          for (var d = 1; d <= 7; d++)
            s.distributionItem(
                weekdayFormat.format(DateTime(2023, 1, 1 + d)), m[d] ?? 0),
        ]);
    final median = p.medianInterval;
    return [
      text(s.patternsIntro),
      pw.SizedBox(height: 4),
      bullet(median == null
          ? s.medianIntervalNone
          : s.medianInterval(s.interval(median))),
      bullet(s.seizuresByDayPart(dayParts(p.perDayPart))),
      if (p.auraCount > 0) bullet(s.aurasByDayPart(dayParts(p.auraPerDayPart))),
      bullet(s.seizuresByWeekday(weekdays(p.perWeekday))),
      if (p.missedDoseBeforeEventCount > 0)
        bullet(s.missedDoseBeforeEvents(p.missedDoseBeforeEventCount)),
      if (p.associations.isNotEmpty) ...[
        pw.SizedBox(height: 6),
        text(s.factorsHeading, bold: true),
        for (final a in p.associations)
          bullet(s.factorLine(
              contextLabelList([a.factorKey], lang).first, s.association(a))),
        text(s.smallSampleNote, size: 9),
      ],
      if (p.eventContextCounts.isNotEmpty) ...[
        pw.SizedBox(height: 6),
        text(s.eventContextHeading, bold: true),
        for (final e in sortedEventContext(p.eventContextCounts))
          bullet(s.eventContextItem(
              contextLabelList([e.key], lang).first, e.value)),
        text(s.eventContextNote, size: 9),
      ],
      pw.SizedBox(height: 4),
      text(s.notCausesDoctor, bold: true),
    ];
  }

  const cellAlign = pw.AlignmentDirectional.topStart;

  doc.addPage(
    pw.MultiPage(
      pageFormat: PdfPageFormat.a4.landscape,
      margin: const pw.EdgeInsets.all(28),
      textDirection: direction,
      footer: (context) => pw.Align(
        alignment: pw.AlignmentDirectional.centerEnd,
        child:
            text(s.pageFooter(context.pageNumber, context.pagesCount), size: 8),
      ),
      build: (context) => [
        pw.Header(
          level: 0,
          // A tutta larghezza: in arabo il titolo parte da destra.
          child: pw.SizedBox(
            width: double.infinity,
            child: text(s.title, size: 20, bold: true),
          ),
        ),
        text(s.generatedOn(formatDateTime(now, loc), periodLabel),
            color: PdfColors.grey700),
        pw.SizedBox(height: 8),
        disclaimerBox(),
        pw.SizedBox(height: 12),
        pw.Row(
          children: [
            stat(s.statSeizures, seizures),
            stat(s.statAuras, auras),
            stat(s.statWitnessed, witnessed),
            stat(s.statDrafts, sorted.where((e) => e.isDraft).length),
          ],
        ),

        // ---------------------------------------------------- terapia
        heading(s.therapyHeading),
        if (medications.isEmpty)
          text(s.therapyNone)
        else
          pw.TableHelper.fromTextArray(
            context: context,
            headers: columns([
              s.colMedication,
              s.colDose,
              s.colTimes,
              s.colStatus
            ].map(safe)),
            data: [
              for (final m in medications)
                columns([
                  m.name,
                  m.doseLabel.trim().isEmpty ? s.empty : m.doseLabel.trim(),
                  m.times.isEmpty
                      ? s.empty
                      : s.joinList(_sortedTimes(m.times)
                          .map((t) => formatDayTime(t, loc))),
                  m.active ? s.medActive : s.medSuspended,
                ].map(cell)),
            ],
            headerStyle:
                const pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 9),
            cellStyle: const pw.TextStyle(fontSize: 9),
            headerDecoration: const pw.BoxDecoration(color: PdfColors.grey300),
            cellAlignment: cellAlign,
            headerAlignment: cellAlign,
            tableDirection: direction,
            headerDirection: direction,
          ),
        heading(s.adherenceHeading),
        text(s.adherence(adherence)),

        // ---------------------------------------------------- andamento
        heading(s.patternsHeading),
        ...patternSection(),

        // ---------------------------------------------------- eventi
        heading(s.eventsHeading),
        if (rows.isEmpty)
          text(s.eventsNone)
        else
          pw.TableHelper.fromTextArray(
            context: context,
            headers: columns(s.eventColumns.map(safe)),
            data: rows.map(columns).toList(),
            headerStyle:
                const pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 8),
            cellStyle: const pw.TextStyle(fontSize: 8),
            headerDecoration: const pw.BoxDecoration(color: PdfColors.grey300),
            cellAlignment: cellAlign,
            headerAlignment: cellAlign,
            tableDirection: direction,
            headerDirection: direction,
            columnWidths: columns(_eventColumnWidths(lang)).asMap(),
          ),

        // ------------------------------------------- racconto degli episodi
        if (sorted.isNotEmpty) ...[
          heading(s.narrativesHeading),
          text(s.narrativesNote, size: 9, color: PdfColors.grey700),
          pw.SizedBox(height: 6),
          for (final e in sorted)
            pw.Padding(
              padding: const pw.EdgeInsetsDirectional.only(bottom: 6),
              child: text(narrator.narrate(e).text),
            ),
        ],
        pw.SizedBox(height: 18),
        disclaimerBox(),
      ],
    ),
  );

  return doc.save();
}

/// Equivalenti Latin-1 usati da [pdfSafe].
const _latin1Fallback = {
  0x2014: '-', // trattino lungo
  0x2013: '-', // trattino medio
  0x2018: "'", 0x2019: "'", // apostrofi tipografici
  0x201C: '"', 0x201D: '"', // virgolette tipografiche
  0x2026: '...', // puntini
  0x2022: '-', // pallino
  0x2264: '<=', 0x2265: '>=',
  0x2192: '->',
  0x00A0: ' ',
  0x202F: ' ', // spazio stretto (separatori intl)
};

/// I font standard del PDF coprono solo Latin-1: i caratteri fuori (trattini
/// lunghi, apostrofi tipografici, emoji delle note) sparirebbero in silenzio.
/// Li sostituiamo con equivalenti leggibili. Non serve con font Unicode.
String pdfSafe(String s) {
  final out = StringBuffer();
  for (final r in s.runes) {
    if (r <= 0xFF && r != 0xA0) {
      out.writeCharCode(r);
    } else {
      out.write(_latin1Fallback[r] ?? '');
    }
  }
  return out.toString();
}

/// Vero se [pdfSafe] perderebbe lettere di [s] (altri alfabeti, «œ»…). Emoji e
/// simboli non contano: non li ha nemmeno il font Noto Sans.
bool pdfSafeLosesText(String s) => s.runes.any((r) =>
    r > 0xFF &&
    !_latin1Fallback.containsKey(r) &&
    (r < 0x2000 || (r >= 0xFB50 && r <= 0xFEFC)));

/// Larghezze della tabella eventi, nell'ordine di `eventColumns`. Scelte perché
/// le parole lunghe («Chronométrée», «Medicamentos», «Неприйняті») non si
/// spezzino.
List<pw.TableColumnWidth> _eventColumnWidths(String lang) => [
      for (final w in lang == 'uk'
          ? const [
              1.05, 0.8, 1.6, 0.95, 1.35, 1.2, 1.15, //
              1.25, 1.4, 1.45, 1.5, 1.05, 1.15,
            ]
          : const [
              1.05, 0.75, 1.8, 1.02, 1.3, 1.05, 1.35, //
              0.9, 1.35, 1.15, 1.65, 1.25, 0.9,
            ])
        pw.FlexColumnWidth(w),
    ];

bool _hasArabic(String v) => v.runes
    .any((r) => (r >= 0x600 && r <= 0x6FF) || (r >= 0x750 && r <= 0x77F));

List<DayTime> _sortedTimes(List<DayTime> times) => [...times]
  ..sort((a, b) => (a.hour * 60 + a.minute).compareTo(b.hour * 60 + b.minute));

List<String> _labelsForFamily(
        SeizureEvent e, String family, DomainStrings ds) =>
    [
      for (final k in e.descriptorKeys)
        if (descriptorByKey[k] case final d? when d.family == family)
          ds.descriptorLabel(d.key, witness: e.reporter == Reporter.witness),
    ];

/// Descrittori clinici: tutti tranne le famiglie di contesto con colonna
/// dedicata (stato d'animo, farmaci, dosi, durata aura, confusione).
List<String> _clinicalLabels(SeizureEvent e, DomainStrings ds) => [
      for (final k in e.descriptorKeys)
        if (descriptorByKey[k] case final d?
            when !_contextFamilies.contains(d.family))
          ds.descriptorLabel(d.key, witness: e.reporter == Reporter.witness),
    ];

const _contextFamilies = {
  "Stato d'animo",
  'Farmaci',
  'Dosi saltate',
  'Durata aura',
  'Confusione',
};
