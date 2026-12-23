import 'dart:async';
import 'dart:convert';

import 'package:cryptography/cryptography.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Piccola interfaccia per rendere testabile la custodia della chiave.
abstract class SecureKeyStore {
  Future<String?> read(String key);

  Future<void> write(String key, String? value);
}

/// Adapter reale: su Android passa da Android Keystore tramite il plugin.
class FlutterSecureKeyStore implements SecureKeyStore {
  const FlutterSecureKeyStore([this._storage = const FlutterSecureStorage()]);

  final FlutterSecureStorage _storage;

  @override
  Future<String?> read(String key) => _storage.read(key: key);

  @override
  Future<void> write(String key, String? value) =>
      _storage.write(key: key, value: value);
}

/// Storage JSON cifrato generico: SharedPreferences contiene solo ciphertext
/// (AES-GCM-256); la chiave AES resta nel secure storage della piattaforma.
///
/// Tutti gli store dell'app (eventi, cura, impostazioni) **condividono la
/// stessa chiave** [keyStorageKey]: un solo segreto nel Keystore, creato una
/// volta sola anche se più store partono in parallelo al primo avvio.
class EncryptedJsonStore {
  EncryptedJsonStore(
    this.storageKey, {
    this.legacyKey,
    SecureKeyStore secureKeyStore = const FlutterSecureKeyStore(),
    Future<SharedPreferences> Function()? preferencesProvider,
    Cipher? cipher,
  })  : _secureKeyStore = secureKeyStore,
        _preferencesProvider =
            preferencesProvider ?? SharedPreferences.getInstance,
        _cipher = cipher ?? AesGcm.with256bits();

  /// Chiave (nel secure storage) del segreto AES condiviso. Il nome resta
  /// quello della v1 per compatibilità con i dati già cifrati.
  static const keyStorageKey = 'events_v2_key';

  /// Suffisso con cui [quarantine] conserva un payload illeggibile:
  /// `<chiave>.unreadable.<data e ora UTC>`.
  static const quarantineSuffix = '.unreadable';

  /// Copie conservate al massimo per ogni chiave: oltre, si toglie la più
  /// vecchia.
  static const maxQuarantineCopies = 5;

  /// Chiave in SharedPreferences del payload cifrato.
  final String storageKey;

  /// Eventuale vecchio storage in chiaro da migrare (e poi cancellare).
  final String? legacyKey;

  final SecureKeyStore _secureKeyStore;
  final Future<SharedPreferences> Function() _preferencesProvider;
  final Cipher _cipher;

  /// Una sola creazione/lettura della chiave per custode, condivisa fra
  /// tutti gli store che usano lo stesso [SecureKeyStore].
  static final Expando<Future<SecretKey>> _keyCache =
      Expando<Future<SecretKey>>('aura_aes_key');

  /// Scritture serializzate: l'ultima `write` è sempre quella che resta.
  Future<void> _writeChain = Future<void>.value();

  /// Legge il JSON in chiaro. Se trova il vecchio storage in chiaro
  /// ([legacyKey]), lo cifra e lo restituisce; l'originale si cancella
  /// **solo** dopo una scrittura cifrata riuscita e una rilettura verificata.
  ///
  /// Lancia se il payload è corrotto o non decifrabile, o se la migrazione
  /// non riesce: chi chiama decide come degradare (di norma: [quarantine] e
  /// si riparte da vuoto senza sovrascrivere).
  Future<String?> read() async {
    await flush();
    final prefs = await _preferencesProvider();
    final encrypted = prefs.getString(storageKey);
    if (encrypted != null) {
      return _decrypt(encrypted);
    }

    final legacy = legacyKey == null ? null : prefs.getString(legacyKey!);
    if (legacy != null) {
      await _migrateLegacy(legacy);
      return legacy;
    }

    return null;
  }

  /// Cifra [legacy], lo rilegge e solo se coincide cancella il vecchio
  /// storage in chiaro. In caso di errore il legacy resta dov'è e l'errore
  /// risale a chi chiama.
  Future<void> _migrateLegacy(String legacy) async {
    await write(legacy);
    final prefs = await _preferencesProvider();
    final stored = prefs.getString(storageKey);
    if (stored == null || await _decrypt(stored) != legacy) {
      throw StateError('Migrazione non verificata: il legacy resta.');
    }
    await prefs.remove(legacyKey!);
  }

  /// Cifra e salva il JSON. Le scritture sono accodate nell'ordine di chiamata.
  /// Non tocca mai il vecchio storage in chiaro: lo cancella solo la
  /// migrazione verificata in [read].
  Future<void> write(String plainJson) {
    final next = _writeChain.catchError((Object _) {}).then((_) async {
      final prefs = await _preferencesProvider();
      final encrypted = await _encrypt(plainJson);
      await prefs.setString(storageKey, encrypted);
    });
    _writeChain = next;
    return next;
  }

  /// Attende che tutte le scritture accodate siano completate.
  Future<void> flush() => _writeChain.catchError((Object _) {});

