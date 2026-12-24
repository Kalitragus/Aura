import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show DateFormat, NumberFormat;

import '../data/care_repository.dart';
import '../data/event_repository.dart';
import '../engine/pattern_analyzer.dart';
import '../engine/therapy_timeline.dart';
import '../services/report_pdf.dart';
import 'dialogs.dart';
import 'l10n.dart';
import 'widgets/sos_button.dart';
import 'widgets/therapy_timeline_view.dart';

/// Scheda **Andamento**: statistiche *descrittive* dei dati dell'utente
/// (frequenze, fasce orarie, giorni, intervallo mediano, associazioni con
/// soglia minima di campioni). Ogni grafico ha un riassunto testuale per lo
/// screen reader. I testi di salute vengono da [ReportStrings], la stessa
/// fonte del report PDF.
class PatternsScreen extends StatefulWidget {
  const PatternsScreen({super.key});

  @override
  State<PatternsScreen> createState() => _PatternsScreenState();
}

class _PatternsScreenState extends State<PatternsScreen> {
  int _months = 3;

  @override
  Widget build(BuildContext context) {
    final texts = context.care;
    final l = context.l10n;
    final locale = intlLocale(localeTagOf(context));
    return Scaffold(
      appBar: AppBar(
        title: Text(l.patternsTitle),
        actions: const [SosButton()],
      ),
      body: SafeArea(
        child: ListenableBuilder(
          listenable: Listenable.merge([eventRepository, careRepository]),
          builder: (context, _) {
            final now = DateTime.now();
            final from = DateTime(now.year, now.month - (_months - 1), 1);
            final report = const PatternAnalyzer().analyze(
              events: eventRepository.events,
              checkIns: careRepository.checkIns,
              doseLogs: careRepository.doseLogs,
              from: from,
              to: now,
            );
            final timeline = TherapyTimeline.build(
              events: eventRepository.events,
              medications: careRepository.medications,
              doseLogs: careRepository.doseLogs,
              from: from,
              to: now,
            );
            final monthShort = DateFormat.MMM(locale);
            final monthLong = DateFormat.yMMMM(locale);
            final weekdayShort = DateFormat.E(locale);
            final weekdayLong = DateFormat.EEEE(locale);
            // 2 gennaio 2023 era un lunedì: base per i nomi dei giorni.
            DateTime weekday(int d) => DateTime(2023, 1, 1 + d);
            _Entry month(int i) {
              final m = DateTime(from.year, from.month + i, 1);
              return _Entry(
                short: monthShort.format(m),
                long: monthLong.format(m),
                seizures: _countAt(report.perMonth, m),
                auras: _countAt(report.auraPerMonth, m),
              );
            }

            return ListView(
              padding: const EdgeInsetsDirectional.fromSTEB(16, 8, 16, 32),
              children: [
                _PeriodSelector(
                  months: _months,
                  onChanged: (m) => setState(() => _months = m),
                ),
                const SizedBox(height: 12),
                _NotCausesBanner(text: texts.notCauses),
                const SizedBox(height: 16),
                if (report.totalEvents == 0 && !timeline.hasDoses)
                  const _EmptyState()
                else ...[
                  _Totals(report: report, texts: texts),
                  const SizedBox(height: 16),
                  _Section(
                    title: texts.timelineHeading,
                    child: TherapyTimelineView(timeline: timeline),
                  ),
                ],
                if (!report.enoughData &&
                    (report.totalEvents > 0 || timeline.hasDoses))
                  Text(
                    texts.episodesMissingForCharts(
                        PatternAnalyzer.minEvents - report.totalEvents),
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                if (report.enoughData) ...[
                  _Section(
                    title: l.patternsChartMonthTitle,
                    child: _GroupedBarChart(
                      summaryTitle: l.patternsChartMonthSummary,
                      labelEvery: _months > 6 ? 2 : 1,
                      entries: [for (var i = 0; i < _months; i++) month(i)],
                    ),
                  ),
                  _Section(
                    title: l.patternsChartDayPartTitle,
                    child: _GroupedBarChart(
                      summaryTitle: l.patternsChartDayPartSummary,
                      entries: [
                        for (final p in PatternAnalyzer.dayParts)
                          _Entry(
                            short: _dayPartShort(p),
                            long: texts.dayPart(p),
                            seizures: report.perDayPart[p] ?? 0,
                            auras: report.auraPerDayPart[p] ?? 0,
                          ),
                      ],
                    ),
                  ),
                  _Section(
                    title: l.patternsChartWeekdayTitle,
                    child: _GroupedBarChart(
                      summaryTitle: l.patternsChartWeekdaySummary,
                      entries: [
                        for (var d = 1; d <= 7; d++)
                          _Entry(
                            short: weekdayShort.format(weekday(d)),
                            long: weekdayLong.format(weekday(d)),
                            seizures: report.perWeekday[d] ?? 0,
                            auras: report.auraPerWeekday[d] ?? 0,
                          ),
                      ],
                    ),
                  ),
                  _Section(
                    title: l.patternsFactorsTitle,
                    child: _Associations(report: report, texts: texts),
                  ),
                  if (report.eventContextCounts.isNotEmpty)
                    _Section(
                      title: texts.eventContextHeading,
                      child: _EventContext(report: report, texts: texts),
                    ),
                  if (report.missedDoseBeforeEventCount > 0)
                    _Section(
                      title: l.patternsTherapyTitle,
                      child: Text(
                        texts.missedDoseBeforeEvents(
                            report.missedDoseBeforeEventCount),
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                    ),
                ],
              ],
            );
          },
        ),
      ),
    );
  }
}

int _countAt(Map<DateTime, int> map, DateTime month) {
  for (final e in map.entries) {
    if (e.key.year == month.year && e.key.month == month.month) return e.value;
  }
  return 0;
}

/// Etichetta breve sotto le barre delle fasce orarie.
String _dayPartShort(String key) => switch (key) {
      'notte' => '0-6',
      'mattina' => '6-12',
      'pomeriggio' => '12-18',
      'sera' => '18-24',
      _ => key,
    };

class _PeriodSelector extends StatelessWidget {
  const _PeriodSelector({required this.months, required this.onChanged});

  final int months;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Semantics(
      label: l.patternsPeriodLabel,
      child: SegmentedButton<int>(
        showSelectedIcon: false,
        style: SegmentedButton.styleFrom(minimumSize: const Size(0, 52)),
        segments: [
          for (final m in const [3, 6, 12])
            ButtonSegment(value: m, label: Text(l.commonMonths(m))),
        ],
        selected: {months},
        onSelectionChanged: (s) => onChanged(s.first),
      ),
    );
  }
}

class _NotCausesBanner extends StatelessWidget {
  const _NotCausesBanner({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsetsDirectional.all(14),
      decoration: BoxDecoration(
        color: scheme.secondaryContainer,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: scheme.secondary, width: 1.5),
      ),
      child: Row(
        children: [
          Icon(Icons.info_outline, color: scheme.onSecondaryContainer),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: scheme.onSecondaryContainer,
                    fontWeight: FontWeight.w600,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final l = context.l10n;
    return Padding(
      padding:
          const EdgeInsetsDirectional.symmetric(vertical: 24, horizontal: 8),
      child: Column(
        children: [
          Icon(Icons.insights_outlined,
              size: 56, color: Theme.of(context).colorScheme.primary),
          const SizedBox(height: 12),
          Text(l.patternsEmptyTitle,
              textAlign: TextAlign.center, style: t.titleLarge),
          const SizedBox(height: 8),
          Text(
            l.patternsEmptyBody,
            textAlign: TextAlign.center,
            style: t.bodyLarge,
          ),
        ],
      ),
    );
  }
}

class _Totals extends StatelessWidget {
  const _Totals({required this.report, required this.texts});

  final PatternReport report;
  final ReportStrings texts;

  @override
  Widget build(BuildContext context) {
    final median = report.medianInterval;
    final numbers =
        NumberFormat.decimalPattern(intlLocale(localeTagOf(context)));
    final medianText = median == null ? '-' : texts.interval(median);
    final l = context.l10n;
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: [
        _StatTile(
          value: numbers.format(report.seizureCount),
          label: l.patternsStatSeizures,
          semantics: l.patternsStatSeizuresSemantics(report.seizureCount),
        ),
        _StatTile(
          value: numbers.format(report.auraCount),
          label: l.patternsStatAuras,
          semantics: l.patternsStatAurasSemantics(report.auraCount),
        ),
        _StatTile(
          value: medianText,
          label: l.patternsMedianLabel,
          semantics: median == null
              ? l.patternsMedianNone
              : l.patternsMedianSemantics(medianText),
        ),
      ],
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({
    required this.value,
    required this.label,
    required this.semantics,
  });

  final String value;
  final String label;
  final String semantics;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      label: semantics,
      excludeSemantics: true,
      child: Container(
        constraints: const BoxConstraints(minWidth: 100, maxWidth: 220),
        padding: const EdgeInsetsDirectional.all(14),
        decoration: BoxDecoration(
          color: scheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(value,
                style: Theme.of(context)
                    .textTheme
                    .headlineSmall
                    ?.copyWith(fontWeight: FontWeight.bold)),
            Text(label, style: Theme.of(context).textTheme.bodyMedium),
          ],
        ),
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            header: true,
            child: Text(title, style: Theme.of(context).textTheme.titleMedium),
          ),
          const SizedBox(height: 10),
          child,
        ],
      ),
    );
  }
}

