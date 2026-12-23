import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../data/care_repository.dart';
import '../data/settings_repository.dart';
import '../model/care.dart';
import '../services/emergency_service.dart';
import 'dialogs.dart';
import 'l10n.dart';
import 'sos_screen.dart';

/// **Contatti & SOS**: persone da chiamare (solo su tocco) e istruzioni per
/// chi soccorre, mostrate nella schermata SOS e in modalità testimone.
class ContactsScreen extends StatelessWidget {
  const ContactsScreen({super.key});

  Future<void> _edit(BuildContext context, [EmergencyContact? c]) async {
    final saved = await showDialog<EmergencyContact>(
      context: context,
      builder: (_) => _ContactDialog(initial: c),
    );
    if (saved != null) careRepository.upsertContact(saved);
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final l = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l.contactsTitle)),
      body: SafeArea(
        child: ListenableBuilder(
          listenable: careRepository,
          builder: (context, _) {
            final contacts = careRepository.contacts;
            return ListView(
              padding: const EdgeInsetsDirectional.fromSTEB(12, 8, 12, 32),
              children: [
                FilledButton.icon(
                  style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(60),
                    backgroundColor: Theme.of(context).colorScheme.error,
                    foregroundColor: Theme.of(context).colorScheme.onError,
                  ),
                  onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const SosScreen()),
                  ),
                  icon: const Icon(Icons.sos, size: 28),
                  label: Text(l.contactsOpenSos),
                ),
                const SizedBox(height: 8),
                Text(l.contactsCallsNote, style: t.bodyMedium),
                const SizedBox(height: 20),
                Semantics(
                  header: true,
                  child: Text(l.contactsHeader, style: t.titleLarge),
                ),
                const SizedBox(height: 8),
                if (contacts.isEmpty)
                  Padding(
                    padding: const EdgeInsetsDirectional.symmetric(vertical: 8),
                    child: Text(
                      l.contactsEmpty,
                      style: t.bodyLarge,
                    ),
                  )
                else
                  for (final c in contacts)
                    _ContactCard(contact: c, onEdit: () => _edit(context, c)),
                const SizedBox(height: 8),
                OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                      minimumSize: const Size.fromHeight(56)),
                  onPressed: () => _edit(context),
                  icon: const Icon(Icons.person_add_alt_1),
                  label: Text(l.contactsAdd),
                ),
                const SizedBox(height: 28),
                const _InstructionsEditor(),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _ContactCard extends StatelessWidget {
  const _ContactCard({required this.contact, required this.onEdit});

  final EmergencyContact contact;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final relation = contact.relation?.trim();
    final l = context.l10n;
    return Card(
      margin: const EdgeInsetsDirectional.only(bottom: 8),
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(16, 10, 8, 10),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(contact.name,
                      style: Theme.of(context).textTheme.titleMedium),
                  if (relation != null && relation.isNotEmpty)
                    Text(relation,
                        style: Theme.of(context).textTheme.bodyMedium),
                  // I numeri di telefono restano sempre da sinistra a destra.
                  Text(contact.phone,
                      textDirection: TextDirection.ltr,
                      style: Theme.of(context).textTheme.bodyMedium),
                ],
              ),
            ),
            IconButton(
              tooltip: l.contactsCall(contact.name),
              iconSize: 28,
              constraints: const BoxConstraints(minWidth: 52, minHeight: 52),
              icon: Icon(Icons.call, color: scheme.primary),
              onPressed: () async {
                final messenger = ScaffoldMessenger.of(context);
                final ok = await emergencyService.call(contact.phone);
                if (!ok) {
                  messenger.showSnackBar(
                      SnackBar(content: Text(l.contactsCallFailed)));
                }
              },
            ),
            IconButton(
              tooltip: l.contactsEditTooltip(contact.name),
              iconSize: 28,
              constraints: const BoxConstraints(minWidth: 52, minHeight: 52),
              icon: const Icon(Icons.edit_outlined),
              onPressed: onEdit,
            ),
            IconButton(
              tooltip: l.contactsDeleteTooltip(contact.name),
              iconSize: 28,
              constraints: const BoxConstraints(minWidth: 52, minHeight: 52),
              icon: Icon(Icons.delete_outline, color: scheme.error),
              onPressed: () async {
                final ok = await confirmDelete(
                  context,
                  title: l.contactsDeleteTitle(contact.name),
                  message: l.contactsDeleteMessage,
                );
                if (ok) careRepository.removeContact(contact.id);
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _ContactDialog extends StatefulWidget {
  const _ContactDialog({this.initial});

  final EmergencyContact? initial;

  @override
  State<_ContactDialog> createState() => _ContactDialogState();
}

class _ContactDialogState extends State<_ContactDialog> {
  late final _name = TextEditingController(text: widget.initial?.name ?? '');
  late final _phone = TextEditingController(text: widget.initial?.phone ?? '');
  late final _relation =
      TextEditingController(text: widget.initial?.relation ?? '');
  String? _nameError;
  String? _phoneError;

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    _relation.dispose();
    super.dispose();
  }

  void _save() {
    final name = _name.text.trim();
    final phone = _phone.text.trim();
    final digits = phone.replaceAll(RegExp(r'[^0-9]'), '');
    final l = context.l10n;
    setState(() {
      _nameError = name.isEmpty ? l.contactsNameRequired : null;
      _phoneError = digits.length < 3 ? l.contactsPhoneRequired : null;
    });
    if (_nameError != null || _phoneError != null) return;
    final relation = _relation.text.trim();
    Navigator.of(context).pop(EmergencyContact(
      id: widget.initial?.id ??
          DateTime.now().microsecondsSinceEpoch.toString(),
      name: name,
      phone: phone,
      relation: relation.isEmpty ? null : relation,
    ));
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return AlertDialog(
      title: Text(widget.initial == null ? l.contactsNew : l.contactsEdit),
      scrollable: true,
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _name,
            textCapitalization: TextCapitalization.words,
            decoration: InputDecoration(
              labelText: l.contactsNameLabel,
              errorText: _nameError,
              border: const OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _phone,
            keyboardType: TextInputType.phone,
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'[0-9+ ]')),
            ],
            decoration: InputDecoration(
              labelText: l.contactsPhoneLabel,
              errorText: _phoneError,
              border: const OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _relation,
            textCapitalization: TextCapitalization.sentences,
            decoration: InputDecoration(
              labelText: l.contactsRelationLabel,
              hintText: l.contactsRelationHint,
              border: const OutlineInputBorder(),
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          style: TextButton.styleFrom(minimumSize: const Size(96, 52)),
          onPressed: () => Navigator.pop(context),
          child: Text(l.commonCancel),
        ),
        FilledButton(
          style: FilledButton.styleFrom(minimumSize: const Size(96, 52)),
          onPressed: _save,
          child: Text(l.commonSave),
        ),
      ],
    );
  }
}

