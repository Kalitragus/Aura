import 'package:aura/data/settings_repository.dart';
import 'package:aura/ui/calendar_screen.dart';
import 'package:aura/ui/settings_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'helpers/l10n_app.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));
  tearDown(() => settingsRepository.update((s) {
        s.languageCode = null;
        s.reportLanguageCode = 'it';
      }));

  group('Impostazioni: lingue', () {
    testWidgets('il selettore della lingua dell\'app salva languageCode',
        (tester) async {
      await tester.pumpWidget(const L10nApp(home: SettingsScreen()));
      await tester.pump();
      final english = find.byKey(const ValueKey('app-language-en'));
      await tester.scrollUntilVisible(english, 200);
      await tester.ensureVisible(english);
      await tester.pumpAndSettle();
      await tester.tap(english);
      await tester.pump();
      expect(settingsRepository.settings.languageCode, 'en');
      // Con una lingua diversa dall'italiano compare l'avviso.
      expect(find.textContaining('Traduzione automatica'), findsWidgets);
    });

    testWidgets('il selettore del report offre francese e spagnolo',
        (tester) async {
      await tester.pumpWidget(const L10nApp(home: SettingsScreen()));
      await tester.pump();
      final french = find.byKey(const ValueKey('report-language-fr'));
      await tester.scrollUntilVisible(french, 200);
      expect(find.byKey(const ValueKey('report-language-es')), findsOneWidget);
      for (final removed in ['zh', 'bn']) {
        expect(find.byKey(ValueKey('app-language-$removed')), findsNothing);
        expect(find.byKey(ValueKey('report-language-$removed')), findsNothing);
      }
      await tester.ensureVisible(french);
      await tester.pumpAndSettle();
      await tester.tap(french);
      await tester.pump();
      expect(settingsRepository.settings.reportLanguageCode, 'fr');
    });

    test('lingua del report non supportata: si torna all\'italiano', () {
      settingsRepository.update((s) => s.reportLanguageCode = 'bn');
      expect(effectiveReportLanguage(settingsRepository.settings), 'it');
    });
  });

  group('altre lingue da sinistra a destra', () {
    for (final lang in ['en', 'uk', 'fr', 'es']) {
      for (final (name, screen) in [
        ('Impostazioni', const SettingsScreen()),
        ('Diario', const CalendarScreen()),
      ]) {
        testWidgets('$name in $lang: nessuna eccezione né overflow',
            (tester) async {
          await tester.pumpWidget(L10nApp(locale: Locale(lang), home: screen));
          await tester.pump();
          expect(tester.takeException(), isNull);
          await tester.fling(
              find.byType(Scrollable).first, const Offset(0, -3000), 3000);
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull);
        });
      }
    }
  });

  group('arabo (RTL)', () {
    for (final (name, screen) in [
      ('Impostazioni', const SettingsScreen()),
      ('Diario', const CalendarScreen()),
    ]) {
      testWidgets('$name in arabo: nessuna eccezione né overflow',
          (tester) async {
        await tester
            .pumpWidget(L10nApp(locale: const Locale('ar'), home: screen));
        await tester.pump();
        expect(tester.takeException(), isNull);
        expect(Directionality.of(tester.element(find.byType(Scaffold))),
            TextDirection.rtl);
        // Scorre fino in fondo: anche le parti basse si compongono.
        await tester.fling(
            find.byType(Scrollable).first, const Offset(0, -3000), 3000);
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      });
    }
  });
}
