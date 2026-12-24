import 'package:flutter/material.dart';

import '../../data/care_repository.dart';
import '../../data/settings_repository.dart';
import '../../model/care.dart';
import '../../services/reminder_service.dart';
import '../../services/report_pdf.dart';
import '../dialogs.dart';
import '../l10n.dart';

/// Ripianifica i promemoria dopo ogni modifica a farmaci o impostazioni.
Future<void> rescheduleReminders() => reminderService.reschedule(
    settingsRepository.settings, careRepository.medications);

/// Attiva/disattiva un promemoria. All'attivazione chiede il permesso delle
/// notifiche (gesto esplicito dell'utente): se negato, il promemoria resta
/// spento e lo diciamo con gentilezza.
Future<void> _setReminder(BuildContext context, bool on,
    void Function(AppSettings, bool) apply) async {
  final messenger = ScaffoldMessenger.of(context);
  final denied = context.l10n.settingsNotificationsDenied;
  if (on) {
    final granted = await reminderService.requestPermission();
    if (!granted) {
      messenger.showSnackBar(SnackBar(
        content: Text(denied),
        duration: const Duration(seconds: 6),
      ));
      return;
    }
  }
  settingsRepository.update((s) => apply(s, on));
  await rescheduleReminders();
}

/// Interruttore dei promemoria dei farmaci. Lo stesso in Impostazioni e in
/// Farmaci: cambiarlo in un posto lo cambia anche nell'altro.
class MedicationReminderSwitch extends StatelessWidget {
  const MedicationReminderSwitch({super.key, this.contentPadding});

  final EdgeInsetsGeometry? contentPadding;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: settingsRepository,
        builder: (context, _) => SwitchListTile(
          contentPadding: contentPadding,
          title: Text(context.l10n.settingsMedReminders),
          subtitle: Text(context.l10n.settingsMedRemindersSubtitle),
          value: settingsRepository.settings.medicationReminders,
          onChanged: (v) =>
              _setReminder(context, v, (x, on) => x.medicationReminders = on),
        ),
      );
}

/// Interruttore e orario del promemoria del check-in. Lo stesso in
/// Impostazioni e in fondo al check-in.
class CheckInReminderSwitch extends StatelessWidget {
  const CheckInReminderSwitch({super.key, this.contentPadding});

  final EdgeInsetsGeometry? contentPadding;

  Future<void> _pickTime(BuildContext context, DayTime current) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: current.hour, minute: current.minute),
      helpText: context.l10n.settingsCheckInTime,
      cancelText: context.l10n.commonCancel,
      confirmText: context.l10n.commonOk,
    );
    if (picked == null) return;
    settingsRepository.update(
        (s) => s.morningCheckInTime = DayTime(picked.hour, picked.minute));
    await rescheduleReminders();
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: settingsRepository,
        builder: (context, _) {
          final l = context.l10n;
          final s = settingsRepository.settings;
          return Column(
            children: [
              SwitchListTile(
                contentPadding: contentPadding,
                title: Text(l.settingsMorningCheckIn),
                subtitle: Text(l.settingsMorningCheckInSubtitle),
                value: s.morningCheckInReminder,
                onChanged: (v) => _setReminder(
                    context, v, (x, on) => x.morningCheckInReminder = on),
              ),
              ListTile(
                contentPadding: contentPadding,
                enabled: s.morningCheckInReminder,
                minTileHeight: 60,
                leading: const Icon(Icons.schedule),
                title: Text(l.settingsCheckInTime),
                subtitle: Text(
                    formatDayTime(s.morningCheckInTime, localeTagOf(context))),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => _pickTime(context, s.morningCheckInTime),
              ),
            ],
          );
        },
      );
}
