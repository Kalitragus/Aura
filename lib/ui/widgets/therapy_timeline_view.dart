import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show NumberFormat;

import '../../engine/therapy_timeline.dart';
import '../../model/seizure_event.dart';
import '../../services/report_pdf.dart';
import '../dialogs.dart';
import '../l10n.dart';

/// Episodi e dosi sullo stesso calendario, con sotto le dosi delle 24 ore
/// prima di ogni episodio. Usata in Andamento e nel Report. Il grafico è
/// sostituito da un riassunto in parole per lo screen reader.
class TherapyTimelineView extends StatefulWidget {
  const TherapyTimelineView({super.key, required this.timeline});

  final TherapyTimeline timeline;

  @override
  State<TherapyTimelineView> createState() => _TherapyTimelineViewState();
}

class _TherapyTimelineViewState extends State<TherapyTimelineView> {
  static const _shortList = 5;
  bool _showAll = false;

  @override
  Widget build(BuildContext context) {
    final tl = widget.timeline;
    final texts = context.care;
    final t = Theme.of(context).textTheme;
    final locale = localeTagOf(context);
    final shown =
        _showAll ? tl.episodes : tl.episodes.take(_shortList).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _Chart(timeline: tl),
        const SizedBox(height: 10),
        Text(tl.hasDoses ? texts.timelineNote : texts.timelineNoDoses,
            style: t.bodyMedium),
        if (tl.hasDoses && tl.episodes.isNotEmpty) ...[
          const SizedBox(height: 16),
          Semantics(
            header: true,
            child: Text(texts.episodeDosesHeading, style: t.titleSmall),
          ),
          for (final e in shown)
            Padding(
              padding: const EdgeInsetsDirectional.only(top: 8),
              child: Text(
                texts.episodeDoses(
                  formatDateTime(e.event.startedAt, locale),
                  e.event.kind == EventKind.aura
                      ? texts.kindAura
                      : texts.kindSeizure,
                  e.doses,
                ),
                style: t.bodyMedium,
              ),
            ),
          if (shown.length < tl.episodes.length)
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: TextButton(
                style: TextButton.styleFrom(minimumSize: const Size(0, 52)),
                onPressed: () => setState(() => _showAll = true),
                child: Text(texts.showAllEpisodes),
              ),
            ),
        ],
      ],
    );
  }
}

const _episodeLane = 48.0;
const _lineLane = 96.0;
const _openLane = 16.0;

class _Chart extends StatelessWidget {
  const _Chart({required this.timeline});

  final TherapyTimeline timeline;

  @override
  Widget build(BuildContext context) {
    final texts = context.care;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final locale = localeTagOf(context);
    final from = formatDate(timeline.buckets.first.start, locale);
    final to = formatDate(timeline.buckets.last.end, locale);
    var taken = 0, late = 0, skipped = 0, open = 0, seizures = 0, auras = 0;
    for (final b in timeline.buckets) {
      taken += b.doses.taken;
      late += b.doses.late;
      skipped += b.doses.skipped;
      open += b.doses.open;
      seizures += b.seizures;
      auras += b.auras;
    }
    final colors = _Colors(
      seizure: scheme.error,
      onSeizure: scheme.onError,
      aura: scheme.tertiary,
      line: scheme.primary,
      open: scheme.outline,
      grid: scheme.outlineVariant,
      surface: scheme.surface,
    );
    final numbers = NumberFormat.decimalPattern(intlLocale(locale));
    final top = _lineTop(timeline);
    Widget legend(_Mark mark, String label) => Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsetsDirectional.only(top: 2),
              child: CustomPaint(
                size: const Size(22, 16),
                painter: _MarkPainter(mark, colors),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(child: Text(label, style: theme.textTheme.bodyMedium)),
          ],
        );

