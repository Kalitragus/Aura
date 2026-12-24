import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart' show DateFormat;

import '../i18n/intl_format.dart' show formatDateTime;
import '../data/care_repository.dart';
import '../data/event_repository.dart';
import '../data/settings_repository.dart';
import '../model/care.dart';
import '../model/seizure_event.dart';
import 'capture_flow_screen.dart';
import 'checkin_screen.dart';
import 'dialogs.dart';
import 'l10n.dart';
import 'medications_screen.dart';
import 'theme/aura_theme.dart';
import 'widgets/info_banner.dart';
import 'widgets/sos_button.dart';
import 'witness_screen.dart';

/// Scheda "Oggi": il gesto primario (registrare) in alto ed enorme, poi
/// testimone, check-in, dosi del giorno e bozze da completare.
///
/// Check-in e dosi seguono la data corrente: si aggiornano a mezzanotte (timer)
/// e quando l'app torna in primo piano, anche se resta aperta per giorni.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, this.onOpenDiary});

  /// Porta alla scheda Diario (fornito dalla shell).
  final VoidCallback? onOpenDiary;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with WidgetsBindingObserver {
  DateTime _today = _dateOnly(DateTime.now());
  Timer? _midnight;
  bool _unreadableDismissed = false;

  static DateTime _dateOnly(DateTime t) => DateTime(t.year, t.month, t.day);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _scheduleMidnight();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _midnight?.cancel();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _refreshDay();
  }

  /// Timer alla mezzanotte successiva (+1 s di margine), poi si ripianifica.
  void _scheduleMidnight() {
    _midnight?.cancel();
    final now = DateTime.now();
    final next = DateTime(now.year, now.month, now.day + 1);
    _midnight =
        Timer(next.difference(now) + const Duration(seconds: 1), _refreshDay);
  }

  void _refreshDay() {
    if (!mounted) return;
    final today = _dateOnly(DateTime.now());
    if (today != _today) setState(() => _today = today);
    _scheduleMidnight();
  }

  bool get _hadUnreadableData =>
      eventRepository.hadUnreadableData ||
      careRepository.hadUnreadableData ||
      settingsRepository.hadUnreadableData;

  Future<void> _quickCapture(BuildContext context, EventKind kind) async {
    // Un tocco → l'evento esiste già (orario catturato). Tutto il resto è
    // rimandabile: si apre il flusso guidato, ma si può uscire quando si vuole
    // e l'evento resta come bozza da completare.
    final event = eventRepository.quickCapture(kind: kind);
    unawaited(HapticFeedback.mediumImpact());
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => CaptureFlowScreen(event: event, justCaptured: true),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            ExcludeSemantics(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset('assets/icon/logo.png', height: 36),
              ),
            ),
            const SizedBox(width: 8),
            Flexible(child: Text(l10n.homeTitle, maxLines: 2)),
          ],
        ),
        centerTitle: false,
        actions: const [SosButton()],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsetsDirectional.fromSTEB(20, 12, 20, 24),
          children: [
            _CaptureButton(
              label: l10n.homeSeizureButton,
              height: 144,
              primary: true,
              onPressed: () => _quickCapture(context, EventKind.seizure),
            ),
            const SizedBox(height: 12),
            _CaptureButton(
              label: l10n.homeAuraButton,
              height: 112,
              primary: false,
              onPressed: () => _quickCapture(context, EventKind.aura),
            ),
            const SizedBox(height: 8),
            Text(
              l10n.homeCaptureHint,
              style: theme.textTheme.bodyLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            OutlinedButton.icon(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const WitnessScreen()),
              ),
              icon: const Icon(Icons.visibility, size: 26),
              label: Text(l10n.homeWitnessButton),
            ),
            const SizedBox(height: 24),
            if (_hadUnreadableData && !_unreadableDismissed)
              _UnreadableDataBanner(
                onDismiss: () => setState(() => _unreadableDismissed = true),
              ),
            const _DraftsSection(),
            _CheckInCard(day: _today),
            const SizedBox(height: 16),
            _DosesCard(day: _today),
            const SizedBox(height: 24),
            _RecentSection(onOpenDiary: widget.onOpenDiary),
          ],
        ),
      ),
    );
  }
}

