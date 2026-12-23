import 'package:flutter/material.dart';

import '../l10n.dart';
import '../sos_screen.dart';

/// Pulsante SOS sempre visibile. Apre soltanto la schermata SOS: nessuna
/// chiamata o messaggio parte senza un secondo tocco esplicito.
class SosButton extends StatelessWidget {
  const SosButton({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return FloatingActionButton.extended(
      heroTag: 'aura-sos',
      tooltip: context.l10n.sosButtonTooltip,
      backgroundColor: scheme.error,
      foregroundColor: scheme.onError,
      onPressed: () => Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => const SosScreen()),
      ),
      icon: const Icon(Icons.sos, size: 28),
      label: Text(context.l10n.sosButtonLabel),
    );
  }
}