    return Semantics(
      label: texts.timelineSummary(from, to, seizures, auras,
          DoseCounts(taken: taken, late: late, skipped: skipped, open: open)),
      excludeSemantics: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (timeline.hasDoses)
                Padding(
                  padding: const EdgeInsetsDirectional.only(
                      top: _episodeLane, end: 6),
                  child: SizedBox(
                    height: _lineLane,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        for (final v in [top, 0])
                          Text(numbers.format(v),
                              style: theme.textTheme.labelMedium),
                      ],
                    ),
                  ),
                ),
              Expanded(
                child: CustomPaint(
                  size: Size(
                      double.infinity,
                      _episodeLane +
                          (timeline.hasDoses ? _lineLane + _openLane : 0)),
                  painter: _TimelinePainter(
                    timeline: timeline,
                    colors: colors,
                    rtl: Directionality.of(context) == TextDirection.rtl,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            spacing: 12,
            children: [
              Text(from, style: theme.textTheme.labelMedium),
              Text(to, style: theme.textTheme.labelMedium),
            ],
          ),
          const SizedBox(height: 10),
          legend(_Mark.seizure, texts.kindSeizure),
          legend(_Mark.aura, texts.kindAura),
          if (timeline.hasDoses)
            legend(
                _Mark.line, texts.timelineMissedLine(weekly: timeline.weekly)),
          if (timeline.hasOpenDoses)
            legend(_Mark.open, texts.timelineOpenDoses),
        ],
      ),
    );
  }
}

/// Cima della scala: almeno 2, così una sola dose non sembra un picco.
int _lineTop(TherapyTimeline t) =>
    t.maxMissedOrLate < 2 ? 2 : t.maxMissedOrLate;

@immutable
class _Colors {
  const _Colors({
    required this.seizure,
    required this.onSeizure,
    required this.aura,
    required this.line,
    required this.open,
    required this.grid,
    required this.surface,
  });

  final Color seizure, onSeizure, aura, line, open, grid, surface;

  @override
  bool operator ==(Object other) =>
      other is _Colors &&
      other.seizure == seizure &&
      other.onSeizure == onSeizure &&
      other.aura == aura &&
      other.line == line &&
      other.open == open &&
      other.grid == grid &&
      other.surface == surface;

  @override
  int get hashCode =>
      Object.hash(seizure, onSeizure, aura, line, open, grid, surface);
}

/// Crisi = disco pieno, aura = rombo vuoto: si distinguono anche senza colore.
void _paintSeizure(Canvas canvas, Offset c, _Colors colors) =>
    canvas.drawCircle(c, 7, Paint()..color = colors.seizure);

void _paintAura(Canvas canvas, Offset c, _Colors colors) {
  final path = Path()
    ..moveTo(c.dx, c.dy - 8)
    ..lineTo(c.dx + 8, c.dy)
    ..lineTo(c.dx, c.dy + 8)
    ..lineTo(c.dx - 8, c.dy)
    ..close();
  canvas.drawPath(path, Paint()..color = colors.surface);
  canvas.drawPath(
      path,
      Paint()
        ..color = colors.aura
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5);
}

void _paintOpen(Canvas canvas, Rect r, _Colors colors) {
  canvas.save();
  canvas.clipRect(r);
  final p = Paint()
    ..color = colors.open
    ..strokeWidth = 1.2;
  // Righe continue da una casella all'altra: la fase dipende da x assoluta.
  final first = (r.left - r.height) - (r.left - r.height) % 5;
  for (var x = first; x < r.right; x += 5) {
    canvas.drawLine(Offset(x, r.bottom), Offset(x + r.height, r.top), p);
  }
  canvas.restore();
}

class _TimelinePainter extends CustomPainter {
  _TimelinePainter(
      {required this.timeline, required this.colors, required this.rtl});

  final TherapyTimeline timeline;
  final _Colors colors;
  final bool rtl;

