import 'package:flutter/material.dart';

import 'pictogram.dart';

/// Chip grande, ad alto contatto, adatto a dita imprecise. Lo stato
/// selezionato è sempre doppio: icona (cerchio vuoto / spunta) + peso del
/// testo, mai il solo colore. Per lo screen reader è un toggle con stato.
class BigChoiceChip extends StatelessWidget {
  const BigChoiceChip({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
    this.semanticHint,
    this.leading,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  /// Testo aggiuntivo letto dallo screen reader (es. "suggerito dal testo").
  final String? semanticHint;

  /// Icona opzionale al posto del cerchio (es. suggerimenti).
  final IconData? leading;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      button: true,
      toggled: selected,
      hint: semanticHint,
      excludeSemantics: true,
      label: label,
      onTap: onTap,
      child: Material(
        color: selected ? scheme.primaryContainer : scheme.surfaceContainerLow,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: BorderSide(
            color: selected ? scheme.primary : scheme.outline,
            width: selected ? 2 : 1,
          ),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            constraints: const BoxConstraints(minHeight: 56),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  selected
                      ? Icons.check_circle
                      : (leading ?? Icons.circle_outlined),
                  size: 24,
                  color: selected ? scheme.primary : scheme.onSurfaceVariant,
                ),
                const SizedBox(width: 10),
                // Nessuna larghezza fissa: le traduzioni possono essere più
                // lunghe; il testo va a capo dentro la larghezza disponibile.
                Flexible(
                  child: Text(
                    label,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: selected ? FontWeight.w700 : FontWeight.w400,
                      color: selected
                          ? scheme.onPrimaryContainer
                          : scheme.onSurface,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Risposta con figura e testo. Come [BigChoiceChip], lo stato selezionato è
/// doppio: bordo e spunta, mai il solo colore.
class PictogramChoice extends StatelessWidget {
  const PictogramChoice({
    super.key,
    required this.pictogram,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final Pictogram pictogram;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      button: true,
      toggled: selected,
      excludeSemantics: true,
      label: label,
      onTap: onTap,
      child: Material(
        color: selected ? scheme.primaryContainer : scheme.surfaceContainerLow,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(
            color: selected ? scheme.primary : scheme.outline,
            width: selected ? 3 : 1,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Stack(
            alignment: Alignment.topCenter,
            children: [
              Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    PictogramView(
                      pictogram,
                      color: selected ? scheme.onPrimaryContainer : null,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      label,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        height: 1.3,
                        fontWeight:
                            selected ? FontWeight.w700 : FontWeight.w500,
                        color: selected
                            ? scheme.onPrimaryContainer
                            : scheme.onSurface,
                      ),
                    ),
                  ],
                ),
              ),
              if (selected)
                PositionedDirectional(
                  top: 8,
                  end: 8,
                  child:
                      Icon(Icons.check_circle, size: 28, color: scheme.primary),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