/// Campo "istruzioni per chi mi soccorre": salvataggio automatico (con una
/// breve attesa per non scrivere a ogni tasto) e pulsante esplicito.
class _InstructionsEditor extends StatefulWidget {
  const _InstructionsEditor();

  @override
  State<_InstructionsEditor> createState() => _InstructionsEditorState();
}

class _InstructionsEditorState extends State<_InstructionsEditor> {
  late final _controller = TextEditingController(
      text: settingsRepository.settings.emergencyInstructions);
  Timer? _debounce;
  bool _dirty = false;

  void _onChanged(String _) {
    _dirty = true;
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 900), _save);
  }

  void _save() {
    _debounce?.cancel();
    if (!_dirty) return;
    _dirty = false;
    final text = _controller.text.trim();
    settingsRepository.update((s) => s.emergencyInstructions = text);
  }

  @override
  void dispose() {
    _debounce?.cancel();
    if (_dirty) {
      final text = _controller.text.trim();
      // Dopo lo smontaggio dell'albero: niente notifiche durante dispose.
      scheduleMicrotask(() =>
          settingsRepository.update((s) => s.emergencyInstructions = text));
    }
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final l = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Semantics(
          header: true,
          child: Text(l.contactsInstructionsHeader, style: t.titleLarge),
        ),
        const SizedBox(height: 4),
        Text(l.contactsInstructionsIntro, style: t.bodyMedium),
        const SizedBox(height: 10),
        TextField(
          controller: _controller,
          minLines: 4,
          maxLines: 10,
          textCapitalization: TextCapitalization.sentences,
          onChanged: _onChanged,
          decoration: InputDecoration(
            border: const OutlineInputBorder(),
            hintText: l.contactsInstructionsHint,
            hintMaxLines: 4,
          ),
        ),
        const SizedBox(height: 10),
        FilledButton.tonalIcon(
          style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
          onPressed: () {
            _dirty = true;
            _save();
            FocusScope.of(context).unfocus();
            ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(l.contactsInstructionsSaved)));
          },
          icon: const Icon(Icons.save_outlined),
          label: Text(l.contactsInstructionsSave),
        ),
      ],
    );
  }
}
