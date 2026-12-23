import 'encrypted_store.dart';

export 'encrypted_store.dart'
    show EncryptedJsonStore, FlutterSecureKeyStore, SecureKeyStore;

/// Storage eventi cifrato: SharedPreferences contiene solo ciphertext; la
/// chiave AES resta nel secure storage della piattaforma.
///
/// È un [EncryptedJsonStore] con le chiavi storiche della v1: stesso payload
/// (`events_v2_encrypted`), stessa chiave AES (`events_v2_key`) e migrazione
/// automatica dal vecchio `events_v1` in chiaro.
class EncryptedEventStore extends EncryptedJsonStore {
  EncryptedEventStore({
    super.secureKeyStore,
    super.preferencesProvider,
    super.cipher,
  }) : super(encryptedStorageKey, legacyKey: legacyStorageKey);

  static const legacyStorageKey = 'events_v1';
  static const encryptedStorageKey = 'events_v2_encrypted';
  static const keyStorageKey = EncryptedJsonStore.keyStorageKey;
}
