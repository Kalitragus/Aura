import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show DateFormat, NumberFormat;
import 'package:printing/printing.dart';

import '../data/care_repository.dart';
import '../data/descriptor_catalog.dart';
import '../data/event_repository.dart';
import '../data/settings_repository.dart';
import '../engine/pattern_analyzer.dart';
import '../engine/therapy_timeline.dart';
import '../engine/seizure_classifier.dart';
import '../i18n/domain_strings.dart';
import '../model/seizure_event.dart';
import '../services/report_pdf.dart';
import '../services/shared_pdf_cleanup.dart';
import 'capture_flow_screen.dart';
import 'dialogs.dart';
import 'l10n.dart';
import 'widgets/pictogram.dart';
import 'settings_screen.dart' show effectiveReportLanguage, reportLanguageNames;
import 'widgets/therapy_timeline_view.dart';

/// Elenco cronologico leggibile pensato per il medico: ogni evento con la
/// data a inizio riga e, accanto, categoria proposta, chi l'ha registrato,
/// fattori di contesto, stato d'animo e sintomi descritti. In alto il
/// periodo, il riepilogo, terapia e assunzioni, l'andamento. Da qui si
/// esporta il PDF, che contiene le stesse sezioni, nella lingua del report
/// salvata nelle impostazioni (`reportLanguageCode`, indipendente da quella
/// dell'app: il medico in Italia legge italiano).
class ReportScreen extends StatefulWidget {
  const ReportScreen({super.key});

