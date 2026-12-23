import 'package:aura/data/care_repository.dart';
import 'package:aura/model/care.dart';
import 'package:aura/services/encrypted_store.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'data_fakes.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late MemorySecureKeyStore keys;
  final now = DateTime(2026, 5, 10, 12, 0);
  final day = DateTime(2026, 5, 10);

  CareRepository newRepo([MemorySecureKeyStore? k]) => CareRepository(
        store: EncryptedJsonStore(CareRepository.storageKey,
            secureKeyStore: k ?? keys),
        clock: () => now,
      );

  Medication lev() => Medication(
        id: 'lev',
        name: 'Levetiracetam',
        doseLabel: '500 mg',
        times: [const DayTime(20, 0), const DayTime(8, 0)],
      );

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    keys = MemorySecureKeyStore();
  });

  test('vuoto all\'avvio', () async {
    final repo = newRepo();
    await repo.load();
    expect(repo.isLoaded, isTrue);
    expect(repo.medications, isEmpty);
    expect(repo.dosesFor(day), isEmpty);
    expect(repo.checkInFor(day), isNull);
  });

  test('dosesFor genera gli slot dai farmaci attivi, ordinati', () async {
    final repo = newRepo();
    repo.upsertMedication(lev());
    repo.upsertMedication(Medication(
        id: 'cbz', name: 'Carbamazepina', times: [const DayTime(8, 0)]));
    repo.upsertMedication(Medication(
        id: 'off',
        name: 'Sospeso',
        times: [const DayTime(9, 0)],
        active: false));

    final doses = repo.dosesFor(day);
    expect(doses.map((d) => '${d.med.id}@${d.scheduledAt.hour}'),
        ['cbz@8', 'lev@8', 'lev@20']);
    expect(doses.every((d) => d.log == null), isTrue);
    expect(doses.first.scheduledAt, DateTime(2026, 5, 10, 8));
    expect(repo.activeMedications.map((m) => m.id), ['lev', 'cbz']);
  });

  test('logDose unisce il log allo slot e sostituisce quello esistente',
      () async {
    final repo = newRepo();
    repo.upsertMedication(lev());
    final at8 = DateTime(2026, 5, 10, 8);

    repo.logDose('lev', at8, DoseStatus.skipped);
    repo.logDose('lev', at8, DoseStatus.late);

    expect(repo.doseLogs, hasLength(1));
    expect(repo.doseLogs.single.status, DoseStatus.late);
    expect(repo.doseLogs.single.loggedAt, now);

    final doses = repo.dosesFor(day);
    expect(doses.first.log?.status, DoseStatus.late);
    expect(doses.last.log, isNull);
    // Altri giorni non vedono il log.
    expect(repo.dosesFor(DateTime(2026, 5, 11)).first.log, isNull);
  });

  test('una dose registrata resta visibile se l\'orario cambia', () async {
    final repo = newRepo();
    final med = lev();
    repo.upsertMedication(med);
    repo.logDose('lev', DateTime(2026, 5, 10, 8), DoseStatus.taken);

    med.times = [const DayTime(9, 0)];
    repo.upsertMedication(med);

    final doses = repo.dosesFor(day);
    expect(doses.map((d) => d.scheduledAt.hour), [8, 9]);
    expect(doses.first.log?.status, DoseStatus.taken);
    expect(doses.last.log, isNull);
  });

  test('removeMedication: fuori dalla terapia, ma lo storico ne mostra il nome',
      () async {
    final repo = newRepo();
    repo.upsertMedication(lev());
    repo.logDose('lev', DateTime(2026, 5, 10, 8), DoseStatus.taken);
    repo.removeMedication('lev');

    expect(repo.medications, isEmpty);
    expect(repo.activeMedications, isEmpty);
    expect(repo.doseLogs, hasLength(1));
    // La dose già registrata resta visibile col nome del farmaco.
    final doses = repo.dosesFor(day);
    expect(doses, hasLength(1));
    expect(doses.single.med.name, lev().name);
    expect(doses.single.log?.status, DoseStatus.taken);
    expect(repo.medicationById('lev')?.name, lev().name);
    // Nessuna dose prevista nei giorni senza registrazioni.
    expect(repo.dosesFor(DateTime(2026, 5, 11)), isEmpty);

    // Anche dopo il riavvio.
    await repo.flush();
    final reloaded = newRepo();
    await reloaded.load();
    expect(reloaded.medications, isEmpty);
    expect(reloaded.removedMedications.single.id, 'lev');
    expect(reloaded.dosesFor(day).single.med.name, lev().name);
  });

  test('check-in: uno per giorno, normalizzato a mezzanotte', () async {
    final repo = newRepo();
    repo.saveCheckIn(
        DailyCheckIn(day: DateTime(2026, 5, 10, 7, 45), sleepQuality: 1));
    repo.saveCheckIn(DailyCheckIn(
        day: DateTime(2026, 5, 10, 9),
        sleepQuality: 3,
        factorKeys: {'stress'}));
    repo.saveCheckIn(DailyCheckIn(day: DateTime(2026, 5, 9)));

    expect(repo.checkIns, hasLength(2));
    expect(repo.checkIns.first.day, DateTime(2026, 5, 9));
    final c = repo.checkInFor(DateTime(2026, 5, 10, 23, 59))!;
    expect(c.sleepQuality, 3);
    expect(c.factorKeys, {'stress'});
  });

  test('contatti: upsert per id e rimozione', () async {
    final repo = newRepo();
    repo.upsertContact(EmergencyContact(id: 'a', name: 'Anna', phone: '333'));
    repo.upsertContact(EmergencyContact(
        id: 'a', name: 'Anna', phone: '334', relation: 'sorella'));
    repo.upsertContact(EmergencyContact(id: 'b', name: 'Bruno', phone: '335'));
    expect(repo.contacts.map((c) => c.phone), ['334', '335']);
    repo.removeContact('b');
    expect(repo.contacts.single.relation, 'sorella');
  });

  test('persistenza cifrata e ricarica completa', () async {
    final repo = newRepo();
    var notified = 0;
    repo.addListener(() => notified++);
    repo.upsertMedication(lev());
    repo.logDose('lev', DateTime(2026, 5, 10, 8), DoseStatus.taken);
    repo.saveCheckIn(DailyCheckIn(
        day: day,
        sleepHours: 5.5,
        factorKeys: {'sleep_poor'},
        note: 'notte agitata'));
    repo.upsertContact(
        EmergencyContact(id: 'a', name: 'Anna', phone: '+39 333 1234567'));
    await repo.flush();
    expect(notified, 4);

    final prefs = await SharedPreferences.getInstance();
    final payload = prefs.getString(CareRepository.storageKey)!;
    for (final secret in [
      'Levetiracetam',
      'notte agitata',
      'Anna',
      '1234567'
    ]) {
      expect(payload, isNot(contains(secret)));
    }

    final reloaded = newRepo(MemorySecureKeyStore(keys.values));
    await reloaded.load();
    expect(reloaded.medications.single.name, 'Levetiracetam');
    expect(reloaded.medications.single.times,
        [const DayTime(20, 0), const DayTime(8, 0)]);
    expect(reloaded.dosesFor(day).first.log?.status, DoseStatus.taken);
    expect(reloaded.checkInFor(day)?.sleepHours, 5.5);
    expect(reloaded.checkInFor(day)?.note, 'notte agitata');
    expect(reloaded.contacts.single.phone, '+39 333 1234567');
  });

  test('dato corrotto → vuoto, senza crash e senza sovrascrivere', () async {
    SharedPreferences.setMockInitialValues(
        {CareRepository.storageKey: '{"v":1,"alg":"AES-GCM-256","box":"xx"}'});
    final repo = newRepo();

    await repo.load();
    expect(repo.isLoaded, isTrue);
    expect(repo.medications, isEmpty);
    expect(repo.hadUnreadableData, isTrue);

    repo.upsertMedication(lev());
    await repo.flush();

    final prefs = await SharedPreferences.getInstance();
    final copies = prefs
        .getKeys()
        .where((k) => k.startsWith('${CareRepository.storageKey}.unreadable.'))
        .toList();
    expect(copies, hasLength(1));
    expect(prefs.getString(copies.single),
        '{"v":1,"alg":"AES-GCM-256","box":"xx"}');
  });

  test('JSON decifrato ma malformato → vuoto, nessun dato parziale', () async {
    final store =
        EncryptedJsonStore(CareRepository.storageKey, secureKeyStore: keys);
    await store.write('{"medications":[{"id":"x","name":"ok"}],'
        '"doseLogs":[{"medicationId":"x"}]}');

    final repo = newRepo();
    await repo.load();
    expect(repo.medications, isEmpty);
    expect(repo.doseLogs, isEmpty);
  });
}
