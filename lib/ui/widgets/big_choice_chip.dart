import 'package:flutter/material.dart';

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
      child: Material(
        color:
            selected ? scheme.primaryContainer : scheme.surfaceContainerHighest,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: BorderSide(
            color: selected ? scheme.primary : scheme.outlineVariant,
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
                      fontSize: 17,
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
