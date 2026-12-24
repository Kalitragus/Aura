import 'package:aura/data/care_repository.dart';
import 'package:aura/data/event_repository.dart';
import 'package:aura/data/settings_repository.dart';
import 'package:aura/engine/therapy_timeline.dart';
import 'package:aura/model/care.dart';
import 'package:aura/model/seizure_event.dart';
import 'package:aura/services/report_pdf.dart';
import 'package:aura/ui/checkin_screen.dart';
import 'package:aura/ui/medications_screen.dart';
import 'package:aura/ui/patterns_screen.dart';
import 'package:aura/ui/report_screen.dart';
import 'package:aura/ui/widgets/reminder_switch.dart';
import 'package:aura/ui/widgets/therapy_timeline_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'helpers/l10n_app.dart';

DateTime _ago(int days, int hour) {
  final n = DateTime.now();
  return DateTime(n.year, n.month, n.day - days, hour);
}

void _seed() {
  eventRepository.update(SeizureEvent(id: 'a', startedAt: _ago(3, 10)));
  eventRepository.update(SeizureEvent(id: 'b', startedAt: _ago(9, 22)));
  const times = [DayTime(8, 0), DayTime(20, 0)];
  careRepository.upsertMedication(Medication(
      id: 'm',
      name: 'Farmaco',
      times: const [...times],
      periods: [MedicationPeriod(from: _ago(12, 0), times: times)]));
  for (var d = 12; d >= 1; d--) {
    if (d == 6 || d == 5) continue; // non segnate
    careRepository.logDose('m', _ago(d, 8), DoseStatus.taken);
    careRepository.logDose(
        'm',
        _ago(d, 20),
        d == 4 || d == 10
            ? DoseStatus.skipped
            : d == 3
                ? DoseStatus.late
                : DoseStatus.taken);
  }
}

Future<void> _pump(WidgetTester tester, Widget home,
    {String lang = 'it', double scale = 1}) async {
  tester.view.physicalSize = const Size(360, 640);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(MediaQuery(
    data: MediaQueryData(
        size: const Size(360, 640), textScaler: TextScaler.linear(scale)),
    child: L10nApp(locale: Locale(lang), home: home),
  ));
  await tester.pumpAndSettle();
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    _seed();
  });
  tearDown(() {
    for (final e in [...eventRepository.events]) {
      eventRepository.remove(e);
    }
    careRepository.removeMedication('m');
  });
  const it = ReportStringsIt();

  testWidgets('Andamento con due crisi: grafico e quanti ne mancano',
      (tester) async {
    await _pump(tester, const PatternsScreen());
    final list = find.byType(Scrollable).first;
    await tester.scrollUntilVisible(find.byType(TherapyTimelineView), 200,
        scrollable: list);
    expect(find.text(it.timelineHeading), findsOneWidget);
    await tester.scrollUntilVisible(
        find.text('Episodi che mancano per vedere gli altri grafici: 1.'), 200,
        scrollable: list);
    // La crisi delle 10: la sera prima non presa, il mattino presa.
    expect(
        find.textContaining('Crisi. Prese: 1. In ritardo: 0. Non prese: 1. '
            'Non indicate: 0.'),
        findsOneWidget);
  });

  for (final lang in reportLanguages.keys) {
    testWidgets('$lang: testo 1.8 a 360 px senza tagli', (tester) async {
      for (final w in const [PatternsScreen(), ReportScreen()]) {
        await _pump(tester, w, lang: lang, scale: 1.8);
        for (var i = 0; i < 12; i++) {
          await tester.drag(find.byType(ListView).first, const Offset(0, -500));
          await tester.pump();
        }
        expect(tester.takeException(), isNull);
      }
    });
  }

  test('mai parole di previsione, e la frase per il medico in ogni lingua', () {
    for (final lang in reportLanguages.keys) {
      final s = reportStringsFor(lang);
      expect(s.timelineNote, isNotEmpty);
      expect(s.episodeDosesHeading, contains('24'));
      const d = DoseCounts(taken: 11, late: 12, skipped: 13, open: 14);
      for (final v in [
        s.episodeDoses('X', 'Y', d),
        s.timelineSummary('A', 'B', 21, 22, d)
      ]) {
        final numbers = RegExp(r'\d+').allMatches(v).map((m) => m[0]).toList();
        expect(numbers.skip(numbers.length - 4), ['11', '12', '13', '14'],
            reason: '$lang: $v');
      }
      expect(s.episodesMissingForCharts(2), contains('2'));
    }
    expect(it.timelineNote, contains('non le prevede'));
  });

  test('PDF con il grafico in ogni lingua', () async {
    TestWidgetsFlutterBinding.ensureInitialized();
    final now = DateTime.now();
    for (final lang in reportLanguages.keys) {
      final bytes = await buildReportPdf(
        eventRepository.events,
        medications: careRepository.medications,
        doseLogs: careRepository.doseLogs,
        timeline: TherapyTimeline.build(
            events: eventRepository.events,
            medications: careRepository.medications,
            doseLogs: careRepository.doseLogs,
            to: now),
        languageCode: lang,
      );
      expect(String.fromCharCodes(bytes.take(4)), '%PDF');
    }
  });

  testWidgets('interruttori dei promemoria in Farmaci e nel check-in',
      (tester) async {
    settingsRepository.update((s) {
      s.medicationReminders = true;
      s.morningCheckInReminder = true;
    });
    await _pump(tester, const MedicationsScreen());
    await tester.scrollUntilVisible(find.byType(MedicationReminderSwitch), 200,
        scrollable: find.byType(Scrollable).first);
    await tester.tap(find.text('Promemoria dei farmaci'));
    await tester.pumpAndSettle();
    expect(settingsRepository.settings.medicationReminders, isFalse);

    // Senza permesso delle notifiche (nei test non c'è) resta spento e lo dice.
    await tester.tap(find.text('Promemoria dei farmaci'));
    // La risposta del sistema arriva fuori dal tempo finto dei test.
    await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 200)));
    await tester.pumpAndSettle();
    expect(settingsRepository.settings.medicationReminders, isFalse);
    expect(find.textContaining('Le notifiche non sono consentite'),
        findsOneWidget);

    // Via l'avviso in basso, che coprirebbe il pulsante.
    await tester.pumpWidget(const SizedBox());
    await _pump(tester, const CheckInScreen());
    for (var i = 0; i < 3; i++) {
      await tester.tap(find.byType(FilledButton).last);
      await tester.pumpAndSettle();
    }
    await tester.scrollUntilVisible(find.text('Check-in del mattino'), 100,
        scrollable: find.byType(Scrollable).first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Check-in del mattino'));
    await tester.pumpAndSettle();
    expect(settingsRepository.settings.morningCheckInReminder, isFalse);
  });
}
