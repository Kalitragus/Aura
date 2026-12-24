import 'package:flutter/material.dart';

/// Tema di Aura. L'accessibilità qui non è un extra, è il requisito centrale:
/// l'app si usa anche in stato post-critico (confusione, stanchezza, poca
/// coordinazione). Quindi target touch ampi (56–64 dp), testo leggibile,
/// contrasto alto a richiesta e nessuna informazione affidata al solo colore.
///
/// Viola (`#6A3EA1`): colore simbolo della consapevolezza sull'epilessia.
/// Famiglie di ripiego dichiarate nel pubspec (assets/fonts), in ordine.
const List<String> auraFontFallback = [
  'NotoSans',
  'NotoSansArabic',
];

class AuraTheme {
  AuraTheme._();

  static const Color seed = Color(0xFF6A3EA1);

  /// Altezza minima dei pulsanti principali.
  static const double primaryTarget = 64;

  /// Altezza minima di ogni altro elemento toccabile.
  static const double minTarget = 56;

  static ThemeData light({bool highContrast = false}) =>
      _build(Brightness.light, highContrast);

  static ThemeData dark({bool highContrast = false}) =>
      _build(Brightness.dark, highContrast);

  static ThemeData _build(Brightness brightness, bool highContrast) {
    final isDark = brightness == Brightness.dark;
    var scheme = ColorScheme.fromSeed(
      seedColor: seed,
      brightness: brightness,
      contrastLevel: highContrast ? 1.0 : 0.0,
    );
    if (!isDark && !highContrast) {
      // `fromSeed` spegne il viola: qui si usa proprio il colore simbolo.
      scheme = scheme.copyWith(primary: seed, onPrimary: Colors.white);
    }
    if (highContrast) {
      // Superfici pure e testo pieno: il massimo contrasto possibile.
      scheme = scheme.copyWith(
        surface: isDark ? Colors.black : Colors.white,
        onSurface: isDark ? Colors.white : Colors.black,
        onSurfaceVariant: isDark ? Colors.white : Colors.black,
        outline: isDark ? Colors.white : Colors.black,
      );
    }

    final borderWidth = highContrast ? 2.5 : 1.5;
    final radius = BorderRadius.circular(18);
    const bigLabel = TextStyle(
      fontFamily: 'NotoSans',
      fontFamilyFallback: auraFontFallback,
      fontSize: 20,
      fontWeight: FontWeight.w600,
    );
    const label = TextStyle(
      fontFamily: 'NotoSans',
      fontFamilyFallback: auraFontFallback,
      fontSize: 18,
      fontWeight: FontWeight.w600,
    );

    final base = ThemeData(
      colorScheme: scheme,
      useMaterial3: true,
      materialTapTargetSize: MaterialTapTargetSize.padded,
      visualDensity: VisualDensity.standard,
      // Font Noto inclusi come asset (pubspec): coprono latino, cirillico e
      // arabo senza che il web scarichi font di ripiego a runtime.
      // Font incluso: sul web Flutter altrimenti scaricherebbe Roboto.
      fontFamily: 'NotoSans',
      fontFamilyFallback: auraFontFallback,
    );

    return base.copyWith(
      appBarTheme: const AppBarTheme(centerTitle: false),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(64, primaryTarget),
          textStyle: bigLabel,
          shape: RoundedRectangleBorder(borderRadius: radius),
          side: highContrast
              ? BorderSide(color: scheme.onSurface, width: borderWidth)
              : null,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(64, primaryTarget),
          textStyle: label,
          shape: RoundedRectangleBorder(borderRadius: radius),
          side: BorderSide(
            color: highContrast ? scheme.onSurface : scheme.outline,
            width: borderWidth,
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          minimumSize: const Size(56, minTarget),
          textStyle: label,
          shape: RoundedRectangleBorder(borderRadius: radius),
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          minimumSize: const Size(minTarget, minTarget),
          iconSize: 28,
        ),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        extendedSizeConstraints:
            BoxConstraints(minHeight: minTarget + 8, minWidth: 96),
        extendedTextStyle: bigLabel,
        sizeConstraints: BoxConstraints.tightFor(
            width: minTarget + 8, height: minTarget + 8),
      ),
      navigationBarTheme: NavigationBarThemeData(
        height: 80,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        backgroundColor: highContrast ? scheme.surface : null,
        indicatorColor: highContrast ? scheme.primary : null,
        iconTheme: WidgetStateProperty.resolveWith(
          (states) => IconThemeData(
            size: 28,
            color: highContrast && states.contains(WidgetState.selected)
                ? scheme.onPrimary
                : null,
          ),
        ),
        labelTextStyle: WidgetStateProperty.resolveWith(
          (states) => TextStyle(
            fontFamily: 'NotoSans',
            fontFamilyFallback: auraFontFallback,
            fontSize: 15,
            letterSpacing: 0,
            color: scheme.onSurface,
            fontWeight: states.contains(WidgetState.selected)
                ? FontWeight.w700
                : FontWeight.w500,
          ),
        ),
      ),
      cardTheme: CardThemeData(
        elevation: highContrast ? 0 : 1,
        shape: RoundedRectangleBorder(
          borderRadius: radius,
          side: highContrast
              ? BorderSide(color: scheme.onSurface, width: borderWidth)
              : BorderSide.none,
        ),
        margin: EdgeInsets.zero,
      ),
      chipTheme: base.chipTheme.copyWith(
        labelStyle: const TextStyle(
          fontFamily: 'NotoSans',
          fontFamilyFallback: auraFontFallback,
          fontSize: 17,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        side: highContrast
            ? BorderSide(color: scheme.onSurface, width: borderWidth)
            : null,
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(borderRadius: radius),
        enabledBorder: OutlineInputBorder(
          borderRadius: radius,
          borderSide: BorderSide(
            color: highContrast ? scheme.onSurface : scheme.outline,
            width: highContrast ? borderWidth : 1,
          ),
        ),
        contentPadding: const EdgeInsets.all(16),
      ),
      listTileTheme: const ListTileThemeData(minVerticalPadding: 12),
      dividerTheme: DividerThemeData(
        thickness: highContrast ? 1.5 : 1,
        color: highContrast ? scheme.onSurface : null,
      ),
    );
  }
}
