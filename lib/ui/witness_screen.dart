import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

import '../data/care_repository.dart';
import '../data/event_repository.dart';
import '../model/seizure_event.dart';
import '../services/emergency_service.dart';
import 'capture_flow_screen.dart';
import 'l10n.dart';
import 'widgets/first_aid.dart';

/// Modalità testimone: per chi sta assistendo a una crisi. Il cronometro parte
/// da solo all'apertura; sotto, cosa fare / cosa non fare e i pulsanti per
/// chiamare (solo su tocco).
///
/// La bozza dell'evento (testimone, con l'orario d'inizio) si salva subito
/// all'apertura: se il sistema chiude l'app durante la chiamata al 112, la
/// crisi resta nel diario fra le registrazioni da completare. Allo stop si
/// aggiunge la fine e si passa alle domande in terza persona.
class WitnessScreen extends StatefulWidget {
  const WitnessScreen({super.key});

  /// Oltre questa durata si chiama il 112 (indicazione di primo soccorso).
  static const callThreshold = Duration(minutes: 5);

  @override
  State<WitnessScreen> createState() => _WitnessScreenState();
}

class _WitnessScreenState extends State<WitnessScreen> {
  /// Bozza salvata all'apertura; il suo `startedAt` è l'inizio cronometrato.
  late SeizureEvent _event;
  late final Timer _ticker;
  Duration _elapsed = Duration.zero;
  bool _stopped = false;
  bool _announcedThreshold = false;

  @override
  void initState() {
    super.initState();
    _event = eventRepository.quickCapture(
      kind: EventKind.seizure,
      reporter: Reporter.witness,
    );
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) => _tick());
    // Lo schermo del testimone non deve spegnersi mentre cronometra.
    WakelockPlus.enable().catchError((_) {});
  }

  @override
  void dispose() {
    _ticker.cancel();
    WakelockPlus.disable().catchError((_) {});
    super.dispose();
  }

  void _tick() {
    if (_stopped || !mounted) return;
    setState(() => _elapsed = DateTime.now().difference(_event.startedAt));
    if (_overThreshold && !_announcedThreshold) {
      _announcedThreshold = true;
      // Per chi usa lo screen reader: l'avviso viene anche letto.
      SemanticsService.sendAnnouncement(
        View.of(context),
        context.l10n.witnessOverThreshold,
        Directionality.of(context),
      );
    }
  }

  bool get _overThreshold => _elapsed >= WitnessScreen.callThreshold;

  /// Il cronometro è partito tardi: sposta l'inizio indietro di 30 secondi.
  /// `startedAt` è immutabile: si sostituisce la bozza (stesso id) e si salva.
  void _startedEarlier() {
    final e = _event;
    final moved = SeizureEvent(
      id: e.id,
      kind: e.kind,
      startedAt: e.startedAt.subtract(const Duration(seconds: 30)),
      status: e.status,
      descriptorKeys: e.descriptorKeys,
      endedAt: e.endedAt,
      note: e.note,
      reporter: e.reporter,
      contextKeys: e.contextKeys,
    );
    eventRepository.update(moved);
    setState(() {
      _event = moved;
      _elapsed = DateTime.now().difference(moved.startedAt);
    });
  }

  /// [failure] è la frase intera da mostrare se il telefono non si apre.
  Future<void> _call(String phone, String failure) async {
    final ok = await emergencyService.call(phone);
    if (!ok && mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(failure)));
    }
  }

  void _stop() {
    if (_stopped) return;
    setState(() => _stopped = true);
    final event = _event..endedAt = DateTime.now();
    eventRepository.update(event);
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => CaptureFlowScreen(event: event)),
    );
  }

  /// Uscire per errore non deve far perdere il tempo misurato.
  Future<void> _confirmExit() async {
    final choice = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(ctx.l10n.witnessExitTitle),
        content: Text(ctx.l10n.witnessExitBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, 'stay'),
            child: Text(ctx.l10n.witnessExitContinue),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, 'discard'),
            child: Text(ctx.l10n.witnessExitDiscard),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, 'stop'),
            child: Text(ctx.l10n.witnessExitStop),
          ),
        ],
      ),
    );
    if (!mounted) return;
    if (choice == 'stop') {
      _stop();
    } else if (choice == 'discard') {
      _stopped = true;
      // Uscita voluta: la bozza creata all'apertura non resta nel diario.
      eventRepository.remove(_event);
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final over = _overThreshold;
    final l10n = context.l10n;
    return PopScope(
      canPop: _stopped,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _confirmExit();
      },
      child: Scaffold(
        backgroundColor: over ? scheme.errorContainer : null,
        appBar: AppBar(
          title: Text(l10n.witnessTitle),
          backgroundColor: over ? scheme.errorContainer : null,
        ),
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsetsDirectional.fromSTEB(20, 8, 20, 32),
            children: [
              _Timer(elapsed: _elapsed, over: over),
              if (over) ...[
                const SizedBox(height: 12),
                const _ThresholdAlert(),
              ],
              const SizedBox(height: 8),
              Align(
                child: TextButton.icon(
                  onPressed: _startedEarlier,
                  icon: const Icon(Icons.history),
                  label: Text(l10n.witnessStartedEarlier),
                ),
              ),
              const SizedBox(height: 8),
              FilledButton.icon(
                onPressed: _stop,
                icon: const Icon(Icons.stop_circle_outlined, size: 30),
                label: Text(l10n.witnessStop),
              ),
              const SizedBox(height: 16),
              _CallButtons(onCall: _call, emphasize112: over),
              const SizedBox(height: 24),
              const FirstAidGuide(),
            ],
          ),
        ),
      ),
    );
  }
}

