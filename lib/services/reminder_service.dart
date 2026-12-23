import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest_all.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

import '../model/care.dart';

/// Promemoria **locali** (nessuna rete): check-in mattutino e orari dei
/// farmaci. I testi sono neutri: in lock screen non compare alcun dato
/// sanitario (né nomi di farmaci né la parola "crisi").
abstract class ReminderService {
  /// Prepara il servizio (fusi orari, canale notifiche). Non chiede permessi.
  Future<void> init();

  /// Cancella e ripianifica tutti i promemoria secondo [settings] e i
  /// farmaci attivi in [medications].
  Future<void> reschedule(AppSettings settings, List<Medication> medications);

  /// Chiede il permesso di mostrare notifiche (Android 13+). Da chiamare
  /// **solo** in risposta a un gesto dell'utente (es. attivazione di un
  /// promemoria nelle impostazioni). Restituisce `true` se concesso.
  Future<bool> requestPermission() async => true;
}

/// Un promemoria giornaliero da pianificare.
@immutable
class PlannedReminder {
  const PlannedReminder(this.id, this.time, this.kind);

  /// Id stabile della notifica (1 = check-in, 100+ = farmaci).
  final int id;
  final DayTime time;
  final ReminderKind kind;

  @override
  bool operator ==(Object other) =>
      other is PlannedReminder &&
      other.id == id &&
      other.time == time &&
      other.kind == kind;

  @override
  int get hashCode => Object.hash(id, time, kind);

  @override
  String toString() => 'PlannedReminder($id, ${time.label}, ${kind.name})';
}

enum ReminderKind { checkIn, medication }

/// Calcolo puro dei promemoria: un check-in (se attivo) e **una notifica per
/// ogni orario distinto** dei farmaci attivi (più farmaci alla stessa ora →
/// un solo promemoria). Ordinati per orario.
List<PlannedReminder> planReminders(
    AppSettings settings, List<Medication> medications) {
  final plan = <PlannedReminder>[];
  if (settings.morningCheckInReminder) {
    plan.add(PlannedReminder(
        checkInReminderId, settings.morningCheckInTime, ReminderKind.checkIn));
  }
  if (settings.medicationReminders) {
    final times = <DayTime>{
      for (final m in medications.where((m) => m.active)) ...m.times,
    }.toList()
      ..sort(
          (a, b) => (a.hour * 60 + a.minute).compareTo(b.hour * 60 + b.minute));
    for (var i = 0; i < times.length && i < maxMedicationReminders; i++) {
      plan.add(PlannedReminder(
          medicationReminderBaseId + i, times[i], ReminderKind.medication));
    }
  }
  return plan;
}

const checkInReminderId = 1;
const medicationReminderBaseId = 100;

/// Limite prudente (Android tiene al massimo ~500 allarmi per app).
const maxMedicationReminders = 48;

/// Nessun promemoria: web, desktop di anteprima, test.
class NoopReminderService extends ReminderService {
  @override
  Future<void> init() async {}

  @override
  Future<void> reschedule(
      AppSettings settings, List<Medication> medications) async {}

  @override
  Future<bool> requestPermission() async => false;
}

/// Implementazione Android con `flutter_local_notifications`.
///
/// Pianificazione **inesatta** (`inexactAllowWhileIdle`): un promemoria può
/// arrivare con qualche minuto di scarto, ma non serve il permesso di allarmi
/// esatti. Ogni errore di piattaforma (plugin assente nei test, permesso
/// negato) viene assorbito: i promemoria non devono mai bloccare l'app.
class LocalReminderService extends ReminderService {
  LocalReminderService([FlutterLocalNotificationsPlugin? plugin])
      : _plugin = plugin ?? FlutterLocalNotificationsPlugin();

  final FlutterLocalNotificationsPlugin _plugin;
  Future<bool>? _ready;
  Future<void> _queue = Future<void>.value();

  static const _channelId = 'aura_reminders';
  static const _channelName = 'Promemoria';
  static const _title = 'Aura: promemoria';
  static const _checkInBody = 'Hai un momento per Aura?';
  static const _medicationBody = 'È l\'ora di un promemoria.';

