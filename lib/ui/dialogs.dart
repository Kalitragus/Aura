import 'package:flutter/material.dart';

import 'l10n.dart';

/// Locale corrente dell'app (per `intl`: date, numeri, plurali).
String localeTagOf(BuildContext context) =>
    Localizations.maybeLocaleOf(context)?.toLanguageTag() ?? 'it';

/// Conferma prima di eliminare un evento (crisi o aura). I dati sono
/// delicati: mai cancellare senza un passaggio esplicito.
Future<bool> confirmDeleteEvent(BuildContext context) => confirmDelete(
      context,
      title: context.l10n.commonDeleteEventTitle,
      message: context.l10n.commonDeleteEventMessage,
    );

/// Dialog di conferma generico per ogni eliminazione (farmaci, contatti…).
/// Pulsanti grandi, "Annulla" a sinistra e mai preselezionata l'azione
/// distruttiva: chi la usa può essere confuso o poco coordinato.
/// Senza [confirmLabel] il pulsante dice "Elimina" nella lingua dell'app.
Future<bool> confirmDelete(
  BuildContext context, {
  required String title,
  required String message,
  String? confirmLabel,
}) async {
  final res = await showDialog<bool>(
    context: context,
    builder: (ctx) {
      final scheme = Theme.of(ctx).colorScheme;
      return AlertDialog(
        title: Text(title),
        content: Text(message),
        actionsPadding: const EdgeInsetsDirectional.fromSTEB(16, 0, 16, 16),
        actions: [
          TextButton(
            style: TextButton.styleFrom(minimumSize: const Size(96, 52)),
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(ctx.l10n.commonCancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              minimumSize: const Size(96, 52),
              backgroundColor: scheme.error,
              foregroundColor: scheme.onError,
            ),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(confirmLabel ?? ctx.l10n.commonDelete),
          ),
        ],
      );
    },
  );
  return res ?? false;
}
