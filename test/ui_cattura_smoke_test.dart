import 'package:aura/l10n/gen/app_localizations.dart';
import 'package:aura/model/seizure_event.dart';
import 'package:aura/ui/capture_flow_screen.dart';
import 'package:aura/ui/checkin_screen.dart';
import 'package:aura/ui/home_screen.dart';
import 'package:aura/ui/theme/aura_theme.dart';
import 'package:aura/ui/witness_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'helpers/l10n_app.dart';

Widget _app(
  Widget home, {
  bool highContrast = false,
  Locale locale = const Locale('it'),
}) =>
    L10nApp(
      locale: locale,
      home: Builder(
        builder: (context) => Theme(
          data: AuraTheme.light(highContrast: highContrast),
          child: home,
        ),
      ),
    );

final _it = lookupAppLocalizations(const Locale('it'));

void main() {
  test('plurali ICU: frasi intere in italiano', () {
    expect(_it.homeDraftsTitle(1), '1 registrazione da completare');
    expect(_it.homeDraftsTitle(3), '3 registrazioni da completare');
    expect(_it.witnessCallContact('Ada'), 'Chiama Ada');
    expect(formatDuration(_it, const Duration(seconds: 42)), '42 s');
    expect(formatDuration(_it, const Duration(minutes: 4, seconds: 12)),
        '4 min 12 s');
  });

  testWidgets('testimone: cronometro, istruzioni prudenti e 112',
      (tester) async {
    await tester.pumpWidget(_app(const WitnessScreen()));
    await tester.pump();
    expect(find.text('00:00'), findsOneWidget);
    expect(find.text('Chiama il 112'), findsOneWidget);
    expect(find.text('La crisi è finita: ferma'), findsOneWidget);
    expect(find.textContaining('Solo quando le scosse sono finite'),
        findsOneWidget);
    expect(find.textContaining('Non mettere nulla in bocca'), findsOneWidget);
    // Smonta per fermare il timer periodico.
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('check-in: una domanda per schermata, saltabile (RTL)',
      (tester) async {
    await tester.pumpWidget(_app(const CheckInScreen(),
        highContrast: true, locale: const Locale('ar')));
    await tester.pump();
    final ar = lookupAppLocalizations(const Locale('ar'));
    expect(find.text(ar.checkinQuestionSleep), findsOneWidget);
    expect(
      Directionality.of(tester.element(find.byType(CheckInScreen))),
      TextDirection.rtl,
    );
    await tester.tap(find.text(ar.checkinSkip));
    await tester.pumpAndSettle();
    expect(find.text(ar.checkinQuestionHours), findsOneWidget);
  });

  testWidgets('flusso testimone: domande in terza persona', (tester) async {
    final event = SeizureEvent(
      id: 'w1',
      startedAt: DateTime(2026, 12, 1, 10),
      endedAt: DateTime(2026, 12, 1, 10, 2),
      reporter: Reporter.witness,
    );
    await tester.pumpWidget(_app(CaptureFlowScreen(event: event)));
    await tester.pump();
    // Si parte da ciò che ha visto; la durata è già cronometrata, quindi
    // le domande essenziali sono tre.
    expect(find.text('Cosa ha fatto il corpo?'), findsOneWidget);
    expect(find.text('Domanda 1 di 3'), findsOneWidget);
    expect(find.text('Non ricordo / salta'), findsOneWidget);
  });

  testWidgets('riepilogo crisi: disclaimer sempre presente', (tester) async {
    final event = SeizureEvent(
      id: 's1',
      startedAt: DateTime(2026, 12, 1, 10),
      descriptorKeys: {'stiffen_then_jerk', 'fainted'},
    );
    await tester
        .pumpWidget(_app(CaptureFlowScreen(event: event, startAtReview: true)));
    await tester.pump();
    expect(find.textContaining('confermare col medico'), findsWidgets);
    expect(find.textContaining('Proposta automatica'), findsOneWidget);
  });

  group('arabo (RTL): nessuna eccezione né overflow', () {
    setUp(() => SharedPreferences.setMockInitialValues({}));

    testWidgets('home', (tester) async {
      tester.view.physicalSize = const Size(360, 800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester
          .pumpWidget(_app(const HomeScreen(), locale: const Locale('ar')));
      await tester.pump();
      expect(tester.takeException(), isNull);
      expect(
        Directionality.of(tester.element(find.byType(HomeScreen))),
        TextDirection.rtl,
      );
      await tester.pumpWidget(const SizedBox());
    });

    for (final kind in EventKind.values) {
      for (final witness in [false, true]) {
        testWidgets('flusso di cattura: ${kind.name}, testimone: $witness',
            (tester) async {
          tester.view.physicalSize = const Size(360, 800);
          tester.view.devicePixelRatio = 1;
          addTearDown(tester.view.reset);
          final ar = lookupAppLocalizations(const Locale('ar'));
          final event = SeizureEvent(
            id: 'rtl-${kind.name}-$witness',
            kind: kind,
            startedAt: DateTime(2026, 12, 1, 10),
            endedAt: witness ? DateTime(2026, 12, 1, 10, 3, 5) : null,
            reporter: witness ? Reporter.witness : Reporter.self,
            descriptorKeys: {'strange_smell', 'mood_anxious'},
          );
          await tester.pumpWidget(_app(CaptureFlowScreen(event: event),
              locale: const Locale('ar')));
          await tester.pump();
          // Tutte le domande, fino al riepilogo.
          for (var i = 0; i < 14; i++) {
            final labels = [
              ar.captureNext,
              ar.captureSkip,
              ar.captureMoreQuestions,
            ];
            final next = find.byWidgetPredicate(
                (w) => w is Text && labels.contains(w.data));
            final last = find.text(kind == EventKind.aura
                ? ar.captureSeeSummary
                : ar.captureSeeProposal);
            if (next.evaluate().isEmpty && last.evaluate().isEmpty) break;
            await tester.tap(next.evaluate().isNotEmpty ? next : last);
            await tester.pumpAndSettle();
            expect(tester.takeException(), isNull);
          }
          // Siamo sul riepilogo finale (titolo nella barra in alto).
          expect(
              find.text(kind == EventKind.aura
                  ? ar.captureAuraReviewTitle
                  : ar.captureReviewTitle),
              findsOneWidget);
          expect(tester.takeException(), isNull);
          await tester.pumpWidget(const SizedBox());
          await tester.pump();
        });
      }
    }
  });
}
