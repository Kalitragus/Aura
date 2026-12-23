import 'dart:typed_data';

import 'package:flutter/services.dart' show rootBundle;
import 'package:pdf/widgets.dart' as pw;

/// Font Noto inclusi come asset (assets/fonts, licenza OFL): il PDF non
/// scarica mai font a runtime.
///
/// Il PDF usa **istanze statiche** Regular (wght 400) e Bold (wght 700),
/// ricavate dai font variabili con fontTools `varLib.instancer`
/// (2026-12-22): la libreria `pdf` dei variabili legge solo l'istanza
/// predefinita (niente grassetto; per SC il Thin). Vedi RIFACIMENTO.md §10.
abstract final class PdfFontAssets {
  static const notoSans = 'assets/fonts/static/NotoSans-Regular.ttf';
  static const notoSansBold = 'assets/fonts/static/NotoSans-Bold.ttf';
  static const notoSansArabic =
      'assets/fonts/static/NotoSansArabic-Regular.ttf';
  static const notoSansArabicBold =
      'assets/fonts/static/NotoSansArabic-Bold.ttf';
  static const notoSansSC = 'assets/fonts/static/NotoSansSC-Regular.ttf';
  static const notoSansSCBold = 'assets/fonts/static/NotoSansSC-Bold.ttf';

  /// Incluso per l'app; nel PDF il bengalese non c'è (legature non composte
  /// dalla libreria `pdf`, vedi docs/RIFACIMENTO.md §8).
  static const notoSansBengali = 'assets/fonts/NotoSansBengali-Variable.ttf';
}

/// Font di un PDF: base, grassetto e fallback per i caratteri mancanti.
class PdfFonts {
  const PdfFonts(
      {required this.base, required this.bold, this.fallback = const []});

  final pw.Font base;
  final pw.Font bold;
  final List<pw.Font> fallback;
}

/// Vero se la lingua del report esce dal Latin-1 dei font standard del PDF
/// (arabo, ucraino, cinese): servono i font Noto.
bool pdfNeedsUnicodeFonts(String languageCode) =>
    const {'ar', 'uk', 'zh'}.contains(languageCode);

/// Asset di base, grassetto e fallback per [languageCode].
({String base, String bold, List<String> fallback}) pdfFontAssetsFor(
        String languageCode) =>
    switch (languageCode) {
      'ar' => (
          base: PdfFontAssets.notoSansArabic,
          bold: PdfFontAssets.notoSansArabicBold,
          fallback: const [PdfFontAssets.notoSans],
        ),
      // Base NotoSans per latino e cifre, ideogrammi dal fallback SC.
      'zh' => (
          base: PdfFontAssets.notoSans,
          bold: PdfFontAssets.notoSansBold,
          fallback: const [PdfFontAssets.notoSansSC],
        ),
      _ => (
          base: PdfFontAssets.notoSans,
          bold: PdfFontAssets.notoSansBold,
          fallback: const <String>[],
        ),
    };

/// Carica dagli asset i font del PDF per [languageCode]. [load] serve ai test
/// (default: `rootBundle.load`).
Future<PdfFonts> loadPdfFonts(
  String languageCode, {
  Future<ByteData> Function(String asset)? load,
}) async {
  final loader = load ?? rootBundle.load;
  final assets = pdfFontAssetsFor(languageCode);
  return PdfFonts(
    base: pw.Font.ttf(await loader(assets.base)),
    bold: pw.Font.ttf(await loader(assets.bold)),
    fallback: [
      for (final a in assets.fallback) pw.Font.ttf(await loader(a)),
    ],
  );
}