  @override
  State<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends State<ReportScreen> {
  /// Mesi del periodo; 0 = tutto il diario.
  int _months = 0;

  DateTime? get _from {
    if (_months == 0) return null;
    final now = DateTime.now();
    return DateTime(now.year, now.month - (_months - 1), 1);
  }

  PatternReport _patterns(DateTime? from, DateTime to) =>
      const PatternAnalyzer().analyze(
        events: eventRepository.events,
        checkIns: careRepository.checkIns,
        doseLogs: careRepository.doseLogs,
        from: from,
        to: to,
      );

  TherapyTimeline _timeline(DateTime? from, DateTime to) =>
      TherapyTimeline.build(
        events: eventRepository.events,
        medications: careRepository.medications,
        doseLogs: careRepository.doseLogs,
        from: from,
        to: to,
      );

  Future<void> _export(BuildContext context) async {
    final messenger = ScaffoldMessenger.of(context);
    final l = context.l10n;
    final from = _from;
    final to = DateTime.now();
    final events = eventRepository.events
        .where((e) => from == null || !e.startedAt.isBefore(from))
        .toList();
    if (events.isEmpty && careRepository.medications.isEmpty) {
      messenger.showSnackBar(
        SnackBar(content: Text(l.reportNothingToExport)),
      );
      return;
    }
    final language = effectiveReportLanguage(settingsRepository.settings);
    try {
      // Arabo, ucraino, francese e spagnolo escono dal Latin-1 dei font standard del PDF:
      // si usano i font Noto inclusi negli asset (mai scaricati).
      final fonts =
          pdfNeedsUnicodeFonts(language) ? await loadPdfFonts(language) : null;
      final bytes = await buildReportPdf(
        events,
        medications: careRepository.medications,
        doseLogs: careRepository.doseLogs,
        patterns: _patterns(from, to),
        timeline: _timeline(from, to),
        from: from,
        to: to,
        languageCode: language,
        font: fonts?.base,
        boldFont: fonts?.bold,
        fontFallback: fonts?.fallback ?? const [],
      );
      await Printing.sharePdf(bytes: bytes, filename: 'report_diario.pdf');
      // Il plugin lascia il PDF (dati sanitari in chiaro) nella cache: si
      // cancella al ritorno nell'app e comunque al prossimo avvio.
      SharedPdfCleanup.purgeOnNextResume();
    } catch (e) {
      debugPrint('Aura: PDF non creato (${e.runtimeType})');
      messenger.showSnackBar(SnackBar(content: Text(l.reportPdfFailed)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Scaffold(
      appBar: AppBar(
        title: Text(l.reportTitle),
        actions: [
          IconButton(
            tooltip: l.reportExportTooltip,
            iconSize: 28,
            icon: const Icon(Icons.ios_share),
            onPressed: () => _export(context),
          ),
        ],
      ),
      body: SafeArea(
        child: ListenableBuilder(
          listenable: Listenable.merge(
              [eventRepository, careRepository, settingsRepository]),
          builder: (context, _) {
            final from = _from;
            final now = DateTime.now();
            final events = eventRepository.events
                .where((e) => from == null || !e.startedAt.isBefore(from))
                .toList();
            final patterns = _patterns(from, now);
            return ListView(
              padding: const EdgeInsetsDirectional.only(bottom: 32),
              children: [
                Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(12, 8, 12, 0),
                  child: Semantics(
                    label: l.reportPeriodLabel,
                    child: SegmentedButton<int>(
                      showSelectedIcon: false,
                      style: SegmentedButton.styleFrom(
                          minimumSize: const Size(0, 52)),
                      segments: [
                        for (final m in const [3, 6, 12])
                          ButtonSegment(
                              value: m, label: Text(l.commonMonths(m))),
                        ButtonSegment(value: 0, label: Text(l.reportPeriodAll)),
                      ],
                      selected: {_months},
                      onSelectionChanged: (s) =>
                          setState(() => _months = s.first),
                    ),
                  ),
                ),
                const _Disclaimer(),
                _Summary(events: events),
                // Stessa impostazione di Impostazioni > Lingua del report.
                Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(16, 0, 16, 8),
                  child: DropdownButtonFormField<String>(
                    key: ValueKey(
                        effectiveReportLanguage(settingsRepository.settings)),
                    initialValue:
                        effectiveReportLanguage(settingsRepository.settings),
                    // Senza, a testo grande la voce scelta esce dal bordo.
                    isExpanded: true,
                    decoration: InputDecoration(
                      labelText: l.reportPdfLanguage,
                      border: const OutlineInputBorder(),
                    ),
                    items: [
                      for (final e in reportLanguageNames.entries)
                        DropdownMenuItem(value: e.key, child: Text(e.value)),
                    ],
                    onChanged: (v) {
                      if (v == null) return;
                      settingsRepository
                          .update((x) => x.reportLanguageCode = v);
                    },
                  ),
                ),
                _ExportButton(onPressed: () => _export(context)),
                _CareSummary(from: from, to: now),
                _PatternSummary(report: patterns),
                _TimelineSummary(timeline: _timeline(from, now)),
                const Divider(height: 24),
                if (events.isEmpty)
                  Padding(
                    padding: const EdgeInsetsDirectional.all(24),
                    child: Text(l.reportNoEvents, textAlign: TextAlign.center),
                  )
                else
                  for (final e in events) _ReportItem(event: e),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _ExportButton extends StatelessWidget {
  const _ExportButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(16, 0, 16, 8),
        child: FilledButton.icon(
          style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(56)),
          onPressed: onPressed,
          icon: const Icon(Icons.picture_as_pdf_outlined),
          label: Text(context.l10n.reportCreatePdf),
        ),
      );
}

class _Disclaimer extends StatelessWidget {
  const _Disclaimer();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      margin: const EdgeInsetsDirectional.fromSTEB(12, 12, 12, 0),
      padding: const EdgeInsetsDirectional.all(12),
      decoration: BoxDecoration(
        color: scheme.tertiaryContainer,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(Icons.info_outline, color: scheme.onTertiaryContainer),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              context.care.ilaeDisclaimer,
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(color: scheme.onTertiaryContainer),
            ),
          ),
        ],
      ),
    );
  }
}

/// Terapia attuale e assunzioni registrate nel periodo.
class _CareSummary extends StatelessWidget {
  const _CareSummary({required this.from, required this.to});

  final DateTime? from;
  final DateTime to;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final texts = context.care;
    final l = context.l10n;
    final locale = localeTagOf(context);
    final meds = careRepository.medications;
    final adherence =
        AdherenceSummary.of(careRepository.doseLogs, from: from, to: to);
    return _SectionCard(
      title: l.reportCareTitle,
      children: [
        if (meds.isEmpty)
          Text(l.reportNoMeds, style: t.bodyMedium)
        else
          for (final m in meds)
            Padding(
              padding: const EdgeInsetsDirectional.only(bottom: 6),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(m.name, style: t.titleSmall),
                  if (m.doseLabel.trim().isNotEmpty)
                    Text(l.reportDose(m.doseLabel.trim()), style: t.bodyMedium),
                  if (m.times.isNotEmpty)
                    Text(
                        l.reportTimes(texts.joinList(
                            m.times.map((x) => formatDayTime(x, locale)))),
                        style: t.bodyMedium),
                  Text(m.active ? l.reportMedActive : l.reportMedSuspended,
                      style: t.bodyMedium),
                ],
              ),
            ),
        const SizedBox(height: 6),
        Text(texts.adherence(adherence), style: t.bodyMedium),
      ],
    );
  }
}

class _PatternSummary extends StatelessWidget {
  const _PatternSummary({required this.report});