/// Una voce di un grafico: etichetta breve sotto le barre, etichetta estesa
/// per lo screen reader, conteggi di crisi e aure.
class _Entry {
  const _Entry({
    required this.short,
    required this.long,
    required this.seizures,
    required this.auras,
  });

  final String short;
  final String long;
  final int seizures;
  final int auras;
}

/// Crisi (barra piena) e aure (barra a righe) affiancate per ogni voce. Il
/// grafico è escluso dall'albero semantico e sostituito da un riassunto
/// testuale completo per lo screen reader. In una lingua da destra a
/// sinistra la Row si specchia da sola e le righe delle barre seguono la
/// `Directionality`.
class _GroupedBarChart extends StatelessWidget {
  const _GroupedBarChart({
    required this.entries,
    required this.summaryTitle,
    this.labelEvery = 1,
  });

  final List<_Entry> entries;
  final String summaryTitle;
  final int labelEvery;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    var maxV = 0;
    for (final e in entries) {
      if (e.seizures > maxV) maxV = e.seizures;
      if (e.auras > maxV) maxV = e.auras;
    }
    final l = context.l10n;
    // Una frase intera per voce, senza plurali: "marzo 2026. Crisi: 2. Aure: 1."
    final summary = [
      summaryTitle,
      for (final e in entries) l.patternsChartItem(e.long, e.seizures, e.auras),
    ].join(' ');