class _CaptureButton extends StatelessWidget {
  const _CaptureButton({
    required this.label,
    required this.height,
    required this.primary,
    required this.onPressed,
  });

  final String label;
  final double height;
  final bool primary;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final style = FilledButton.styleFrom(
      minimumSize: Size.fromHeight(height),
      textStyle: const TextStyle(
        fontFamily: 'NotoSans',
        fontFamilyFallback: auraFontFallback,
        fontSize: 28,
        height: 1.2,
        fontWeight: FontWeight.w700,
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
    );
    final child = Text(label, textAlign: TextAlign.center);
    return Semantics(
      hint: context.l10n.homeCaptureSemanticHint,
      child: primary
          ? FilledButton(onPressed: onPressed, style: style, child: child)
          : FilledButton.tonal(
              onPressed: onPressed, style: style, child: child),
    );
  }
}

// ------------------------------------------------------ dati non leggibili

/// Avviso gentile: una parte dei dati salvati non si è potuta leggere ed è
/// stata conservata a parte (non cancellata).
class _UnreadableDataBanner extends StatelessWidget {
  const _UnreadableDataBanner({required this.onDismiss});

  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          InfoBanner(
            icon: Icons.inventory_2_outlined,
            tone: InfoTone.calm,
            text: context.l10n.homeUnreadableData,
          ),
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: TextButton(
              onPressed: onDismiss,
              child: Text(context.l10n.homeUnreadableDismiss),
            ),
          ),
        ],
      ),
    );
  }
}

// ------------------------------------------------------------------ bozze

class _DraftsSection extends StatelessWidget {
  const _DraftsSection();

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: eventRepository,
      builder: (context, _) {
        final drafts = eventRepository.events.where((e) => e.isDraft).toList();
        if (drafts.isEmpty) return const SizedBox.shrink();
        return Padding(
          padding: const EdgeInsetsDirectional.only(bottom: 16),
          child: Card(
            child: Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(16, 16, 16, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _CardTitle(
                    icon: Icons.edit_note,
                    title: context.l10n.homeDraftsTitle(drafts.length),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    context.l10n.homeDraftsBody,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  for (final e in drafts) _EventTile(event: e),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

// --------------------------------------------------------------- check-in

class _CheckInCard extends StatelessWidget {
  const _CheckInCard({required this.day});

  /// Giorno corrente, passato dalla home (aggiornato a mezzanotte).
  final DateTime day;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: careRepository,
      builder: (context, _) {
        final today = day;
        final checkIn = careRepository.checkInFor(today);
        final theme = Theme.of(context);
        final l10n = context.l10n;
        void open() => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => CheckInScreen(day: today)),
            );
        return Card(
          child: Padding(
            padding: const EdgeInsetsDirectional.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _CardTitle(
                  icon: checkIn == null
                      ? Icons.wb_twilight
                      : Icons.check_circle_outline,
                  title: checkIn == null
                      ? l10n.homeCheckinTodo
                      : l10n.homeCheckinDone,
                ),
                const SizedBox(height: 6),
                if (checkIn == null)
                  Text(
                    l10n.homeCheckinPrompt,
                    style: theme.textTheme.bodyLarge,
                  )
                else
                  Text(_summary(context, checkIn),
                      style: theme.textTheme.bodyLarge),
                const SizedBox(height: 12),
                checkIn == null
                    ? FilledButton.tonalIcon(
                        onPressed: open,
                        icon: const Icon(Icons.bedtime_outlined),
                        label: Text(l10n.homeCheckinStart),
                      )
                    : OutlinedButton.icon(
                        onPressed: open,
                        icon: const Icon(Icons.edit),
                        label: Text(l10n.homeCheckinEdit),
                      ),
              ],
            ),
          ),
        );
      },
    );
  }

