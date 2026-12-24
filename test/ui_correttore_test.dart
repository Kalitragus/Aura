import 'dart:io';

import 'package:aura/data/event_repository.dart';
import 'package:aura/main.dart';
import 'package:aura/model/care.dart';
import 'package:aura/model/seizure_event.dart';
import 'package:aura/services/reminder_service.dart';
import 'package:aura/services/report_pdf.dart';
import 'package:aura/services/shared_pdf_cleanup.dart';
import 'package:aura/ui/capture_flow_screen.dart';
import 'package:aura/ui/dialogs.dart';
import 'package:aura/ui/report_screen.dart';
import 'package:aura/ui/witness_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/timezone.dart' as tz;

import 'helpers/l10n_app.dart';

/// Una pagina base con un pulsante che apre [page]: serve per provare
/// l'indietro (la prima pagina dell'app non si può chiudere).
Widget _launcher(Widget Function() page) => L10nApp(
      home: Builder(
        builder: (context) => Scaffold(
          body: Center(
            child: TextButton(
              onPressed: () => Navigator.of(context)
                  .push(MaterialPageRoute(builder: (_) => page())),
              child: const Text('apri'),
            ),
          ),
        ),
      ),
    );

List<SeizureEvent> _witnessDrafts() => eventRepository.events
    .where((e) => e.reporter == Reporter.witness && e.isDraft)
    .toList();

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  group('testimone: bozza salvata subito', () {
    testWidgets('all\'apertura esiste già, allo stop prende la fine',
        (tester) async {
      final before = _witnessDrafts().length;
      await tester.pumpWidget(_launcher(() => const WitnessScreen()));
      await tester.tap(find.text('apri'));
      await tester.pumpAndSettle();

      final drafts = _witnessDrafts();
      expect(drafts.length, before + 1);
      final draft = drafts.first;
      expect(draft.endedAt, isNull);

      // +30 s: stesso evento (stesso id), inizio spostato e salvato.
      final start = draft.startedAt;
      await tester.tap(find.text('È iniziata prima: +30 secondi'));
      await tester.pump();
      final moved = eventRepository.events.firstWhere((e) => e.id == draft.id);
      expect(moved.startedAt, start.subtract(const Duration(seconds: 30)));

      await tester.tap(find.text('La crisi è finita: ferma'));
      await tester.pumpAndSettle();
      final stopped =
          eventRepository.events.where((e) => e.id == draft.id).toList();
      expect(stopped, hasLength(1));
      expect(stopped.single.endedAt, isNotNull);
      expect(stopped.single.startedAt, moved.startedAt);
      expect(find.text('Cosa ha fatto il corpo?'), findsOneWidget);

      await tester.pumpWidget(const SizedBox());
      await tester.pump();
    });

    testWidgets('"Esci senza registrare" toglie la bozza', (tester) async {
      await tester.pumpWidget(_launcher(() => const WitnessScreen()));
      await tester.tap(find.text('apri'));
      await tester.pumpAndSettle();
      final id = _witnessDrafts().first.id;

      // pageBack() cerca il tooltip inglese "Back": in italiano è "Indietro".
      await tester.tap(find.byType(BackButton));
      await tester.pumpAndSettle();
      expect(find.text('Vuoi uscire?'), findsOneWidget);
      await tester.tap(find.text('Esci senza registrare'));
      await tester.pumpAndSettle();

      expect(eventRepository.events.any((e) => e.id == id), isFalse);
      expect(find.text('apri'), findsOneWidget);
    });
  });

  group('flusso guidato', () {
    testWidgets('indietro di sistema: domanda precedente, poi esce e salva',
        (tester) async {
      final event = SeizureEvent(id: 'pop1', startedAt: DateTime(2026, 12, 1));
      await tester.pumpWidget(_launcher(() => CaptureFlowScreen(event: event)));
      await tester.tap(find.text('apri'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Sensazione di déjà-vu'));
      await tester.pump();
      await tester.tap(find.text('Avanti'));
      await tester.pumpAndSettle();
      expect(find.text('Cosa ha fatto il corpo?'), findsOneWidget);

      // Indietro di sistema: si torna alla domanda precedente.
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(find.text('Hai sentito qualcosa poco prima?'), findsOneWidget);

      // Indietro dalla prima domanda: il flusso si chiude e salva.
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(find.text('apri'), findsOneWidget);
      final saved = eventRepository.events.firstWhere((e) => e.id == 'pop1');
      expect(saved.descriptorKeys, {'deja_vu'});
    });

    testWidgets('il testo libero si salva da solo dopo una breve pausa',
        (tester) async {
      final event = SeizureEvent(
        id: 'note1',
        startedAt: DateTime(2026, 12, 2),
        // Tutto il resto ha già risposta: la bozza riapre sul testo libero.
        durationBand: SeizureDuration.under30s,
        contextKeys: {'stress'},
        descriptorKeys: {
          'deja_vu',
          'stiffening',
          'fainted',
          'deep_sleep',
          'mood_calm',
          'meds_taken_regularly',
        },
      );
      await tester.pumpWidget(L10nApp(home: CaptureFlowScreen(event: event)));
      await tester.enterText(find.byType(TextField), 'scosse al braccio');
      expect(eventRepository.events.any((e) => e.id == 'note1'), isFalse);
      await tester.pump(const Duration(milliseconds: 900));
      expect(eventRepository.events.firstWhere((e) => e.id == 'note1').note,
          'scosse al braccio');
      await tester.pumpWidget(const SizedBox());
      await tester.pump();
    });

    testWidgets('deselezionare "non presa" toglie anche il numero di dosi',
        (tester) async {
      tester.view.physicalSize = const Size(800, 1800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final event = SeizureEvent(
        id: 'meds1',
        startedAt: DateTime(2026, 12, 3),
        // La bozza riapre dalla prima domanda senza risposta: i farmaci.
        durationBand: SeizureDuration.under30s,
        descriptorKeys: {
          'deja_vu',
          'stiffening',
          'fainted',
          'deep_sleep',
          'mood_calm',
        },
      );
      await tester.pumpWidget(L10nApp(home: CaptureFlowScreen(event: event)));
      final missed = find.text('Sì, oggi / ultima dose prevista');
      await tester.ensureVisible(missed);
      await tester.tap(missed);
      await tester.pumpAndSettle();
      expect(event.descriptorKeys, contains('meds_missed_today'));
      // Simula una risposta già data al passo "Dosi non prese".
      event.descriptorKeys.add('missed_doses_one');
      // Deseleziona la stessa risposta.
      await tester.ensureVisible(missed);
      await tester.tap(missed);
      await tester.pumpAndSettle();
      expect(event.descriptorKeys, isNot(contains('meds_missed_today')));
      expect(event.descriptorKeys, isNot(contains('missed_doses_one')));
      await tester.pumpWidget(const SizedBox());
      await tester.pump();
    });
  });

  testWidgets('report: ogni voce porta "da confermare col medico"',
      (tester) async {
    // Via gli episodi dei test precedenti: qui se ne guarda uno solo.
    for (final old in [...eventRepository.events]) {
      eventRepository.remove(old);
    }
    final e = eventRepository.quickCapture();
    e.descriptorKeys.addAll({'stiffen_then_jerk', 'fainted'});
    e.status = EventStatus.completed;
    eventRepository.update(e);
    await tester.pumpWidget(const L10nApp(home: ReportScreen()));
    await tester.pump();
    await tester.scrollUntilVisible(
        find.textContaining('(proposta, confidenza'), 300);
    expect(find.text(const ReportStringsIt().shortDisclaimer), findsWidgets);
  });

  group('lingua e date', () {
    test('senza lingua scelta si forza l\'italiano', () {
      expect(AuraApp.localeFor(AppSettings()), const Locale('it'));
      expect(AuraApp.localeFor(AppSettings(languageCode: 'ar')),
          const Locale('ar'));
      expect(AuraApp.supportedLocales.map((l) => l.languageCode),
          ['it', 'en', 'ar', 'uk', 'fr', 'es']);
    });

    testWidgets('localeTagOf e intl producono date in italiano',
        (tester) async {
      await initializeDateFormatting('it', null);
      late String tag;
      await tester.pumpWidget(MaterialApp(
        locale: AuraApp.localeFor(AppSettings()),
        supportedLocales: AuraApp.supportedLocales,
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
        home: Builder(builder: (context) {
          tag = localeTagOf(context);
          return const SizedBox();
        }),
      ));
      expect(tag, 'it');
      expect(DateFormat.yMMMM(intlLocale(tag)).format(DateTime(2026, 12, 22)),
          'dicembre 2026');
      expect(formatDate(DateTime(2026, 12, 22), tag), '22/12/2026');
    });
  });

  test('fuso di riserva: scarto fisso, non UTC', () {
    final loc = fixedOffsetLocation(const Duration(hours: 5, minutes: 30));
    expect(loc.name, 'UTC+05:30');
    final t = tz.TZDateTime.from(DateTime.utc(2026, 12, 22, 10), loc);
    expect((t.hour, t.minute), (15, 30));
    expect(fixedOffsetLocation(const Duration(hours: -3)).name, 'UTC-03:00');
  });

  test('PDF condivisi: si cancellano solo i .pdf della cartella', () async {
    final dir = await Directory.systemTemp.createTemp('aura_share_test');
    try {
      await File('${dir.path}/report_diario.pdf').writeAsString('x');
      await File('${dir.path}/altro.txt').writeAsString('y');
      expect(await SharedPdfCleanup.purgeIn(dir), 1);
      expect(File('${dir.path}/report_diario.pdf').existsSync(), isFalse);
      expect(File('${dir.path}/altro.txt').existsSync(), isTrue);
      expect(
          await SharedPdfCleanup.purgeIn(Directory('${dir.path}/nessuna')), 0);
    } finally {
      await dir.delete(recursive: true);
    }
  });
}
