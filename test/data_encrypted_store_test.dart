import 'package:aura/data/event_repository.dart';
import 'package:aura/model/seizure_event.dart';
import 'package:aura/services/encrypted_event_store.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'data_fakes.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  Future<Map<String, Object?>> disk() async {
    final prefs = await SharedPreferences.getInstance();
    return {for (final k in prefs.getKeys()) k: prefs.get(k)};
  }

  test('roundtrip: sul disco solo ciphertext', () async {
    const json = '{"name":"Levetiracetam","note":"dato sensibile"}';
    final store = EncryptedJsonStore('care_v1_encrypted',
        secureKeyStore: MemorySecureKeyStore());

    await store.write(json);

    final onDisk = await disk();
    expect(onDisk.keys, ['care_v1_encrypted']);
    final payload = onDisk['care_v1_encrypted'] as String;
    expect(payload, isNot(contains('Levetiracetam')));
    expect(payload, isNot(contains('dato sensibile')));
    expect(payload, contains('AES-GCM-256'));
    expect(await store.read(), json);
  });

  test('read senza dati → null', () async {
    final store = EncryptedJsonStore('settings_v1_encrypted',
        secureKeyStore: MemorySecureKeyStore());
    expect(await store.read(), isNull);
  });

  test('gli store condividono una sola chiave, creata una volta', () async {
    final keys = MemorySecureKeyStore();
    final events = EncryptedEventStore(secureKeyStore: keys);
    final care = EncryptedJsonStore('care_v1_encrypted', secureKeyStore: keys);
    final settings =
        EncryptedJsonStore('settings_v1_encrypted', secureKeyStore: keys);

    // Primo avvio: tre store scrivono in parallelo senza chiave esistente.
    await Future.wait([
      events.write('[1]'),
      care.write('{"c":2}'),
      settings.write('{"s":3}'),
    ]);

    expect(keys.writes, 1);
    expect(keys.values.keys, [EncryptedJsonStore.keyStorageKey]);
    expect(EncryptedJsonStore.keyStorageKey, EncryptedEventStore.keyStorageKey);
    expect(EncryptedJsonStore.keyStorageKey, 'events_v2_key');

    // Un nuovo processo (nessuna cache) con la chiave persistita legge tutto.
    final restarted = MemorySecureKeyStore(keys.values);
    expect(await EncryptedEventStore(secureKeyStore: restarted).read(), '[1]');
    expect(
        await EncryptedJsonStore('care_v1_encrypted', secureKeyStore: restarted)
            .read(),
        '{"c":2}');
    expect(
        await EncryptedJsonStore('settings_v1_encrypted',
                secureKeyStore: restarted)
            .read(),
        '{"s":3}');
  });

  test('chiave diversa → il payload non si decifra', () async {
    final store = EncryptedJsonStore('care_v1_encrypted',
        secureKeyStore: MemorySecureKeyStore());
    await store.write('{"segreto":true}');

    final other = EncryptedJsonStore('care_v1_encrypted',
        secureKeyStore: MemorySecureKeyStore());
    await expectLater(other.read(), throwsA(anything));
  });

  test('migrazione generica da una chiave legacy in chiaro', () async {
    SharedPreferences.setMockInitialValues({'old_plain': '{"vecchio":"dato"}'});
    final store = EncryptedJsonStore('new_encrypted',
        legacyKey: 'old_plain', secureKeyStore: MemorySecureKeyStore());

    expect(await store.read(), '{"vecchio":"dato"}');

    final onDisk = await disk();
    expect(onDisk.containsKey('old_plain'), isFalse);
    expect(onDisk['new_encrypted'] as String, isNot(contains('vecchio')));
    expect(await store.read(), '{"vecchio":"dato"}');
  });

  test('EncryptedEventStore migra events_v1 come nella v1', () async {
    const raw = '[{"id":"1","startedAt":"2026-01-01T10:00:00.000",'
        '"status":"draft","descriptorKeys":[]}]';
    SharedPreferences.setMockInitialValues({'events_v1': raw});

    final repo = EventRepository(
        store: EncryptedEventStore(secureKeyStore: MemorySecureKeyStore()));
    await repo.load();

    expect(repo.events.single.id, '1');
    expect(repo.events.single.reporter, Reporter.self);
    expect(repo.events.single.contextKeys, isEmpty);
    final onDisk = await disk();
    expect(onDisk.containsKey('events_v1'), isFalse);
    expect(onDisk.containsKey('events_v2_encrypted'), isTrue);
  });

  test('le scritture sono in ordine: vince l\'ultima', () async {
    final store = EncryptedJsonStore('care_v1_encrypted',
        secureKeyStore: MemorySecureKeyStore());
    for (var i = 0; i < 20; i++) {
      store.write('{"i":$i}');
    }
    expect(await store.read(), '{"i":19}');
  });

  List<String> copiesOf(Map<String, Object?> onDisk, String key) =>
      onDisk.keys.where((k) => k.startsWith('$key.unreadable.')).toList()
        ..sort();

  test('payload corrotto: read lancia, quarantine conserva il ciphertext',
      () async {
    SharedPreferences.setMockInitialValues({'care_v1_encrypted': 'non json'});
    final store = EncryptedJsonStore('care_v1_encrypted',
        secureKeyStore: MemorySecureKeyStore());

    await expectLater(store.read(), throwsA(anything));
    await store.quarantine();
    await store.write('{"nuovo":1}');

    final onDisk = await disk();
    final copies = copiesOf(onDisk, 'care_v1_encrypted');
    expect(copies, hasLength(1));
    // <chiave>.unreadable.<data e ora UTC>
    expect(copies.single,
        matches(RegExp(r'^care_v1_encrypted\.unreadable\.\d{8}T\d{9}Z$')));
    expect(onDisk[copies.single], 'non json');
    expect(await store.read(), '{"nuovo":1}');
    expect(await store.quarantinedKeys(), copies);
  });

  test('quarantena: ogni guasto ha la sua copia, niente doppioni, max 5',
      () async {
    final prefs = await SharedPreferences.getInstance();
    final store = EncryptedJsonStore('care_v1_encrypted',
        secureKeyStore: MemorySecureKeyStore());

    await prefs.setString('care_v1_encrypted', 'guasto 0');
    await store.quarantine();
    // Stesso payload ancora illeggibile al riavvio: nessuna copia in più.
    await store.quarantine();
    expect(copiesOf(await disk(), 'care_v1_encrypted'), hasLength(1));

    // Un secondo guasto diverso non sovrascrive il primo.
    await prefs.setString('care_v1_encrypted', 'guasto 1');
    await store.quarantine();
    var onDisk = await disk();
    var copies = copiesOf(onDisk, 'care_v1_encrypted');
    expect(copies.map((k) => onDisk[k]), ['guasto 0', 'guasto 1']);

    for (var i = 2; i < 8; i++) {
      await prefs.setString('care_v1_encrypted', 'guasto $i');
      await store.quarantine();
    }
    onDisk = await disk();
    copies = copiesOf(onDisk, 'care_v1_encrypted');
    expect(copies, hasLength(EncryptedJsonStore.maxQuarantineCopies));
    // Restano le 5 più recenti, in ordine.
    expect(copies.map((k) => onDisk[k]),
        ['guasto 3', 'guasto 4', 'guasto 5', 'guasto 6', 'guasto 7']);
  });

  test('write non cancella il legacy: solo la migrazione verificata', () async {
    SharedPreferences.setMockInitialValues({'old_plain': '{"v":1}'});
    final store = EncryptedJsonStore('new_encrypted',
        legacyKey: 'old_plain', secureKeyStore: MemorySecureKeyStore());

    await store.write('{"altro":2}');
    expect((await disk())['old_plain'], '{"v":1}');
  });

  test('migrazione fallita: il legacy resta, poi viene messo da parte',
      () async {
    const raw = '[{"id":"1","startedAt":"2026-01-01T10:00:00.000",'
        '"status":"draft","descriptorKeys":[]}]';
    SharedPreferences.setMockInitialValues({'events_v1': raw});
    final failing =
        EncryptedEventStore(secureKeyStore: FailingSecureKeyStore());

    // La cifratura non riesce: read lancia e il legacy non si tocca.
    await expectLater(failing.read(), throwsA(anything));
    expect((await disk())['events_v1'], raw);

    // Il repository mette da parte anche il legacy e lo segnala.
    final repo = EventRepository(store: failing);
    await repo.load();
    expect(repo.hadUnreadableData, isTrue);
    expect(repo.events, isEmpty);
    var onDisk = await disk();
    expect(onDisk.containsKey('events_v1'), isFalse);
    final legacyCopies = copiesOf(onDisk, 'events_v1');
    expect(legacyCopies, hasLength(1));
    expect(onDisk[legacyCopies.single], raw);

    // Le scritture successive (anche riuscite) non toccano la copia.
    final working = EncryptedEventStore(secureKeyStore: MemorySecureKeyStore());
    await working.write('[]');
    onDisk = await disk();
    expect(onDisk[legacyCopies.single], raw);
  });

  test('EventRepository: dato corrotto → vuoto, senza crash né perdita',
      () async {
    SharedPreferences.setMockInitialValues({'events_v2_encrypted': '{rotto'});
    final repo = EventRepository(
        store: EncryptedEventStore(secureKeyStore: MemorySecureKeyStore()));

    await repo.load();

    expect(repo.isLoaded, isTrue);
    expect(repo.events, isEmpty);
    expect(repo.hadUnreadableData, isTrue);
    final onDisk = await disk();
    final copies = copiesOf(onDisk, 'events_v2_encrypted');
    expect(onDisk[copies.single], '{rotto');

    // Una nuova registrazione non cancella la copia.
    repo.quickCapture();
    await repo.flush();
    expect((await disk())[copies.single], '{rotto');
  });

  test('EventRepository: dati leggibili → nessun avviso', () async {
    final repo = EventRepository(
        store: EncryptedEventStore(secureKeyStore: MemorySecureKeyStore()));
    await repo.load();
    expect(repo.hadUnreadableData, isFalse);
  });

  test('EventRepository: quickCapture con reporter e update persistono',
      () async {
    final keys = MemorySecureKeyStore();
    final t0 = DateTime(2026, 3, 1, 9, 30);
    final repo = EventRepository(
        store: EncryptedEventStore(secureKeyStore: keys), clock: () => t0);
    await repo.load();

    final e =
        repo.quickCapture(kind: EventKind.aura, reporter: Reporter.witness);
    e.endedAt = t0.add(const Duration(minutes: 2));
    e.contextKeys.add('sleep_poor');
    repo.update(e);

    // Evento creato fuori dal repository (es. testimone) → aggiunto.
    final witness = SeizureEvent(
      id: 'w1',
      startedAt: DateTime(2026, 2, 28, 22),
      reporter: Reporter.witness,
    );
    repo.update(witness);
    await repo.flush();

    final reloaded = EventRepository(
        store: EncryptedEventStore(
            secureKeyStore: MemorySecureKeyStore(keys.values)));
    await reloaded.load();

    expect(reloaded.events.map((e) => e.id), [e.id, 'w1']);
    final r = reloaded.events.first;
    expect(r.kind, EventKind.aura);
    expect(r.reporter, Reporter.witness);
    expect(r.duration, const Duration(minutes: 2));
    expect(r.contextKeys, {'sleep_poor'});

    final payload = (await disk())['events_v2_encrypted'] as String;
    expect(payload, isNot(contains('sleep_poor')));
    expect(payload, isNot(contains('witness')));
  });

  test('quickCapture: id univoci anche con lo stesso istante', () async {
    final t0 = DateTime(2026, 3, 1, 9, 30);
    final repo = EventRepository(
        store: EncryptedEventStore(secureKeyStore: MemorySecureKeyStore()),
        clock: () => t0);
    final a = repo.quickCapture();
    final b = repo.quickCapture();
    expect(a.id, isNot(b.id));
    await repo.flush();
  });
}
