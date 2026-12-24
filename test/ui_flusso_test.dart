// Direzione A: conferma subito, poche domande essenziali, pausa, il resto dopo.
import 'dart:ui' as ui;

import 'package:aura/data/event_repository.dart';
import 'package:aura/engine/event_narrator.dart';
import 'package:aura/i18n/domain_strings.dart';
import 'package:aura/l10n/gen/app_localizations.dart';
import 'package:aura/model/seizure_event.dart';
import 'package:aura/ui/capture_flow_screen.dart';
import 'package:aura/ui/home_screen.dart';
import 'package:aura/ui/theme/aura_theme.dart';
import 'package:aura/ui/widgets/pictogram.dart';
import 'package:aura/ui/widgets/sos_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'helpers/l10n_app.dart';

const _languages = ['it', 'en', 'ar', 'uk', 'fr', 'es'];

/// Le cifre attese per ogni fascia, uguali in tutte le lingue.
const _digits = {
  SeizureDuration.under30s: ['30'],
  SeizureDuration.from30sTo2m: ['30', '2'],
  SeizureDuration.from2To5m: ['2', '5'],
  SeizureDuration.over5m: ['5'],
};

List<String> _numbers(String s) =>
    RegExp(r'\d+').allMatches(s).map((m) => m[0]!).toList();

