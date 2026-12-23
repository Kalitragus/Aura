import 'package:flutter/material.dart';

import '../../data/settings_repository.dart';
import '../l10n.dart';

/// Istruzioni prudenti di primo soccorso per chi assiste a una crisi
/// convulsiva. Sono un promemoria per un non sanitario, non un protocollo
/// medico: le istruzioni personali (scritte dall'utente col suo medico)
/// vengono mostrate per prime. Verificate con MedGemma locale (seconda
/// opinione) e con le indicazioni correnti di primo soccorso.
///
/// Regola chiave: la posizione laterale di sicurezza va **dopo** la fine delle
/// scosse; durante la crisi si protegge la testa e non si trattiene.
///
/// I testi sono nell'ARB (`firstAid…`, frammento `cattura_it.arb`), copiati
/// parola per parola dalla versione verificata: le traduzioni vanno
/// ricontrollate con MedGemma.
List<String> firstAidDo(AppLocalizations l) => [
      l.firstAidDo1,
      l.firstAidDo2,
      l.firstAidDo3,
      l.firstAidDo4,
      l.firstAidDo5,
      l.firstAidDo6,
    ];

List<String> firstAidDont(AppLocalizations l) => [
      l.firstAidDont1,
      l.firstAidDont2,
      l.firstAidDont3,
    ];

/// Ogni voce è una frase completa (traducibile da sola), non il seguito del
/// titolo della sezione.
List<String> firstAidCall112(AppLocalizations l) => [
      l.firstAidCall1,
      l.firstAidCall2,
      l.firstAidCall3,
      l.firstAidCall4,
    ];

/// Blocco "indicazioni personali" + "cosa fare / cosa non fare / quando
/// chiamare il 112". Le indicazioni personali arrivano da
/// `settingsRepository.settings.emergencyInstructions` e vengono ridisegnate
/// quando cambiano.
class FirstAidGuide extends StatelessWidget {
  const FirstAidGuide({super.key, this.showPersonal = true});

  final bool showPersonal;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: settingsRepository,
      builder: (context, _) {
        final personal =
            settingsRepository.settings.emergencyInstructions.trim();
        final l10n = context.l10n;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (showPersonal && personal.isNotEmpty) ...[
              _Section(
                icon: Icons.person_pin,
                title: l10n.firstAidPersonalTitle,
                children: [_Line(text: personal, icon: Icons.notes)],
              ),
              const SizedBox(height: 16),
            ],
            _Section(
              icon: Icons.check_circle_outline,
              title: l10n.firstAidDoTitle,
              children: [
                for (final t in firstAidDo(l10n))
                  _Line(text: t, icon: Icons.check),
              ],
            ),
            const SizedBox(height: 16),
            _Section(
              icon: Icons.block,
              title: l10n.firstAidDontTitle,
              children: [
                for (final t in firstAidDont(l10n))
                  _Line(text: t, icon: Icons.close),
              ],
            ),
            const SizedBox(height: 16),
            _Section(
              icon: Icons.local_phone,
              title: l10n.firstAidCall112Title,
              children: [
                for (final t in firstAidCall112(l10n))
                  _Line(text: t, icon: Icons.priority_high),
              ],
            ),
          ],
        );
      },
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({
    required this.icon,
    required this.title,
    required this.children,
  });

  final IconData icon;
  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsetsDirectional.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Semantics(
              header: true,
              child: Row(
                children: [
                  Icon(icon, color: theme.colorScheme.primary),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(title, style: theme.textTheme.titleLarge),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            ...children,
          ],
        ),
      ),
    );
  }
}

class _Line extends StatelessWidget {
  const _Line({required this.text, required this.icon});

  final String text;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ExcludeSemantics(
            child: Icon(icon, size: 22, color: theme.colorScheme.onSurface),
          ),
          const SizedBox(width: 10),
          Expanded(child: Text(text, style: theme.textTheme.bodyLarge)),
        ],
      ),
    );
  }
}
