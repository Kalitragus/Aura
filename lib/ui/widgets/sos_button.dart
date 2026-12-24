import 'package:flutter/material.dart';

import '../l10n.dart';
import '../sos_screen.dart';

/// Pulsante SOS nella barra in alto: sempre allo stesso posto, non copre
/// nulla. Apre soltanto la schermata SOS: nessuna chiamata o messaggio parte
/// senza un secondo tocco esplicito.
class SosButton extends StatelessWidget {
  const SosButton({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsetsDirectional.only(start: 4, end: 12),
      child: Tooltip(
        message: context.l10n.sosButtonTooltip,
        child: FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: scheme.error,
            foregroundColor: scheme.onError,
            minimumSize: const Size(76, 48),
            padding: const EdgeInsets.symmetric(horizontal: 16),
          ),
          onPressed: () => Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const SosScreen()),
          ),
          child: Text(context.l10n.sosButtonLabel),
        ),
      ),
    );
  }
}
