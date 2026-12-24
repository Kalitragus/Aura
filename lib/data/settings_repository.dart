import 'dart:convert';

import 'package:flutter/foundation.dart';

import '../i18n/report_strings.dart' show resolveReportLanguage;
import '../model/care.dart';
import '../services/encrypted_store.dart';

/// Preferenze dell'app (tema, contrasto, testo, promemoria, istruzioni per
/// chi soccorre). Cifrate on-device (`settings_v1_encrypted`): le istruzioni
/// di soccorso possono contenere dati sanitari.
class SettingsRepository extends ChangeNotifier {
  SettingsRepository({EncryptedJsonStore? store})
      : _store = store ?? EncryptedJsonStore(storageKey);

  static const storageKey = 'settings_v1_encrypted';

  /// Intervallo ammesso per il moltiplicatore del testo.
  static const minTextScale = 1.0;
  static const maxTextScale = 1.6;

  /// Lingue dell'app (docs/RIFACIMENTO.md §8). L'italiano è la base.
  static const appLanguages = ['it', 'en', 'ar', 'uk', 'fr', 'es'];

  final EncryptedJsonStore _store;
  AppSettings _settings = AppSettings();
  bool _loaded = false;
  bool _hadUnreadableData = false;

  AppSettings get settings => _settings;

  bool get isLoaded => _loaded;

  /// true se all'avvio le preferenze salvate non erano leggibili: sono state
  /// conservate a parte e si è ripartiti dai valori predefiniti.
  bool get hadUnreadableData => _hadUnreadableData;

  /// Carica le preferenze salvate. Da chiamare una volta all'avvio.
  Future<void> load() async {
    try {
      final raw = await _store.read();
      if (raw != null) {
        final loaded = AppSettings.fromJson(
            (jsonDecode(raw) as Map).cast<String, dynamic>());
        _sanitize(loaded);
        _settings = loaded;
      }
    } catch (e) {
      debugPrint('Aura: storage impostazioni non leggibile (${e.runtimeType})');
      _hadUnreadableData = true;
      // Si riparte dai valori predefiniti; il ciphertext illeggibile resta da
      // parte e non viene sovrascritto.
      try {
        await _store.quarantine();
      } catch (e) {
        debugPrint(
            'Aura: impossibile conservare le impostazioni (${e.runtimeType})');
      }
    }
    _loaded = true;
    notifyListeners();
  }

  /// Modifica le preferenze e le salva:
  /// `settingsRepository.update((s) => s.highContrast = true);`
  void update(void Function(AppSettings) change) {
    change(_settings);
    _sanitize(_settings);
    notifyListeners();
    _persist();
  }

  /// Lingua dell'app; null = segue la lingua di sistema. Un codice non
  /// supportato equivale a null.
  void setLanguage(String? languageCode) =>
      update((s) => s.languageCode = languageCode);

  /// Lingua del report PDF, indipendente da quella dell'app. Un codice che
  /// non è una lingua del PDF (es. 'xx') diventa 'it'.
  void setReportLanguage(String languageCode) =>
      update((s) => s.reportLanguageCode = languageCode);

  /// Attende che i salvataggi in corso siano scritti.
  Future<void> flush() => _store.flush();

  Future<void> _persist() async {
    try {
      await _store.write(jsonEncode(_settings.toJson()));
    } catch (e) {
      debugPrint(
          'Aura: salvataggio impostazioni non riuscito (${e.runtimeType})');
    }
  }

  static void _sanitize(AppSettings s) {
    final scale = s.textScale;
    s.textScale = scale.isFinite
        ? scale.clamp(minTextScale, maxTextScale).toDouble()
        : AppSettings().textScale;
    if (!appLanguages.contains(s.languageCode)) s.languageCode = null;
    s.reportLanguageCode = resolveReportLanguage(s.reportLanguageCode);
  }
}

/// Istanza condivisa.
final SettingsRepository settingsRepository = SettingsRepository();
