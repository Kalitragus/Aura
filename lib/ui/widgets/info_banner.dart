import 'package:flutter/material.dart';

/// Riquadro informativo con icona + testo (mai solo colore). Usato per il
/// disclaimer "proposta automatica, da confermare col medico" (testo da
/// `context.care.shortDisclaimer`, condiviso col report PDF) e per gli
/// avvisi gentili.
class InfoBanner extends StatelessWidget {
  const InfoBanner({
    super.key,
    required this.text,
    this.icon = Icons.info_outline,
    this.tone = InfoTone.neutral,
  });

  final String text;
  final IconData icon;
  final InfoTone tone;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final (bg, fg) = switch (tone) {
      InfoTone.neutral => (
          scheme.tertiaryContainer,
          scheme.onTertiaryContainer
        ),
      InfoTone.calm => (scheme.secondaryContainer, scheme.onSecondaryContainer),
      InfoTone.alert => (scheme.errorContainer, scheme.onErrorContainer),
    };
    return Semantics(
      container: true,
      liveRegion: tone == InfoTone.alert,
      child: Container(
        padding: const EdgeInsetsDirectional.all(14),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: fg.withValues(alpha: 0.6), width: 1.5),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ExcludeSemantics(child: Icon(icon, color: fg)),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                text,
                style:
                    Theme.of(context).textTheme.bodyLarge?.copyWith(color: fg),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

enum InfoTone { neutral, calm, alert }