class _Timer extends StatelessWidget {
  const _Timer({required this.elapsed, required this.over});

  final Duration elapsed;
  final bool over;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final m = elapsed.inMinutes.toString().padLeft(2, '0');
    final s = (elapsed.inSeconds % 60).toString().padLeft(2, '0');
    final color =
        over ? theme.colorScheme.onErrorContainer : theme.colorScheme.onSurface;
    final l10n = context.l10n;
    return Semantics(
      label: l10n.witnessDurationSemantic(formatDuration(l10n, elapsed)),
      excludeSemantics: true,
      child: Column(
        children: [
          Text(l10n.witnessDuration, style: theme.textTheme.titleMedium),
          FittedBox(
            child: Text(
              '$m:$s',
              style: theme.textTheme.displayLarge?.copyWith(
                fontSize: 96,
                fontWeight: FontWeight.w700,
                color: color,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ),
          Text(
            over ? l10n.witnessOverFiveMinutes : l10n.witnessTimerStarted,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyLarge?.copyWith(
              color: color,
              fontWeight: over ? FontWeight.w700 : null,
            ),
          ),
        ],
      ),
    );
  }
}

class _ThresholdAlert extends StatelessWidget {
  const _ThresholdAlert();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      liveRegion: true,
      child: Container(
        padding: const EdgeInsetsDirectional.all(16),
        decoration: BoxDecoration(
          color: scheme.error,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Icon(Icons.warning_amber_rounded, color: scheme.onError, size: 40),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                context.l10n.witnessOverThreshold,
                style: TextStyle(
                  color: scheme.onError,
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// 112 + contatti di emergenza. Ogni chiamata parte solo dal tocco.
class _CallButtons extends StatelessWidget {
  const _CallButtons({required this.onCall, required this.emphasize112});

  final Future<void> Function(String phone, String failure) onCall;
  final bool emphasize112;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final l10n = context.l10n;
    return ListenableBuilder(
      listenable: careRepository,
      builder: (context, _) {
        final contacts = careRepository.contacts;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            FilledButton.icon(
              style: FilledButton.styleFrom(
                backgroundColor: scheme.error,
                foregroundColor: scheme.onError,
                minimumSize: Size.fromHeight(emphasize112 ? 80 : 64),
              ),
              onPressed: () => onCall(
                EmergencyService.emergencyNumber,
                l10n.witnessCall112Failed,
              ),
              icon: const Icon(Icons.local_phone, size: 28),
              label: Text(l10n.witnessCall112),
            ),
            for (final c in contacts) ...[
              const SizedBox(height: 10),
              OutlinedButton.icon(
                onPressed: () => onCall(
                  c.phone,
                  l10n.witnessCallContactFailed(c.name),
                ),
                icon: const Icon(Icons.call),
                label: Text(
                  c.relation == null || c.relation!.trim().isEmpty
                      ? l10n.witnessCallContact(c.name)
                      : l10n.witnessCallContactRelation(
                          c.name, c.relation!.trim()),
                ),
              ),
            ],
          ],
        );
      },
    );
  }
}