    return Semantics(
      label: summary,
      excludeSemantics: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 170,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                for (var i = 0; i < entries.length; i++)
                  Expanded(
                    child: Column(
                      children: [
                        Expanded(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Expanded(
                                child: _Bar(
                                    value: entries[i].seizures,
                                    max: maxV,
                                    color: scheme.error),
                              ),
                              Expanded(
                                child: _Bar(
                                    value: entries[i].auras,
                                    max: maxV,
                                    color: scheme.tertiary,
                                    outlined: true),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          i % labelEvery == 0 ? entries[i].short : '',
                          style: Theme.of(context).textTheme.labelMedium,
                          maxLines: 1,
                          softWrap: false,
                          overflow: TextOverflow.fade,
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 18,
            runSpacing: 6,
            children: [
              _LegendSwatch(
                  color: scheme.error, label: l.patternsLegendSeizures),
              _LegendSwatch(
                  color: scheme.tertiary,
                  label: l.patternsLegendAuras,
                  outlined: true),
            ],
          ),
        ],
      ),
    );
  }
}

class _Bar extends StatelessWidget {
  const _Bar({
    required this.value,
    required this.max,
    required this.color,
    this.outlined = false,
  });

  final int value;
  final int max;
  final Color color;
  final bool outlined;

  @override
  Widget build(BuildContext context) {
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final numbers =
        NumberFormat.decimalPattern(intlLocale(localeTagOf(context)));
    return Padding(
      padding: const EdgeInsetsDirectional.symmetric(horizontal: 1.5),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Text(numbers.format(value),
              style: Theme.of(context).textTheme.labelMedium,
              maxLines: 1,
              softWrap: false,
              overflow: TextOverflow.visible),
          const SizedBox(height: 2),
          Expanded(
            child: LayoutBuilder(
              builder: (context, c) {
                final raw = max == 0 ? 0.0 : c.maxHeight * value / max;
                final h = value > 0 && raw < 2 ? 2.0 : raw;
                return Align(
                  alignment: AlignmentDirectional.bottomCenter,
                  child: CustomPaint(
                    size: Size(c.maxWidth, h),
                    painter:
                        _BarPainter(color: color, outlined: outlined, rtl: rtl),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

/// Barra piena (crisi) o a contorno con righe diagonali (aure): la differenza
/// si vede anche senza distinguere i colori. Le righe vanno "in avanti" nel
/// verso di lettura: specchiate in RTL.
class _BarPainter extends CustomPainter {
  _BarPainter({required this.color, required this.outlined, this.rtl = false});

  final Color color;
  final bool outlined;
  final bool rtl;

  @override
  void paint(Canvas canvas, Size size) {
    if (size.height <= 0 || size.width <= 0) return;
    final rect = RRect.fromRectAndCorners(
      Offset.zero & size,
      topLeft: const Radius.circular(4),
      topRight: const Radius.circular(4),
    );
    if (!outlined) {
      canvas.drawRRect(rect, Paint()..color = color);
      return;
    }
    canvas.save();
    canvas.clipRRect(rect);
    if (rtl) {
      // Specchio orizzontale della barra.
      canvas.translate(size.width, 0);
      canvas.scale(-1, 1);
    }
    final hatch = Paint()
      ..color = color
      ..strokeWidth = 1.5;
    for (var x = -size.height; x < size.width; x += 6) {
      canvas.drawLine(
          Offset(x, size.height), Offset(x + size.height, 0), hatch);
    }
    canvas.restore();
    canvas.drawRRect(
      rect.deflate(1),
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
  }

  @override
  bool shouldRepaint(_BarPainter oldDelegate) =>
      oldDelegate.color != color ||
      oldDelegate.outlined != outlined ||
      oldDelegate.rtl != rtl;
}

class _LegendSwatch extends StatelessWidget {
  const _LegendSwatch({
    required this.color,
    required this.label,
    this.outlined = false,
  });

  final Color color;
  final String label;
  final bool outlined;

  @override
  Widget build(BuildContext context) => Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          CustomPaint(
            size: const Size(16, 16),
            painter: _BarPainter(
              color: color,
              outlined: outlined,
              rtl: Directionality.of(context) == TextDirection.rtl,
            ),
          ),
          const SizedBox(width: 6),
          Text(label, style: Theme.of(context).textTheme.bodyMedium),
        ],
      );
}

class _Associations extends StatelessWidget {
  const _Associations({required this.report, required this.texts});

  final PatternReport report;
  final ReportStrings texts;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    if (report.associations.isEmpty) {
      return Text(texts.associationsNotEnough, style: t.bodyLarge);
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final a in report.associations)
          Card(
            margin: const EdgeInsetsDirectional.only(bottom: 8),
            child: Padding(
              padding: const EdgeInsetsDirectional.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(context.domain.contextLabel(a.factorKey),
                      style: t.titleMedium),
                  const SizedBox(height: 4),
                  Text(texts.association(a), style: t.bodyLarge),
                ],
              ),
            ),
          ),
        const SizedBox(height: 4),
        Text(texts.smallSampleNote, style: t.bodyMedium),
      ],
    );
  }
}

/// Circostanze annotate negli episodi ("Cosa c'era prima?"): solo un
/// conteggio, mai confrontato con gli altri giorni.
class _EventContext extends StatelessWidget {
  const _EventContext({required this.report, required this.texts});

  final PatternReport report;
  final ReportStrings texts;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final e in sortedEventContext(report.eventContextCounts))
          Padding(
            padding: const EdgeInsetsDirectional.only(bottom: 6),
            child: Text(
              texts.eventContextItem(
                  context.domain.contextLabel(e.key), e.value),
              style: t.bodyLarge,
            ),
          ),
        const SizedBox(height: 4),
        Text(texts.eventContextNote, style: t.bodyMedium),
      ],
    );
  }
}
