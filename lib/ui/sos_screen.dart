import 'package:flutter/material.dart';

import '../data/care_repository.dart';
import '../data/settings_repository.dart';
import '../model/care.dart';
import '../services/emergency_service.dart';
import 'contacts_screen.dart';
import 'l10n.dart';
import 'settings_screen.dart';
import 'widgets/first_aid.dart';

/// SOS: chiamare il 112, chiamare o scrivere ai contatti, e le indicazioni da
/// mostrare a chi soccorre. Nessun invio automatico: ogni azione è un tocco.
class SosScreen extends StatelessWidget {
  const SosScreen({super.key});

  Future<void> _run(
    BuildContext context,
    Future<bool> Function() action,
    String failure,
  ) async {
    final messenger = ScaffoldMessenger.of(context);
    final ok = await action();
    if (!ok) {
      messenger.showSnackBar(SnackBar(content: Text(failure)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.sosTitle)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsetsDirectional.fromSTEB(20, 8, 20, 32),
          children: [
            Text(
              l10n.sosIntro,
              style: theme.textTheme.bodyLarge,
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              style: FilledButton.styleFrom(
                backgroundColor: scheme.error,
                foregroundColor: scheme.onError,
                minimumSize: const Size.fromHeight(88),
                textStyle:
                    const TextStyle(fontSize: 26, fontWeight: FontWeight.w800),
              ),
              onPressed: () => _run(
                context,
                () => emergencyService.call(EmergencyService.emergencyNumber),
                l10n.sosCall112Failed,
              ),
              icon: const Icon(Icons.local_phone, size: 34),
              label: Text(l10n.sosCall112),
            ),
            const SizedBox(height: 24),
            _ContactsBlock(onRun: _run),
            const SizedBox(height: 24),
            Semantics(
              header: true,
              child: Text(l10n.sosRescuerHeading,
                  style: theme.textTheme.headlineSmall),
            ),
            const SizedBox(height: 4),
            Text(
              l10n.sosRescuerIntro,
              style: theme.textTheme.bodyLarge,
            ),
            const SizedBox(height: 12),
            const _RescuerInstructions(),
            const SizedBox(height: 16),
            const FirstAidGuide(showPersonal: false),
          ],
        ),
      ),
    );
  }
}

class _ContactsBlock extends StatelessWidget {
  const _ContactsBlock({required this.onRun});

  final Future<void> Function(
    BuildContext context,
    Future<bool> Function() action,
    String failure,
  ) onRun;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = context.l10n;
    return ListenableBuilder(
      listenable: careRepository,
      builder: (context, _) {
        final contacts = careRepository.contacts;
        if (contacts.isEmpty) {
          return Card(
            child: Padding(
              padding: const EdgeInsetsDirectional.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Semantics(
                    header: true,
                    child: Text(l10n.sosNoContactsTitle,
                        style: theme.textTheme.titleLarge),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    l10n.sosNoContactsBody,
                    style: theme.textTheme.bodyLarge,
                  ),
                  const SizedBox(height: 12),
                  FilledButton.tonalIcon(
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const ContactsScreen()),
                    ),
                    icon: const Icon(Icons.person_add),
                    label: Text(l10n.sosAddContact),
                  ),
                ],
              ),
            ),
          );
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Semantics(
              header: true,
              child: Text(l10n.sosContactsTitle,
                  style: theme.textTheme.titleLarge),
            ),
            const SizedBox(height: 8),
            for (final c in contacts) ...[
              _ContactCard(contact: c, onRun: onRun),
              const SizedBox(height: 10),
            ],
          ],
        );
      },
    );
  }
}

class _ContactCard extends StatelessWidget {
  const _ContactCard({required this.contact, required this.onRun});

  final EmergencyContact contact;
  final Future<void> Function(
    BuildContext context,
    Future<bool> Function() action,
    String failure,
  ) onRun;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final relation = contact.relation?.trim() ?? '';
    final l10n = context.l10n;
    return Card(
      child: Padding(
        padding: const EdgeInsetsDirectional.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              relation.isEmpty
                  ? contact.name
                  : l10n.sosContactNameRelation(contact.name, relation),
              style: theme.textTheme.titleLarge,
            ),
            Text(contact.phone, style: theme.textTheme.bodyLarge),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: FilledButton.icon(
                    onPressed: () => onRun(
                      context,
                      () => emergencyService.call(contact.phone),
                      l10n.sosCallContactFailed(contact.name),
                    ),
                    icon: const Icon(Icons.call),
                    label: Semantics(
                      label: l10n.sosCallContactSemantic(contact.name),
                      excludeSemantics: true,
                      child: Text(l10n.sosCallContact),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => onRun(
                      context,
                      // Testo dell'SMS precompilato: l'utente lo vede e lo
                      // invia lui dall'app messaggi, Aura non manda nulla.
                      () =>
                          emergencyService.sms(contact.phone, l10n.sosSmsBody),
                      l10n.sosSmsFailed(contact.name),
                    ),
                    icon: const Icon(Icons.sms_outlined),
                    label: Semantics(
                      label: l10n.sosSmsSemantic(contact.name),
                      excludeSemantics: true,
                      child: Text(l10n.sosSms),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Le indicazioni personali dell'utente (dalle impostazioni) oppure un testo
/// breve e prudente, più il collegamento per scriverle.
class _RescuerInstructions extends StatelessWidget {
  const _RescuerInstructions();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListenableBuilder(
      listenable: settingsRepository,
      builder: (context, _) {
        final personal =
            settingsRepository.settings.emergencyInstructions.trim();
        final l10n = context.l10n;
        return Card(
          child: Padding(
            padding: const EdgeInsetsDirectional.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Semantics(
                  header: true,
                  child: Text(
                    personal.isEmpty
                        ? l10n.sosGeneralInstructionsTitle
                        : l10n.sosPersonalInstructionsTitle,
                    style: theme.textTheme.titleLarge,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  personal.isEmpty ? l10n.firstAidRescuerFallback : personal,
                  style: theme.textTheme.bodyLarge?.copyWith(fontSize: 20),
                ),
                if (personal.isEmpty) ...[
                  const SizedBox(height: 12),
                  TextButton.icon(
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const SettingsScreen()),
                    ),
                    icon: const Icon(Icons.edit),
                    label: Text(l10n.sosWriteInstructions),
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
