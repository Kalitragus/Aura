import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show DateFormat, NumberFormat;
import 'package:table_calendar/table_calendar.dart';

import '../data/care_repository.dart';
import '../data/event_repository.dart';
import '../engine/event_narrator.dart';
import '../engine/seizure_classifier.dart';
import '../model/care.dart';
import '../model/seizure_event.dart';
import '../services/report_pdf.dart';
import 'capture_flow_screen.dart';
import 'dialogs.dart';
import 'l10n.dart';
import 'report_screen.dart';
import 'widgets/sos_button.dart';

/// Scheda **Diario**: calendario del mese con i giorni segnati (crisi, aura,
/// check-in, ciascuno con un simbolo diverso: l'informazione non è affidata al
/// solo colore); sotto, gli episodi del giorno selezionato con chi li ha
/// registrati e i fattori di contesto, più l'eventuale check-in.
class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  DateTime _focusedDay = DateTime.now();
  DateTime _selectedDay = DateTime.now();

  List<SeizureEvent> _eventsForDay(DateTime day) =>
      eventRepository.events.where((e) => isSameDay(e.startedAt, day)).toList()
        ..sort((a, b) => a.startedAt.compareTo(b.startedAt));

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Scaffold(
      appBar: AppBar(
        title: Text(l.calendarTitle),
        actions: [
          IconButton(
            tooltip: l.calendarGoToday,
            icon: const Icon(Icons.today),
            onPressed: () {
              final now = DateTime.now();
              setState(() {
                _selectedDay = now;
                _focusedDay = now;
              });
            },
          ),
          IconButton(
            tooltip: l.calendarOpenReport,
            icon: const Icon(Icons.list_alt),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const ReportScreen()),
            ),
          ),
          const SosButton(),
        ],
      ),
      body: SafeArea(
        child: ListenableBuilder(
          listenable: Listenable.merge([eventRepository, careRepository]),
          builder: (context, _) {
            final dayEvents = _eventsForDay(_selectedDay);
            final checkIn = careRepository.checkInFor(_selectedDay);
            return ListView(
              padding: const EdgeInsetsDirectional.only(bottom: 24),
              children: [
                _calendar(context),
                const _Legend(),
                const Divider(height: 1),
                _DayHeader(day: _selectedDay, count: dayEvents.length),
                if (checkIn != null) _CheckInCard(checkIn: checkIn),
                if (dayEvents.isEmpty)
                  Padding(
                    padding: const EdgeInsetsDirectional.all(24),
                    child: Text(
                      l.calendarNoEventsDay,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  )
                else
                  for (final e in dayEvents) _DayEventTile(event: e),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _calendar(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return TableCalendar<SeizureEvent>(
      locale: intlLocale(localeTagOf(context)),
      firstDay: DateTime.utc(2020, 1, 1),
      lastDay: DateTime.utc(2100, 12, 31),
      focusedDay: _focusedDay,
      selectedDayPredicate: (d) => isSameDay(_selectedDay, d),
      eventLoader: _eventsForDay,
      startingDayOfWeek: StartingDayOfWeek.monday,
      availableCalendarFormats: {
        CalendarFormat.month: context.l10n.calendarMonthFormat,
      },
      rowHeight: 58,
      onDaySelected: (selected, focused) {
        setState(() {
          _selectedDay = selected;
          _focusedDay = focused;
        });
      },
      onPageChanged: (focused) => _focusedDay = focused,
      calendarStyle: CalendarStyle(
        todayDecoration: BoxDecoration(
          color: scheme.primaryContainer,
          shape: BoxShape.circle,
        ),
        todayTextStyle: TextStyle(color: scheme.onPrimaryContainer),
        selectedDecoration: BoxDecoration(
          color: scheme.primary,
          shape: BoxShape.circle,
        ),
      ),
      calendarBuilders: CalendarBuilders<SeizureEvent>(
        // Simboli distinti sotto il numero del giorno: fulmine = crisi,
        // stella = aura, spunta = check-in fatto.
        markerBuilder: (context, day, events) {
          final hasSeizure = events.any((e) => e.kind == EventKind.seizure);
          final hasAura = events.any((e) => e.kind == EventKind.aura);
          final hasCheckIn = careRepository.checkInFor(day) != null;
          if (!hasSeizure && !hasAura && !hasCheckIn) return null;
          return Positioned(
            bottom: 2,
            child: ExcludeSemantics(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (hasSeizure)
                    Icon(Icons.bolt, size: 15, color: scheme.error),
                  if (hasAura)
                    Icon(Icons.auto_awesome, size: 13, color: scheme.tertiary),
                  if (hasCheckIn)
                    Icon(Icons.check_circle_outline,
                        size: 13, color: scheme.primary),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

/// Legenda dei simboli: forma + testo, non solo colore.
class _Legend extends StatelessWidget {
  const _Legend();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final style = Theme.of(context).textTheme.bodyMedium;
    final l = context.l10n;
    Widget item(IconData icon, Color color, String label) => Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 18, color: color),
            const SizedBox(width: 4),
            Text(label, style: style),
          ],
        );
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(16, 4, 16, 10),
      child: Wrap(
        spacing: 18,
        runSpacing: 6,
        children: [
          item(Icons.bolt, scheme.error, l.calendarLegendSeizure),
          item(Icons.auto_awesome, scheme.tertiary, l.calendarLegendAura),
          item(Icons.check_circle_outline, scheme.primary,
              l.calendarLegendCheckIn),
        ],
      ),
    );
  }
}

class _DayHeader extends StatelessWidget {
  const _DayHeader({required this.day, required this.count});

  final DateTime day;
  final int count;

  @override
  Widget build(BuildContext context) {
    final date =
        DateFormat.MMMMEEEEd(intlLocale(localeTagOf(context))).format(day);
    final title = context.l10n.calendarDayHeader(date, count);
    return Semantics(
      header: true,
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(16, 14, 16, 6),
        child: Text(title, style: Theme.of(context).textTheme.titleMedium),
      ),
    );
  }
}

/// Righe di testo una sotto l'altra: ogni riga è una frase intera.
class _Lines extends StatelessWidget {
  const _Lines(this.lines);

  final List<String> lines;

  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [for (final l in lines) Text(l)],
      );
}

class _CheckInCard extends StatelessWidget {
  const _CheckInCard({required this.checkIn});

  final DailyCheckIn checkIn;

  @override
  Widget build(BuildContext context) {
    final texts = context.care;
    final l = context.l10n;
    final numbers =
        NumberFormat.decimalPattern(intlLocale(localeTagOf(context)))
          ..maximumFractionDigits = 1;
    final q = checkIn.sleepQuality;
    final h = checkIn.sleepHours;
    final factors = [
      for (final k in checkIn.factorKeys) context.domain.contextLabel(k)
    ];
    final sleepQualityLines = [
      l.calendarSleepQuality0,
      l.calendarSleepQuality1,
      l.calendarSleepQuality2,
      l.calendarSleepQuality3,
      l.calendarSleepQuality4,
    ];
    final note = checkIn.note?.trim() ?? '';
    final lines = <String>[
      if (q != null && q >= 0 && q < sleepQualityLines.length)
        sleepQualityLines[q],
      if (h != null) l.calendarSleepHours(numbers.format(h)),
      if (factors.isNotEmpty) l.calendarFactors(texts.joinList(factors)),
      if (note.isNotEmpty) l.calendarNote(note),
    ];

    return Card(
      margin:
          const EdgeInsetsDirectional.symmetric(horizontal: 12, vertical: 4),
      child: ListTile(
        minVerticalPadding: 12,
        leading: Icon(Icons.check_circle_outline,
            color: Theme.of(context).colorScheme.primary),
        title: Text(l.calendarCheckInTitle),
        subtitle: _Lines(lines.isEmpty ? [l.calendarCheckInNoDetails] : lines),
      ),
    );
  }
}

class _DayEventTile extends StatelessWidget {
  const _DayEventTile({required this.event});

  final SeizureEvent event;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final l = context.l10n;
    final isAura = event.kind == EventKind.aura;
    final time = formatTime(event.startedAt, localeTagOf(context));
    final r = const SeizureClassifier().classify(event.descriptorKeys);
    final String category;
    if (isAura) {
      category = event.isDraft ? l.calendarAuraDraft : l.calendarAuraRecorded;
    } else if (r.confidence > 0) {
      category = l.calendarProposal(context.domain.clinicalLabel(r.primary));
    } else {
      category = l.calendarSeizureDraft;
    }
    // Il racconto ripete giorno e ora del titolo: si salta la prima frase.
    final story =
        EventNarrator(context.narrative).narrate(event).sentences.skip(1);

    final lines = <String>[
      category,
      if (event.reporter == Reporter.self) l.calendarRecordedBySelf,
      story.join(' '),
    ];

    return Card(
      margin:
          const EdgeInsetsDirectional.symmetric(horizontal: 12, vertical: 4),
      child: ListTile(
        minVerticalPadding: 12,
        leading: Icon(
          isAura ? Icons.auto_awesome : Icons.bolt,
          color: isAura ? scheme.tertiary : scheme.error,
          semanticLabel:
              isAura ? l.calendarLegendAura : l.calendarLegendSeizure,
        ),
        title:
            Text(isAura ? l.calendarAuraAt(time) : l.calendarSeizureAt(time)),
        subtitle: _Lines(lines),
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => CaptureFlowScreen(
              event: event,
              startAtReview: !event.isDraft,
            ),
          ),
        ),
        // Cestino a fine riga, con conferma obbligatoria prima di cancellare.
        trailing: IconButton(
          tooltip: l.calendarDeleteEpisode,
          iconSize: 28,
          constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
          icon: Icon(Icons.delete_outline, color: scheme.error),
          onPressed: () async {
            if (await confirmDeleteEvent(context)) {
              eventRepository.remove(event);
            }
          },
        ),
      ),
    );
  }
}