  @override
  void paint(Canvas canvas, Size size) {
    final b = timeline.buckets;
    final step = size.width / b.length;
    // In arabo il tempo scorre da destra a sinistra, come il testo.
    double x(int i) => rtl ? size.width - (i + .5) * step : (i + .5) * step;
    const base = _episodeLane + _lineLane - 8;
    const peak = _episodeLane + 8;
    final top = _lineTop(timeline);
    double y(int v) => base - (base - peak) * v / top;
    final grid = Paint()
      ..color = colors.grid
      ..strokeWidth = 1;

    if (timeline.hasDoses) {
      canvas.drawLine(const Offset(0, base), Offset(size.width, base), grid);
      canvas.drawLine(const Offset(0, peak), Offset(size.width, peak), grid);
    }
    // Guida verticale: collega ogni episodio alle dosi di quei giorni.
    for (var i = 0; i < b.length; i++) {
      if (b[i].seizures + b[i].auras == 0) continue;
      canvas.drawLine(Offset(x(i), 8), Offset(x(i), size.height), grid);
    }

    if (timeline.hasDoses) {
      final line = Paint()
        ..color = colors.line
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5
        ..strokeJoin = StrokeJoin.round
        ..strokeCap = StrokeCap.round;
      // La linea si interrompe dove non è stata segnata nessuna dose.
      Offset? previous;
      for (var i = 0; i < b.length; i++) {
        final d = b[i].doses;
        if (d.open > 0) {
          _paintOpen(
              canvas,
              Rect.fromCenter(
                  center: Offset(x(i), size.height - _openLane / 2),
                  width: step,
                  height: _openLane - 4),
              colors);
        }
        if (d.recorded == 0) {
          previous = null;
          continue;
        }
        final p = Offset(x(i), y(d.missedOrLate));
        if (previous != null) canvas.drawLine(previous, p, line);
        if (previous == null || d.missedOrLate > 0) {
          canvas.drawCircle(p, 3.5, Paint()..color = colors.line);
        }
        previous = p;
      }
    }

    for (var i = 0; i < b.length; i++) {
      if (b[i].seizures > 0) {
        final c = Offset(x(i), 12);
        _paintSeizure(canvas, c, colors);
        if (b[i].seizures > 1) {
          _number(canvas, c, b[i].seizures, colors.onSeizure);
        }
      }
      if (b[i].auras > 0) {
        final c = Offset(x(i), 34);
        _paintAura(canvas, c, colors);
        if (b[i].auras > 1) _number(canvas, c, b[i].auras, colors.aura);
      }
    }
  }

  void _number(Canvas canvas, Offset c, int n, Color color) {
    final p = TextPainter(
      text: TextSpan(
          text: '$n',
          style: TextStyle(
              color: color, fontSize: 10, fontWeight: FontWeight.w800)),
      textDirection: TextDirection.ltr,
    )..layout();
    p.paint(canvas, c - Offset(p.width / 2, p.height / 2));
    p.dispose();
  }

  @override
  bool shouldRepaint(_TimelinePainter old) =>
      old.timeline != timeline || old.colors != colors || old.rtl != rtl;
}

enum _Mark { seizure, aura, line, open }

class _MarkPainter extends CustomPainter {
  _MarkPainter(this.mark, this.colors);

  final _Mark mark;
  final _Colors colors;

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    switch (mark) {
      case _Mark.seizure:
        _paintSeizure(canvas, c, colors);
      case _Mark.aura:
        _paintAura(canvas, c, colors);
      case _Mark.line:
        canvas.drawLine(
            Offset(0, c.dy),
            Offset(size.width, c.dy),
            Paint()
              ..color = colors.line
              ..strokeWidth = 2.5);
        canvas.drawCircle(c, 3.5, Paint()..color = colors.line);
      case _Mark.open:
        _paintOpen(canvas, Offset.zero & size, colors);
    }
  }

  @override
  bool shouldRepaint(_MarkPainter old) =>
      old.mark != mark || old.colors != colors;
}