  static const _details = NotificationDetails(
    android: AndroidNotificationDetails(
      _channelId,
      _channelName,
      channelDescription: 'Promemoria giornalieri impostati in Aura.',
      importance: Importance.defaultImportance,
      priority: Priority.defaultPriority,
      category: AndroidNotificationCategory.reminder,
      visibility: NotificationVisibility.private,
    ),
  );

  bool get _isAndroid =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  @override
  Future<void> init() => _ensureReady();

  Future<bool> _ensureReady() => _ready ??= _doInit();

  Future<bool> _doInit() async {
    if (!_isAndroid) return false;
    try {
      tzdata.initializeTimeZones();
      try {
        final info = await FlutterTimezone.getLocalTimezone();
        tz.setLocalLocation(tz.getLocation(info.identifier));
      } catch (e) {
        // Mai UTC: i promemoria arriverebbero sfasati di ore. Si usa lo
        // scarto attuale del telefono (senza cambi di ora legale).
        debugPrint('Aura: fuso orario locale non disponibile, uso lo scarto '
            'attuale (${e.runtimeType})');
        tz.setLocalLocation(fixedOffsetLocation(DateTime.now().timeZoneOffset));
      }
      await _plugin.initialize(
        settings: const InitializationSettings(
          android: AndroidInitializationSettings('@mipmap/ic_launcher'),
        ),
      );
      return true;
    } catch (e) {
      debugPrint('Aura: promemoria non disponibili (${e.runtimeType})');
      return false;
    }
  }

  @override
  Future<bool> requestPermission() async {
    if (!await _ensureReady()) return false;
    try {
      final android = _plugin.resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>();
      return await android?.requestNotificationsPermission() ?? false;
    } catch (e) {
      debugPrint('Aura: richiesta permesso notifiche non riuscita '
          '(${e.runtimeType})');
      return false;
    }
  }

  @override
  Future<void> reschedule(AppSettings settings, List<Medication> medications) {
    // Le ripianificazioni sono in coda: due chiamate ravvicinate non si
    // mescolano (cancelAll dell'una a metà della pianificazione dell'altra).
    final plan = planReminders(settings, medications);
    final next = _queue.then((_) => _apply(plan));
    _queue = next;
    return next;
  }

  Future<void> _apply(List<PlannedReminder> plan) async {
    if (!await _ensureReady()) return;
    try {
      await _plugin.cancelAll();
      for (final r in plan) {
        await _plugin.zonedSchedule(
          id: r.id,
          title: _title,
          body: r.kind == ReminderKind.checkIn ? _checkInBody : _medicationBody,
          scheduledDate: _nextInstanceOf(r.time),
          notificationDetails: _details,
          androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
          matchDateTimeComponents: DateTimeComponents.time,
        );
      }
    } catch (e) {
      debugPrint('Aura: pianificazione promemoria non riuscita '
          '(${e.runtimeType})');
    }
  }

  static tz.TZDateTime _nextInstanceOf(DayTime t) {
    final now = tz.TZDateTime.now(tz.local);
    var at =
        tz.TZDateTime(tz.local, now.year, now.month, now.day, t.hour, t.minute);
    if (!at.isAfter(now)) {
      at = tz.TZDateTime(
          tz.local, now.year, now.month, now.day + 1, t.hour, t.minute);
    }
    return at;
  }
}

/// Fuso a scarto fisso (es. +01:00), usato solo se il fuso del telefono non
/// è disponibile: meglio dell'UTC, anche se non segue l'ora legale.
tz.Location fixedOffsetLocation(Duration offset) {
  final minutes = offset.inMinutes;
  final sign = minutes < 0 ? '-' : '+';
  final abs = minutes.abs();
  final name = 'UTC$sign${(abs ~/ 60).toString().padLeft(2, '0')}:'
      '${(abs % 60).toString().padLeft(2, '0')}';
  return tz.Location(name, [
    tz.minTime
  ], [
    0
  ], [
    tz.TimeZone(Duration(minutes: minutes), isDst: false, abbreviation: name)
  ]);
}

/// Istanza condivisa: no-op su web; su Android usa le notifiche locali (e si
/// disattiva da sola dove il plugin non c'è, come nei test).
final ReminderService reminderService =
    kIsWeb ? NoopReminderService() : LocalReminderService();