  final PatternReport report;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final texts = context.care;
    final domain = context.domain;
    final l = context.l10n;
    final median = report.medianInterval;
    return _SectionCard(
      title: l.reportPatternsTitle,
      children: [
        if (!report.enoughData)
          Text(l.reportPatternsNotEnough, style: t.bodyMedium)
        else ...[
          if (median != null)
            Text(texts.medianInterval(texts.interval(median)),
                style: t.bodyMedium),
          for (final a in report.associations)
            Padding(
              padding: const EdgeInsetsDirectional.only(top: 4),
              child: Text(
                texts.factorLine(
                    domain.contextLabel(a.factorKey), texts.association(a)),
                style: t.bodyMedium,
              ),
            ),
          if (report.missedDoseBeforeEventCount > 0)
            Padding(
              padding: const EdgeInsetsDirectional.only(top: 4),
              child: Text(
                  texts.missedDoseBeforeEvents(
                      report.missedDoseBeforeEventCount),
                  style: t.bodyMedium),
            ),
          if (report.eventContextCounts.isNotEmpty) ...[
            const SizedBox(height: 6),
            Text(texts.eventContextHeading,
                style: t.bodyMedium?.copyWith(fontWeight: FontWeight.w600)),
            for (final e in sortedEventContext(report.eventContextCounts))
              Text(texts.eventContextItem(domain.contextLabel(e.key), e.value),
                  style: t.bodyMedium),
            Text(texts.eventContextNote, style: t.bodySmall),
          ],
        ],
        const SizedBox(height: 6),
        Text(texts.notCauses,
            style: t.bodyMedium?.copyWith(fontWeight: FontWeight.w700)),
      ],
    );
  }
}

/// Episodi e dosi sullo stesso calendario: lo stesso grafico del PDF.
class _TimelineSummary extends StatelessWidget {
  const _TimelineSummary({required this.timeline});

  final TherapyTimeline timeline;

  @override
  Widget build(BuildContext context) {
    if (timeline.isEmpty) return const SizedBox.shrink();
    return _SectionCard(
      title: context.care.timelineHeading,
      children: [TherapyTimelineView(timeline: timeline)],
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Card(
        margin: const EdgeInsetsDirectional.fromSTEB(12, 8, 12, 0),
        child: Padding(
          padding: const EdgeInsetsDirectional.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Semantics(
                header: true,
                child:
                    Text(title, style: Theme.of(context).textTheme.titleMedium),
              ),
              const SizedBox(height: 6),
              ...children,
            ],
          ),
        ),
      );
}

/// Una riga dell'elenco: data a inizio riga, descrizione accanto, cestino in
/// fondo. In RTL la Row si specchia da sola.
class _ReportItem extends StatelessWidget {
  const _ReportItem({required this.event});

  final SeizureEvent event;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final texts = context.care;
    final domain = context.domain;
    final l = context.l10n;
    final locale = intlLocale(localeTagOf(context));
    final r = const SeizureClassifier().classify(event.descriptorKeys);
    final String category;
    // Come nel PDF: ogni proposta porta il "da confermare col medico" e le
    // eventuali contraddizioni da chiarire.
    final hasProposal = event.kind != EventKind.aura && r.confidence > 0;
    if (event.kind == EventKind.aura) {
      category = event.isDraft ? texts.auraDraft : texts.auraRecorded;
    } else if (hasProposal && r.conflictCodes.isEmpty) {
      category = texts.proposedCategory(
          domain.clinicalLabel(r.primary), domain.confidenceLabel(r.level));
    } else if (hasProposal) {
      category = texts.proposedCategoryWithDoubts(
          domain.clinicalLabel(r.primary),
          domain.confidenceLabel(r.level),
          r.conflictCodes.map(domain.conflict).join(' '));
    } else {
      category = event.isDraft ? l.reportDraft : l.reportInsufficient;
    }
    String family(String f) =>
        texts.joinList(_labelsForFamily(event, f, domain));
    final timed = event.duration;
    final durationParts = [
      if (timed != null) texts.timedDuration(timed),
      if (timed == null && event.durationBand != null)
        domain.seizureDurationLabel(event.durationBand!),
      ..._labelsForFamily(event, 'Durata aura', domain),
    ];
    final note = event.note?.trim() ?? '';
    final t = Theme.of(context).textTheme;