  static String _summary(BuildContext context, DailyCheckIn c) {
    final l10n = context.l10n;
    // Una frase per riga: niente frammenti concatenati (traducibilità).
    final lines = <String>[
      if (c.sleepQuality != null)
        l10n.homeCheckinSleep(
            sleepQualityLabels(l10n)[c.sleepQuality!.clamp(0, 4)]),
      if (c.sleepHours != null) l10n.homeCheckinHours(c.sleepHours!.round()),
      if (c.factorKeys.isNotEmpty) l10n.homeCheckinFactors(c.factorKeys.length),
    ];
    return lines.isEmpty ? l10n.homeCheckinRecorded : lines.join('\n');
  }
}

// ------------------------------------------------------------------ dosi

class _DosesCard extends StatelessWidget {
  const _DosesCard({required this.day});

  /// Giorno corrente, passato dalla home (aggiornato a mezzanotte).
  final DateTime day;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: careRepository,
      builder: (context, _) {
        final doses = careRepository.dosesFor(day);
        final theme = Theme.of(context);
        final l10n = context.l10n;
        return Card(
          child: Padding(
            padding: const EdgeInsetsDirectional.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _CardTitle(
                  icon: Icons.medication_outlined,
                  title: l10n.homeDosesTitle,
                ),
                const SizedBox(height: 6),
                if (doses.isEmpty) ...[
                  Text(
                    l10n.homeDosesNone,
                    style: theme.textTheme.bodyLarge,
                  ),
                  const SizedBox(height: 8),
                  TextButton.icon(
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute(
                          builder: (_) => const MedicationsScreen()),
                    ),
                    icon: const Icon(Icons.add),
                    label: Text(l10n.homeSetTherapy),
                  ),
                ] else ...[
                  for (final d in doses) _DoseRow(dose: d),
                  if (doses.any((d) => d.log?.status == DoseStatus.skipped))
                    Padding(
                      padding: const EdgeInsetsDirectional.only(top: 8),
                      child: Text(
                        l10n.homeDoseSkippedNote,
                        style: theme.textTheme.bodyMedium,
                      ),
                    ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}

class _DoseRow extends StatelessWidget {
  const _DoseRow({required this.dose});

  final ScheduledDose dose;

  String get _time => '${dose.scheduledAt.hour.toString().padLeft(2, '0')}:'
      '${dose.scheduledAt.minute.toString().padLeft(2, '0')}';

  void _log(DoseStatus status) =>
      careRepository.logDose(dose.med.id, dose.scheduledAt, status);

  Future<void> _change(BuildContext context) async {
    final status = await showModalBottomSheet<DoseStatus>(
      context: context,
      showDragHandle: true,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final s in DoseStatus.values)
              ListTile(
                minTileHeight: 64,
                leading: Icon(_statusIcon(s)),
                title: Text(context.care.doseStatus(s)),
                selected: dose.log?.status == s,
                onTap: () => Navigator.pop(ctx, s),
              ),
          ],
        ),
      ),
    );
    if (status != null) _log(status);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final log = dose.log;
    final l10n = context.l10n;
    final care = context.care;
    final name = dose.med.doseLabel.isEmpty
        ? dose.med.name
        : l10n.homeDoseNameWithDose(dose.med.name, dose.med.doseLabel);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l10n.homeDoseTimeAndName(_time, name),
              style: theme.textTheme.titleMedium
                  ?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 6),
          if (log == null)
            Row(
              children: [
                Expanded(
                  child: FilledButton.tonalIcon(
                    onPressed: () => _log(DoseStatus.taken),
                    icon: const Icon(Icons.check),
                    label: Text(care.doseStatus(DoseStatus.taken)),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => _log(DoseStatus.skipped),
                    child: Text(care.doseStatus(DoseStatus.skipped)),
                  ),
                ),
              ],
            )
          else
            Row(
              children: [
                Icon(_statusIcon(log.status)),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    care.doseStatus(log.status),
                    style: theme.textTheme.bodyLarge,
                  ),
                ),
                TextButton(
                  onPressed: () => _change(context),
                  child: Semantics(
                    label: l10n.homeDoseChangeSemantic(name, _time),
                    excludeSemantics: true,
                    child: Text(l10n.homeDoseChange),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}

IconData _statusIcon(DoseStatus s) => switch (s) {
      DoseStatus.taken => Icons.check_circle,
      DoseStatus.late => Icons.schedule,
      DoseStatus.skipped => Icons.remove_circle_outline,
    };

// ---------------------------------------------------------------- recenti

class _RecentSection extends StatelessWidget {
  const _RecentSection({this.onOpenDiary});

  final VoidCallback? onOpenDiary;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: eventRepository,
      builder: (context, _) {
        final recent =
            eventRepository.events.where((e) => !e.isDraft).take(3).toList();
        final theme = Theme.of(context);
        final l10n = context.l10n;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Semantics(
              header: true,
              child:
                  Text(l10n.homeRecentTitle, style: theme.textTheme.titleLarge),
            ),
            const SizedBox(height: 4),
            if (recent.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Text(l10n.homeRecentEmpty,
                    style: theme.textTheme.bodyLarge),
              )
            else
              for (final e in recent) _EventTile(event: e),
            if (onOpenDiary != null)
              TextButton.icon(
                onPressed: onOpenDiary,
                icon: const Icon(Icons.calendar_month),
                label: Text(l10n.homeOpenDiary),
              ),
          ],
        );
      },
    );
  }
}

