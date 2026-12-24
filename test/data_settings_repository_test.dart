import 'package:aura/data/settings_repository.dart';
import 'package:aura/model/care.dart';
import 'package:aura/services/emergency_service.dart';
import 'package:aura/services/encrypted_store.dart';
import 'package:aura/services/reminder_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'data_fakes.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late MemorySecureKeyStore keys;

  SettingsRepository newRepo([MemorySecureKeyStore? k]) => SettingsRepository(
        store: EncryptedJsonStore(SettingsRepository.storageKey,
            secureKeyStore: k ?? keys),
      );

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    keys = MemorySecureKeyStore();
  });

  group('SettingsRepository', () {
    test('default senza dati salvati', () async {
      final repo = newRepo();
      await repo.load();
      expect(repo.isLoaded, isTrue);
      expect(repo.settings.themeMode, AppThemeMode.system);
      expect(repo.settings.textScale, 1.15);
      expect(repo.settings.morningCheckInReminder, isFalse);
    });

    test('update notifica, cifra e persiste', () async {
      final repo = newRepo();
      await repo.load();
      var notified = 0;
      repo.addListener(() => notified++);

      repo.update((s) {
        s.themeMode = AppThemeMode.dark;
        s.highContrast = true;
        s.textScale = 1.4;
        s.morningCheckInReminder = true;
        s.morningCheckInTime = const DayTime(7, 15);
        s.emergencyInstructions = 'Girami su un fianco, Keppra in borsa';
      });
      await repo.flush();
      expect(notified, 1);

      final prefs = await SharedPreferences.getInstance();
      final payload = prefs.getString(SettingsRepository.storageKey)!;
      expect(payload, isNot(contains('Keppra')));
      expect(payload, isNot(contains('dark')));

      final reloaded = newRepo(MemorySecureKeyStore(keys.values));
      await reloaded.load();
      final s = reloaded.settings;
      expect(s.themeMode, AppThemeMode.dark);
      expect(s.highContrast, isTrue);
      expect(s.textScale, 1.4);
      expect(s.morningCheckInTime, const DayTime(7, 15));
      expect(s.emergencyInstructions, contains('Keppra'));
    });

    test('textScale limitato a 1.0 .. 1.6', () async {
      final repo = newRepo();
      repo.update((s) => s.textScale = 3);
      expect(repo.settings.textScale, 1.6);
      repo.update((s) => s.textScale = 0.2);
      expect(repo.settings.textScale, 1.0);
      repo.update((s) => s.textScale = double.nan);
      expect(repo.settings.textScale, 1.15);
      await repo.flush();
    });

    test('lingua dell\'app e del report: salvate, validate, cifrate', () async {
      final repo = newRepo();
      await repo.load();
      expect(repo.settings.languageCode, isNull);
      expect(repo.settings.reportLanguageCode, 'it');

      var notified = 0;
      repo.addListener(() => notified++);
      repo.setLanguage('ar');
      repo.setReportLanguage('fr');
      expect(notified, 2);
      await repo.flush();

      final reloaded = newRepo(MemorySecureKeyStore(keys.values));
      await reloaded.load();
      expect(reloaded.settings.languageCode, 'ar');
      expect(reloaded.settings.reportLanguageCode, 'fr');

      // Lingue tolte (cinese, bengalese): chi le aveva scelte torna ai default.
      for (final removed in ['zh', 'bn']) {
        repo.setLanguage(removed);
        repo.setReportLanguage(removed);
        expect(repo.settings.languageCode, isNull);
        expect(repo.settings.reportLanguageCode, 'it');
      }

      // Codici sconosciuti: app → lingua di sistema, report → italiano.
      repo.setLanguage('xx');
      repo.setReportLanguage('xx');
      expect(repo.settings.languageCode, isNull);
      expect(repo.settings.reportLanguageCode, 'it');

      repo.setLanguage(null);
      expect(repo.settings.languageCode, isNull);
      await repo.flush();
    });

    test('dato corrotto → default, senza crash e senza sovrascrivere',
        () async {
      SharedPreferences.setMockInitialValues(
          {SettingsRepository.storageKey: 'garbage'});
      final repo = newRepo();
      await repo.load();
      expect(repo.isLoaded, isTrue);
      expect(repo.settings.themeMode, AppThemeMode.system);

      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getString(SettingsRepository.storageKey), 'garbage');
      final copies = prefs.getKeys().where(
          (k) => k.startsWith('${SettingsRepository.storageKey}.unreadable.'));
      expect(copies.map(prefs.getString), ['garbage']);
      expect(repo.hadUnreadableData, isTrue);
    });
  });

  group('planReminders', () {
    final meds = [
      Medication(
          id: 'a',
          name: 'A',
          times: [const DayTime(20, 0), const DayTime(8, 0)]),
      Medication(id: 'b', name: 'B', times: [const DayTime(8, 0)]),
      Medication(
          id: 'c', name: 'C', times: [const DayTime(13, 0)], active: false),
    ];

    test('niente promemoria se disattivati', () {
      expect(planReminders(AppSettings(), meds), isEmpty);
    });

    test('check-in + un promemoria per orario distinto dei farmaci attivi', () {
      final plan = planReminders(
        AppSettings(
          morningCheckInReminder: true,
          morningCheckInTime: const DayTime(7, 30),
          medicationReminders: true,
        ),
        meds,
      );
      expect(plan, [
        const PlannedReminder(
            checkInReminderId, DayTime(7, 30), ReminderKind.checkIn),
        const PlannedReminder(
            medicationReminderBaseId, DayTime(8, 0), ReminderKind.medication),
        const PlannedReminder(medicationReminderBaseId + 1, DayTime(20, 0),
            ReminderKind.medication),
      ]);
    });

    test('NoopReminderService non fa nulla', () async {
      final s = NoopReminderService();
      await s.init();
      await s.reschedule(AppSettings(medicationReminders: true), meds);
      expect(await s.requestPermission(), isFalse);
    });

    test('LocalReminderService senza plugin non lancia (test/desktop)',
        () async {
      final s = LocalReminderService();
      await s.init();
      await s.reschedule(AppSettings(morningCheckInReminder: true), meds);
    });
  });

  group('EmergencyService', () {
    test('call apre tel: con numero normalizzato', () async {
      final opened = <Uri>[];
      final s = EmergencyService(launcher: (u) async {
        opened.add(u);
        return true;
      });
      expect(await s.call(' +39 333-123 4567 '), isTrue);
      expect(opened.single.toString(), 'tel:+393331234567');
    });

    test('sms apre sms: con corpo codificato', () async {
      final opened = <Uri>[];
      final s = EmergencyService(launcher: (u) async {
        opened.add(u);
        return true;
      });
      expect(await s.sms('112', 'Ho bisogno di aiuto & subito'), isTrue);
      expect(opened.single.scheme, 'sms');
      expect(opened.single.path, '112');
      expect(
          opened.single.query, 'body=Ho%20bisogno%20di%20aiuto%20%26%20subito');
    });

    test('numero vuoto o launcher in errore → false', () async {
      final s = EmergencyService(launcher: (u) async => throw Exception('x'));
      expect(await s.call('  '), isFalse);
      expect(await s.call('112'), isFalse);
      expect(EmergencyService.normalizePhone('abc'), isNull);
    });
  });
}