    return Card(
      margin:
          const EdgeInsetsDirectional.symmetric(horizontal: 12, vertical: 2),
      child: InkWell(
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => CaptureFlowScreen(
              event: event,
              startAtReview: !event.isDraft,
            ),
          ),
        ),
        child: Padding(
          padding: const EdgeInsetsDirectional.all(12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Colonna della data.
              SizedBox(
                width: 64,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(DateFormat.d(locale).format(event.startedAt),
                        style: t.headlineSmall
                            ?.copyWith(fontWeight: FontWeight.bold)),
                    Text(DateFormat.yMMM(locale).format(event.startedAt),
                        style: t.bodySmall),
                    Text(DateFormat.Hm(locale).format(event.startedAt),
                        style: t.bodySmall?.copyWith(color: scheme.outline)),
                  ],
                ),
              ),
              Container(
                width: 1,
                height: 52,
                color: scheme.outlineVariant,
                margin: const EdgeInsetsDirectional.only(end: 12),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(category,
                        style: t.titleSmall?.copyWith(color: scheme.primary)),
                    if (hasProposal)
                      Text(texts.shortDisclaimer,
                          style: t.bodySmall
                              ?.copyWith(fontStyle: FontStyle.italic)),
                    const SizedBox(height: 4),
                    _line(
                        context,
                        l.reportFieldReporter,
                        event.reporter == Reporter.witness
                            ? l.reportReporterWitness
                            : l.reportReporterSelf),
                    _line(
                        context,
                        l.reportFieldContext,
                        texts.joinList([
                          for (final k in event.contextKeys)
                            domain.contextLabel(k)
                        ])),
                    _line(context, l.reportFieldMood, family("Stato d'animo")),
                    _line(context, l.reportFieldMeds, family('Farmaci')),
                    _line(context, l.reportFieldMissedDoses,
                        family('Dosi saltate')),
                    _line(context, l.reportFieldDuration,
                        texts.joinList(durationParts)),
                    _line(
                        context, l.reportFieldConfusion, family('Confusione')),
                    _line(context, l.reportFieldSymptoms,
                        texts.joinList(_clinicalLabels(event, domain))),
                    _line(context, l.reportFieldNote, note),
                  ],
                ),
              ),
              IconButton(
                tooltip: l.reportDeleteEvent,
                constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
                icon: Icon(Icons.delete_outline, color: scheme.error),
                onPressed: () async {
                  if (await confirmDeleteEvent(context)) {
                    eventRepository.remove(event);
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Campo "etichetta: valore" (come in un modulo); nascosto se vuoto.
  Widget _line(BuildContext context, String label, String value) {
    if (value.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsetsDirectional.only(top: 2),
      child: Text.rich(
        TextSpan(
          style: Theme.of(context).textTheme.bodyMedium,
          children: [
            TextSpan(
                text: label,
                style: const TextStyle(fontWeight: FontWeight.w600)),
            TextSpan(text: context.l10n.reportFieldSeparator),
            TextSpan(text: value),
          ],
        ),
      ),
    );
  }
}

class _Summary extends StatelessWidget {
  const _Summary({required this.events});

  final List<SeizureEvent> events;

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final thisMonth = events
        .where((e) =>
            e.startedAt.year == now.year && e.startedAt.month == now.month)
        .length;
    final drafts = events.where((e) => e.isDraft).length;
    final numbers =
        NumberFormat.decimalPattern(intlLocale(localeTagOf(context)));
    final l = context.l10n;

    return Padding(
      padding: const EdgeInsetsDirectional.all(16),
      child: Column(
        children: [
          const PictogramView(Pictogram.report, size: 72),
          const SizedBox(height: 8),
          Row(
            children: [
              _StatCard(
                  label: l.reportStatEvents,
                  value: numbers.format(events.length)),
              const SizedBox(width: 12),
              _StatCard(
                  label: l.reportStatThisMonth,
                  value: numbers.format(thisMonth)),
              const SizedBox(width: 12),
              _StatCard(
                  label: l.reportStatDrafts, value: numbers.format(drafts)),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Expanded(
      child: Semantics(
        label: context.l10n.reportStatSemantics(label, value),
        excludeSemantics: true,
        child: Container(
          padding: const EdgeInsetsDirectional.symmetric(
              vertical: 14, horizontal: 10),
          decoration: BoxDecoration(
            color: scheme.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Column(
            children: [
              Text(value,
                  style: Theme.of(context)
                      .textTheme
                      .headlineSmall
                      ?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 2),
              Text(label,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodySmall),
            ],
          ),
        ),
      ),
    );
  }
}

/// Etichette (nella lingua dell'app) dei descrittori di una famiglia. Le
/// famiglie sono chiavi italiane stabili.
List<String> _labelsForFamily(
        SeizureEvent e, String family, DomainStrings domain) =>
    [
      for (final k in e.descriptorKeys)
        if (descriptorByKey[k] case final d? when d.family == family)
          domain.descriptorLabel(k),
    ];

const _contextFamilies = {
  "Stato d'animo",
  'Farmaci',
  'Dosi saltate',
  'Durata aura',
  'Confusione',
};

List<String> _clinicalLabels(SeizureEvent e, DomainStrings domain) => [
      for (final k in e.descriptorKeys)
        if (descriptorByKey[k] case final d?
            when !_contextFamilies.contains(d.family))
          domain.descriptorLabel(k),
    ];