void _phone(WidgetTester tester) {
  tester.view.physicalSize = const Size(390, 844);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

Future<void> _tap(WidgetTester tester, String label) async {
  await tester.ensureVisible(find.text(label));
  await tester.tap(find.text(label));
  await tester.pumpAndSettle();
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  testWidgets('crisi: orario confermato, quattro domande, pausa, diario',
      (tester) async {
    _phone(tester);
    await tester.pumpWidget(const L10nApp(home: HomeScreen()));
    await tester.pump();
    await _tap(tester, 'Ho avuto una crisi');
    final event = eventRepository.events.first;

    // L'evento esiste già; la prima pagina lo dice.
    expect(find.textContaining('Registrata alle'), findsOneWidget);
    expect(find.byType(SosButton), findsOneWidget);
    await _tap(tester, 'Rispondi a 4 domande');

    expect(find.text('Domanda 1 di 4'), findsOneWidget);
    await _tap(tester, 'Non ricordo / salta');
    await _tap(tester, 'Il corpo si è irrigidito');
    await _tap(tester, 'Avanti');
    await _tap(tester, 'Non ricordo / salta');

    expect(find.text('Quanto è durata circa?'), findsOneWidget);
    await _tap(tester, '30 secondi - 2 minuti');
    expect(event.durationBand, SeizureDuration.from30sTo2m);
    // Una sola fascia alla volta; un secondo tocco la toglie.
    await _tap(tester, '2-5 minuti');
    expect(event.durationBand, SeizureDuration.from2To5m);
    await _tap(tester, '2-5 minuti');
    expect(event.durationBand, isNull);
    await _tap(tester, '2-5 minuti');
    await _tap(tester, 'Avanti');

    // Pausa: nessuna categoria clinica a chi è ancora confuso.
    expect(find.text('Per ora basta così'), findsOneWidget);
    expect(find.textContaining('Proposta automatica'), findsNothing);
    await _tap(tester, 'Basta così');
    expect(find.byType(CaptureFlowScreen), findsNothing);
    expect(find.text('Registrazione salvata'), findsOneWidget);
    expect(event.isDraft, isTrue);
    expect(event.durationBand, SeizureDuration.from2To5m);
    await tester.pumpWidget(const SizedBox());
    await tester.pump();
  });

  testWidgets('"Basta così" è raggiungibile da ogni domanda', (tester) async {
    _phone(tester);
    for (final kind in EventKind.values) {
      final event = SeizureEvent(
          id: 'stop-${kind.name}',
          kind: kind,
          startedAt: DateTime(2026, 12, 1));
      await tester.pumpWidget(
          L10nApp(home: CaptureFlowScreen(key: UniqueKey(), event: event)));
      await tester.pump();
      for (var i = 0; i < 9; i++) {
        final more = find.text('Continua con altre domande');
        expect(find.text('Basta così'), findsOneWidget);
        if (more.evaluate().isNotEmpty) {
          await _tap(tester, 'Continua con altre domande');
        } else if (find.text('Non ricordo / salta').evaluate().isNotEmpty) {
          await _tap(tester, 'Non ricordo / salta');
        }
      }
    }
    await tester.pumpWidget(const SizedBox());
    await tester.pump();
  });

  testWidgets('pausa: due parole subito, salvate e ritrovate nella bozza',
      (tester) async {
    _phone(tester);
    final event = SeizureEvent(id: 'parole', startedAt: DateTime(2026, 12, 1));
    Future<void> open() async {
      await tester.pumpWidget(
          L10nApp(home: CaptureFlowScreen(key: UniqueKey(), event: event)));
      await tester.pump();
      for (var i = 0; i < 4; i++) {
        await _tap(tester, 'Non ricordo / salta');
      }
    }

    await open();
    await _tap(tester, 'Scrivi due parole adesso');
    // Solo il campo, già pronto per scrivere o dettare.
    expect(tester.widget<TextField>(find.byType(TextField)).autofocus, isTrue);
    await tester.enterText(find.byType(TextField), 'luce strana in cucina');
    await tester.pump();
    expect(event.note, 'luce strana in cucina');

    // Indietro torna alla pausa, non all'ultima domanda.
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text('Per ora basta così'), findsOneWidget);

    // Riaprendo, la nota è ancora lì e la bozza resta da completare.
    await open();
    await _tap(tester, 'Scrivi due parole adesso');
    expect(find.text('luce strana in cucina'), findsOneWidget);
    expect(event.isDraft, isTrue);
    await _tap(tester, 'Basta così');
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('aura: la durata c\'è già, nessuna seconda domanda',
      (tester) async {
    _phone(tester);
    final event = SeizureEvent(
      id: 'aura-durata',
      kind: EventKind.aura,
      startedAt: DateTime(2026, 12, 1),
      descriptorKeys: {'deja_vu'},
    );
    await tester.pumpWidget(L10nApp(home: CaptureFlowScreen(event: event)));
    await tester.pump();
    expect(find.text('Domanda 2 di 3'), findsOneWidget);
    expect(find.text('Quanto è durata circa?'), findsOneWidget);
    expect(find.text('Meno di 10 secondi'), findsOneWidget);
    expect(find.text('Meno di 30 secondi'), findsNothing);
    await tester.pumpWidget(const SizedBox());
    await tester.pump();
  });

  testWidgets('l\'ora si corregge dalla conferma', (tester) async {
    _phone(tester);
    final event = eventRepository.quickCapture();
    final before = event.startedAt;
    await tester.pumpWidget(
        L10nApp(home: CaptureFlowScreen(event: event, justCaptured: true)));
    await tester.pump();
    await _tap(tester, 'È successo prima? Cambia ora');
    await _tap(tester, '15 minuti fa');
    expect(
        before.difference(event.startedAt).inMinutes, inInclusiveRange(14, 15));
    await tester.pumpWidget(const SizedBox());
    await tester.pump();
  });

  test('spostare l\'inizio: durata cronometrata intatta, mai nel futuro', () {
    final now = DateTime(2026, 12, 10, 12);
    final repo = EventRepository(clock: () => now);
    final a = repo.quickCapture();
    final b = SeizureEvent(
      id: 'b',
      startedAt: DateTime(2026, 12, 9, 10),
      endedAt: DateTime(2026, 12, 9, 10, 3),
    );
    repo.update(b);
    expect(repo.events.first.id, a.id);
    repo.moveStart(a, DateTime(2026, 12, 8));
    // Il diario resta in ordine di tempo.
    expect(repo.events.first.id, 'b');
    repo.moveStart(b, now.add(const Duration(days: 1)));
    expect(b.startedAt, now);
    expect(b.duration, const Duration(minutes: 3));
  });

  group('durata della crisi', () {
    test('si salva e si rilegge; i diari vecchi restano leggibili', () {
      for (final d in [null, ...SeizureDuration.values]) {
        final e = SeizureEvent(
            id: 'x', startedAt: DateTime(2026, 12, 1), durationBand: d);
        expect(SeizureEvent.fromJson(e.toJson()).durationBand, d);
      }
      final old = SeizureEvent(id: 'x', startedAt: DateTime(2026)).toJson()
        ..remove('durationBand');
      expect(SeizureEvent.fromJson(old).durationBand, isNull);
    });

    test('stessi numeri in ogni lingua, in etichetta e racconto', () {
      for (final lang in _languages) {
        final narrator = EventNarrator(narrativeStringsFor(lang));
        for (final d in SeizureDuration.values) {
          expect(_numbers(domainStringsFor(lang).seizureDurationLabel(d)),
              _digits[d],
              reason: '$lang $d');
          final strings = narrator.strings.seizureDuration(d);
          expect(_numbers(strings), _digits[d], reason: '$lang $d');
          final e = SeizureEvent(
              id: 'x', startedAt: DateTime(2026, 12, 1), durationBand: d);
          expect(narrator.narrate(e).text, contains(strings));
        }
      }
    });

    test('il cronometro del testimone prevale sulla stima', () {
      final e = SeizureEvent(
        id: 'x',
        startedAt: DateTime(2026, 12, 1, 10),
        endedAt: DateTime(2026, 12, 1, 10, 3),
        durationBand: SeizureDuration.under30s,
      );
      final text = const EventNarrator().narrate(e).text;
      expect(text, contains('3 minuti'));
      expect(text, isNot(contains('30 secondi')));
    });
  });

  group('telefono piccolo e testo molto grande: niente overflow', () {
    for (final lang in _languages) {
      for (final kind in EventKind.values) {
        testWidgets('$lang, ${kind.name}', (tester) async {
          tester.view.physicalSize = const Size(360, 640);
          tester.view.devicePixelRatio = 1;
          addTearDown(tester.view.reset);
          final l = lookupAppLocalizations(Locale(lang));
          final event =
              SeizureEvent(id: 'big', kind: kind, startedAt: DateTime(2026));
          await tester.pumpWidget(L10nApp(
            locale: Locale(lang),
            home: Builder(
              builder: (context) => Theme(
                data: AuraTheme.dark(highContrast: true),
                child: MediaQuery(
                  data: MediaQuery.of(context)
                      .copyWith(textScaler: const TextScaler.linear(1.8)),
                  child: CaptureFlowScreen(event: event, justCaptured: true),
                ),
              ),
            ),
          ));
          await tester.pump();
          for (final label in [
            l.captureAnswerQuestions(kind == EventKind.aura ? 3 : 4),
            for (var i = 0; i < (kind == EventKind.aura ? 3 : 4); i++)
              l.captureSkip,
            l.captureWriteNow,
          ]) {
            expect(tester.takeException(), isNull);
            await tester.tap(find.text(label));
            await tester.pumpAndSettle();
          }
          // Con la tastiera aperta "Basta così" resta visibile e toccabile.
          tester.view.viewInsets = const FakeViewPadding(bottom: 280);
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull);
          expect(find.text(l.captureEnoughNow).hitTestable(), findsOneWidget);
          tester.view.viewInsets = FakeViewPadding.zero;
          await tester.binding.handlePopRoute();
          await tester.pumpAndSettle();
          await tester.tap(find.text(l.captureMoreQuestions));
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull);
          await tester.pumpWidget(const SizedBox());
          await tester.pump();
        });
      }
    }
  });

  test('tutte le figure si disegnano dentro la griglia', () {
    expect(parseSvgPath('M10 10h20v20h-20z').getBounds(),
        const ui.Rect.fromLTRB(10, 10, 30, 30));
    expect(() => parseSvgPath('Q1 2 3 4'), throwsFormatException);
  });

  testWidgets('ogni figura si dipinge senza errori', (tester) async {
    await tester.pumpWidget(L10nApp(
      home: SingleChildScrollView(
        child: Wrap(children: [
          for (final p in Pictogram.values) PictogramView(p),
        ]),
      ),
    ));
    expect(tester.takeException(), isNull);
  });
}
