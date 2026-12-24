import 'dart:io';
import 'dart:typed_data';

import 'package:aura/model/care.dart';
import 'package:aura/model/seizure_event.dart';
import 'package:aura/services/report_pdf.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const s = ReportStringsIt();

  group('report: testi condivisi', () {
    test('disclaimer: proposta da confermare, non diagnosi', () {
      expect(s.ilaeDisclaimer, contains('proposta automatica'));
      expect(s.ilaeDisclaimer, contains('da confermare col medico'));
      expect(s.ilaeDisclaimer, contains('Non è una diagnosi'));
    });

    test('etichette dosi non colpevolizzanti', () {
      expect(s.doseStatus(DoseStatus.skipped), 'Non presa');
      expect(s.doseStatus(DoseStatus.late), 'Presa in ritardo');
    });

    test('aderenza: conta solo le dosi registrate nel periodo', () {
      DoseLog log(int day, DoseStatus s) => DoseLog(
            medicationId: 'm',
            scheduledAt: DateTime(2026, 12, day, 8),
            status: s,
            loggedAt: DateTime(2026, 12, day, 9),
          );
      final a = AdherenceSummary.of([
        log(1, DoseStatus.taken),
        log(2, DoseStatus.late),
        log(3, DoseStatus.skipped),
        log(20, DoseStatus.taken),
      ], from: DateTime(2026, 12, 1), to: DateTime(2026, 12, 10));
      expect((a.taken, a.late, a.skipped, a.total), (1, 1, 1, 3));
      expect(s.adherence(a), contains('non sono conteggiate'));
      expect(s.adherence(a), isNot(contains('%')));
    });

    test('intlLocale non lancia senza dati di locale caricati', () {
      expect(() => formatDate(DateTime(2026, 1, 2), 'ar'), returnsNormally);
      expect(intlLocale('zz'), 'en_US');
    });

    test('inglese: mese in lettere, nessuna data ambigua', () {
      expect(formatDate(DateTime(2026, 12, 4), 'en'), '4 Dec 2026');
      expect(formatDateTime(DateTime(2026, 12, 4, 6, 30), 'en'),
          '4 Dec 2026 06:30');
    });

    test('lingua del PDF sconosciuta: ripiega sull\'italiano', () {
      expect(reportStringsFor('xx').languageCode, 'it');
      expect(reportLanguages.keys, contains('it'));
    });

    test('pdfSafe sostituisce i caratteri fuori Latin-1', () {
      expect(pdfSafe('a — b ’c’ …'), "a - b 'c' ...");
      expect(pdfSafe('è à ò'), 'è à ò');
      expect(pdfSafe('ok 🙂'), 'ok ');
    });
  });

  test('buildReportPdf produce un PDF con testimone, contesto e terapia',
      () async {
    final events = [
      SeizureEvent(
        id: '1',
        startedAt: DateTime(2026, 12, 1, 7, 30),
        endedAt: DateTime(2026, 12, 1, 7, 32),
        reporter: Reporter.witness,
        contextKeys: {'chiave_sconosciuta'},
        note: 'Nota con “virgolette” — e trattino',
      ),
      SeizureEvent(
        id: '2',
        kind: EventKind.aura,
        startedAt: DateTime(2026, 12, 5, 21),
        status: EventStatus.completed,
      ),
      SeizureEvent(
        id: '3',
        startedAt: DateTime(2026, 12, 6, 9),
        durationBand: SeizureDuration.from2To5m,
      ),
    ];
    final bytes = await buildReportPdf(
      events,
      medications: [
        Medication(id: 'm', name: 'Farmaco A', doseLabel: '500 mg', times: [
          const DayTime(8, 0),
          const DayTime(20, 0),
        ]),
      ],
      doseLogs: [
        DoseLog(
          medicationId: 'm',
          scheduledAt: DateTime(2026, 12, 1, 8),
          status: DoseStatus.skipped,
          loggedAt: DateTime(2026, 12, 1, 10),
        ),
      ],
    );
    expect(bytes.length, greaterThan(1000));
    expect(String.fromCharCodes(bytes.take(5)), '%PDF-');
  });

  group('font del PDF (asset Noto variabili)', () {
    Future<ByteData> fromDisk(String asset) async =>
        ByteData.sublistView(await File(asset).readAsBytes());

    final events = [
      SeizureEvent(
        id: '1',
        startedAt: DateTime(2026, 12, 1, 7, 30),
        descriptorKeys: {'fainted', 'aware_no_control', 'stiffening'},
        note: 'فقدت الوعي — Я знепритомніла — mal au cœur, ¿qué pasó?',
      ),
    ];

    test('lingue che richiedono i font Noto', () {
      expect(pdfNeedsUnicodeFonts('ar'), isTrue);
      expect(pdfNeedsUnicodeFonts('fr'), isTrue);
      expect(pdfNeedsUnicodeFonts('es'), isTrue);
      expect(pdfNeedsUnicodeFonts('uk'), isTrue);
      expect(pdfNeedsUnicodeFonts('it'), isFalse);
      expect(pdfFontAssetsFor('ar').base, PdfFontAssets.notoSansArabic);
      expect(pdfFontAssetsFor('fr').base, PdfFontAssets.notoSans);
      expect(pdfFontAssetsFor('es').base, PdfFontAssets.notoSans);
      expect(pdfFontAssetsFor('uk').base, PdfFontAssets.notoSans);
    });

    for (final lang in ['ar', 'uk', 'fr', 'es']) {
      test('$lang: i font variabili si caricano e il PDF si genera', () async {
        final fonts = await loadPdfFonts(lang, load: fromDisk);
        final bytes = await buildReportPdf(
          events,
          languageCode: lang,
          font: fonts.base,
          boldFont: fonts.bold,
          fontFallback: fonts.fallback,
        );
        expect(String.fromCharCodes(bytes.take(5)), '%PDF-');
        // Il font è incorporato (sottoinsieme), non solo referenziato.
        expect(String.fromCharCodes(bytes), contains('/FontFile2'));
      });
    }

    test('lingua tolta (bn): il PDF si genera in italiano coi font standard',
        () async {
      final bytes = await buildReportPdf(
          [SeizureEvent(id: '1', startedAt: DateTime(2026, 12, 1), note: 'è')],
          languageCode: 'bn');
      expect(String.fromCharCodes(bytes.take(5)), '%PDF-');
      expect(String.fromCharCodes(bytes), isNot(contains('/FontFile2')));
    });

    test('italiano: note in altri alfabeti non spariscono (font Noto)',
        () async {
      expect(pdfSafeLosesText('mal au cœur'), isTrue);
      expect(pdfSafeLosesText('فقدت الوعي'), isTrue);
      expect(pdfSafeLosesText('Я'), isTrue);
      expect(pdfSafeLosesText('è — “ok” … 🙂'), isFalse);
      final bytes = await buildReportPdf(events);
      expect(String.fromCharCodes(bytes), contains('/FontFile2'));
    });
  });
}
