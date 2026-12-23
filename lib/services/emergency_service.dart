import 'package:flutter/foundation.dart';
import 'package:url_launcher/url_launcher.dart';

/// Apre un URI con un'app esterna; `true` se è stata aperta.
typedef UriLauncher = Future<bool> Function(Uri uri);

/// Chiamate e SMS di emergenza. **Solo azioni avviate dall'utente**: ogni
/// metodo va chiamato dal tocco su un pulsante. Non invia nulla da solo: apre
/// il compositore (telefono o SMS) del sistema, dove l'utente conferma.
class EmergencyService {
  const EmergencyService({UriLauncher? launcher}) : _launcher = launcher;

  final UriLauncher? _launcher;

  /// Numero unico europeo di emergenza.
  static const emergencyNumber = '112';

  /// Apre il compositore telefonico con [phone]. `false` se il numero non è
  /// valido o nessuna app può gestire la chiamata.
  Future<bool> call(String phone) {
    final number = normalizePhone(phone);
    if (number == null) return Future.value(false);
    return _launch(Uri(scheme: 'tel', path: number));
  }

  /// Apre l'app SMS con [phone] e il testo [body] precompilato (l'utente
  /// deve premere "invia"). `false` se non è possibile.
  Future<bool> sms(String phone, String body) {
    final number = normalizePhone(phone);
    if (number == null) return Future.value(false);
    return _launch(smsUri(number, body));
  }

  /// URI `sms:` con il corpo codificato in percent-encoding (non `+` per gli
  /// spazi, che alcune app SMS mostrerebbero letteralmente).
  @visibleForTesting
  static Uri smsUri(String number, String body) => Uri(
        scheme: 'sms',
        path: number,
        query: body.isEmpty ? null : 'body=${Uri.encodeComponent(body)}',
      );

  /// Tiene solo cifre e un eventuale `+` iniziale; `null` se non resta nulla.
  static String? normalizePhone(String phone) {
    final trimmed = phone.trim();
    final digits = trimmed.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.isEmpty) return null;
    return trimmed.startsWith('+') ? '+$digits' : digits;
  }

  Future<bool> _launch(Uri uri) async {
    try {
      final launcher = _launcher;
      if (launcher != null) return await launcher(uri);
      return await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (e) {
      // Mai il messaggio: potrebbe contenere il numero.
      debugPrint('Aura: impossibile aprire ${uri.scheme} (${e.runtimeType})');
      return false;
    }
  }
}

/// Istanza condivisa.
const EmergencyService emergencyService = EmergencyService();
