import 'package:aura/services/encrypted_store.dart';

/// Custode di chiavi in memoria per i test (al posto del Keystore).
class MemorySecureKeyStore implements SecureKeyStore {
  MemorySecureKeyStore([Map<String, String>? initial]) : values = {...?initial};

  final Map<String, String> values;
  int writes = 0;

  @override
  Future<String?> read(String key) async {
    // Lascia spazio ad altre letture concorrenti, come il plugin reale.
    await Future<void>.delayed(Duration.zero);
    return values[key];
  }

  @override
  Future<void> write(String key, String? value) async {
    writes++;
    if (value == null) {
      values.remove(key);
    } else {
      values[key] = value;
    }
  }
}

/// Custode che non risponde (es. Keystore non disponibile): ogni accesso
/// alla chiave lancia, quindi cifrare e decifrare falliscono.
class FailingSecureKeyStore implements SecureKeyStore {
  @override
  Future<String?> read(String key) async =>
      throw StateError('Keystore non disponibile');

  @override
  Future<void> write(String key, String? value) async =>
      throw StateError('Keystore non disponibile');
}