class _EventTile extends StatelessWidget {
  const _EventTile({required this.event});

  final SeizureEvent event;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final witness = event.reporter == Reporter.witness;
    final l10n = context.l10n;
    final date = _formatDateTime(context, event.startedAt);
    final title = switch ((event.kind, witness)) {
      (EventKind.seizure, false) => l10n.homeEventSeizure(date),
      (EventKind.seizure, true) => l10n.homeEventSeizureWitness(date),
      (EventKind.aura, false) => l10n.homeEventAura(date),
      (EventKind.aura, true) => l10n.homeEventAuraWitness(date),
    };
    return Dismissible(
      key: ValueKey('home-${event.id}'),
      direction: DismissDirection.endToStart,
      background: Container(
        color: scheme.error,
        alignment: AlignmentDirectional.centerEnd,
        padding: const EdgeInsetsDirectional.only(end: 20),
        child: Icon(Icons.delete, color: scheme.onError),
      ),
      confirmDismiss: (_) => confirmDeleteEvent(context),
      onDismissed: (_) => eventRepository.remove(event),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(vertical: 4),
        minTileHeight: 64,
        leading: CircleAvatar(
          backgroundColor: event.isDraft
              ? scheme.secondaryContainer
              : scheme.primaryContainer,
          child: Icon(
            event.isDraft ? Icons.edit_note : Icons.check,
            color: event.isDraft
                ? scheme.onSecondaryContainer
                : scheme.onPrimaryContainer,
          ),
        ),
        title: Text(title),
        subtitle: Text(
          event.isDraft
              ? l10n.homeEventDraft
              : l10n.homeEventDetails(event.descriptorKeys.length),
        ),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => CaptureFlowScreen(
              event: event,
              // Un evento completato si apre sulla proposta finale; le bozze
              // riprendono dall'inizio.
              startAtReview: !event.isDraft,
            ),
          ),
        ),
      ),
    );
  }
}

class _CardTitle extends StatelessWidget {
  const _CardTitle({required this.icon, required this.title});

  final IconData icon;
  final String title;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Semantics(
      header: true,
      child: Row(
        children: [
          ExcludeSemantics(
            child: Icon(icon, color: theme.colorScheme.primary, size: 26),
          ),
          const SizedBox(width: 10),
          Expanded(child: Text(title, style: theme.textTheme.titleLarge)),
        ],
      ),
    );
  }
}

/// Data e ora dell'evento nel formato della lingua dell'app. In italiano
/// resta "gg/mm/aaaa hh:mm" (con gli zeri, come prima della traduzione); le
/// altre lingue usano lo stesso formato del report.
String _formatDateTime(BuildContext context, DateTime dt) {
  // Il modello numerico non dipende dai dati di lingua di intl.
  if (context.languageCode == 'it') {
    return DateFormat('dd/MM/yyyy HH:mm').format(dt);
  }
  return formatDateTime(dt, localeTagOf(context));
}