  /// Mette da parte ciò che non si è riusciti a leggere, così la prima
  /// scrittura successiva non lo cancella:
  /// - il payload cifrato corrente (resta ciphertext: niente chiaro in più);
  /// - l'eventuale vecchio storage in chiaro non migrato, che viene poi tolto
  ///   dalla sua chiave originale (la copia è verificata prima).
  ///
  /// Ogni guasto ha la sua copia `<chiave>.unreadable.<data e ora>`; una copia
  /// identica a una già conservata non si duplica. Al massimo
  /// [maxQuarantineCopies] copie per chiave: oltre, cade la più vecchia.
  Future<void> quarantine() async {
    final prefs = await _preferencesProvider();
    final stamp = _timestamp(DateTime.now().toUtc());
    final current = prefs.getString(storageKey);
    if (current != null) {
      await _keepCopy(prefs, storageKey, current, stamp);
    }
    final legacy = legacyKey;
    if (legacy != null) {
      final plain = prefs.getString(legacy);
      if (plain != null && await _keepCopy(prefs, legacy, plain, stamp)) {
        await prefs.remove(legacy);
      }
    }
  }

  /// Copie conservate per [key] (chiavi complete), dalla più vecchia.
  Future<List<String>> quarantinedKeys([String? key]) async {
    final prefs = await _preferencesProvider();
    return _copiesOf(prefs, key ?? storageKey);
  }

  /// Salva [value] come copia di [key]. Restituisce true se la copia (nuova o
  /// già presente) è verificata sul disco.
  static Future<bool> _keepCopy(
      SharedPreferences prefs, String key, String value, String stamp) async {
    final copies = _copiesOf(prefs, key);
    if (copies.any((k) => prefs.getString(k) == value)) return true;

    final base = '$key$quarantineSuffix.$stamp';
    var copyKey = base;
    for (var i = 1; prefs.containsKey(copyKey); i++) {
      copyKey = '$base-${i.toString().padLeft(3, '0')}';
    }
    await prefs.setString(copyKey, value);
    final ok = prefs.getString(copyKey) == value;

    final all = _copiesOf(prefs, key);
    for (var i = 0; i < all.length - maxQuarantineCopies; i++) {
      if (all[i] == copyKey) continue;
      await prefs.remove(all[i]);
    }
    return ok;
  }

  /// La copia senza data (formato precedente) risulta la più vecchia.
  static List<String> _copiesOf(SharedPreferences prefs, String key) {
    final bare = '$key$quarantineSuffix';
    return prefs
        .getKeys()
        .where((k) => k == bare || k.startsWith('$bare.'))
        .toList()
      ..sort();
  }

  /// `20261222T153000123Z`: ordinabile come stringa.
  static String _timestamp(DateTime utc) {
    String two(int v) => v.toString().padLeft(2, '0');
    return '${utc.year.toString().padLeft(4, '0')}${two(utc.month)}'
        '${two(utc.day)}T${two(utc.hour)}${two(utc.minute)}${two(utc.second)}'
        '${utc.millisecond.toString().padLeft(3, '0')}Z';
  }

  Future<String> _encrypt(String plainJson) async {
    final key = await _loadOrCreateKey();
    final secretBox = await _cipher.encrypt(
      utf8.encode(plainJson),
      secretKey: key,
    );
    return jsonEncode({
      'v': 1,
      'alg': 'AES-GCM-256',
      'box': base64Encode(secretBox.concatenation()),
    });
  }

  Future<String> _decrypt(String encryptedJson) async {
    final decoded = jsonDecode(encryptedJson);
    if (decoded is! Map ||
        decoded['v'] != 1 ||
        decoded['alg'] != 'AES-GCM-256' ||
        decoded['box'] is! String) {
      throw const FormatException('Formato storage cifrato non supportato.');
    }

    final box = SecretBox.fromConcatenation(
      base64Decode(decoded['box'] as String),
      nonceLength: _cipher.nonceLength,
      macLength: _cipher.macAlgorithm.macLength,
    );
    final clearBytes = await _cipher.decrypt(
      box,
      secretKey: await _loadOrCreateKey(),
    );
    return utf8.decode(clearBytes);
  }

  Future<SecretKey> _loadOrCreateKey() {
    final cached = _keyCache[_secureKeyStore];
    if (cached != null) return cached;
    final future = _readOrCreateKey();
    _keyCache[_secureKeyStore] = future;
    // In caso di errore (es. Keystore momentaneamente non disponibile) non
    // teniamo in cache il fallimento: si riprova alla chiamata successiva.
    future.catchError((Object _) {
      if (identical(_keyCache[_secureKeyStore], future)) {
        _keyCache[_secureKeyStore] = null;
      }
      return SecretKey(const <int>[]);
    });
    return future;
  }

  Future<SecretKey> _readOrCreateKey() async {
    final encoded = await _secureKeyStore.read(keyStorageKey);
    if (encoded != null) {
      return SecretKey(base64Decode(encoded));
    }

    final key = await _cipher.newSecretKey();
    final bytes = await key.extractBytes();
    await _secureKeyStore.write(keyStorageKey, base64Encode(bytes));
    return key;
  }
}
