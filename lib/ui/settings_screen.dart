import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show NumberFormat;

import '../data/care_repository.dart';
import '../data/settings_repository.dart';
import '../model/care.dart';
import '../services/reminder_service.dart';
import '../services/report_pdf.dart';
import 'dialogs.dart';
import 'l10n.dart';
import 'more_screen.dart' show MachineTranslationNotice;

/// Lingue dell'app: ogni nome è scritto **nella sua lingua** (non si
/// traduce: chi non legge l'italiano deve riconoscere la propria).
const Map<String, String> appLanguageNames = {
  'it': 'Italiano',
  'en': 'English',
  'ar': 'العربية',
  'uk': 'Українська',
  'zh': '中文 (简体)',
  'bn': 'বাংলা',
};

/// Lingue del report PDF per il medico. Il bengalese è escluso: la libreria
/// pdf non compone le legature bengalesi (decisione del proprietario, 2026-12-22).
const Map<String, String> reportLanguageNames = {
  'it': 'Italiano',
  'en': 'English',
  'ar': 'العربية',
  'uk': 'Українська',
  'zh': '中文 (简体)',
};

/// Lingua del report da usare: quella salvata se il PDF la supporta,
/// altrimenti l'italiano (il medico in Italia legge italiano).
String effectiveReportLanguage(AppSettings s) =>
    reportLanguageNames.containsKey(s.reportLanguageCode)
        ? s.reportLanguageCode
        : 'it';

/// **Impostazioni**: aspetto (tema, contrasto, dimensione del testo), lingua
/// dell'app e del report, promemoria locali e una sezione Privacy in parole
/// semplici.
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  /// Valore dello slider mentre lo si trascina; salvato al rilascio.
  double? _draftScale;

  Future<void> _reschedule() => reminderService.reschedule(
      settingsRepository.settings, careRepository.medications);

  /// Attiva/disattiva un promemoria. All'attivazione chiede il permesso
  /// delle notifiche (gesto esplicito dell'utente): se negato, il
  /// promemoria resta spento e lo diciamo con gentilezza.
  Future<void> _setReminder(
      bool on, void Function(AppSettings, bool) apply) async {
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
    await _reschedule();
  }

  Future<void> _pickCheckInTime(DayTime current) async {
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
    await _reschedule();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l.settingsTitle)),
      body: SafeArea(
        child: ListenableBuilder(
          listenable: settingsRepository,
          builder: (context, _) {
            final s = settingsRepository.settings;
            final t = Theme.of(context).textTheme;
            return ListView(
              padding: const EdgeInsetsDirectional.only(bottom: 32),
              children: [
                _Header(l.settingsAppearance),
                RadioGroup<AppThemeMode>(
                  groupValue: s.themeMode,
                  onChanged: (m) {
                    if (m == null) return;
                    settingsRepository.update((x) => x.themeMode = m);
                  },
                  child: Column(
                    children: [
                      RadioListTile<AppThemeMode>(
                        value: AppThemeMode.system,
                        title: Text(l.settingsThemeSystem),
                      ),
                      RadioListTile<AppThemeMode>(
                        value: AppThemeMode.light,
                        title: Text(l.settingsThemeLight),
                      ),
                      RadioListTile<AppThemeMode>(
                        value: AppThemeMode.dark,
                        title: Text(l.settingsThemeDark),
                      ),
                    ],
                  ),
                ),
                SwitchListTile(
                  title: Text(l.settingsHighContrast),
                  subtitle: Text(l.settingsHighContrastSubtitle),
                  value: s.highContrast,
                  onChanged: (v) =>
                      settingsRepository.update((x) => x.highContrast = v),
                ),
                _TextScaleTile(
                  saved: s.textScale,
                  draft: _draftScale,
                  onDraft: (v) => setState(() => _draftScale = v),
                  onCommit: (v) {
                    setState(() => _draftScale = null);
                    settingsRepository.update((x) => x.textScale = v);
                  },
                ),
                const Divider(height: 32),
                _Header(l.settingsLanguage),
                _LanguageSection(settings: s),
                const Divider(height: 32),
                _Header(l.settingsReminders),
                Padding(
                  padding:
                      const EdgeInsetsDirectional.symmetric(horizontal: 16),
                  child: Text(l.settingsRemindersIntro, style: t.bodyMedium),
                ),
                SwitchListTile(
                  title: Text(l.settingsMorningCheckIn),
                  subtitle: Text(l.settingsMorningCheckInSubtitle),
                  value: s.morningCheckInReminder,
                  onChanged: (v) =>
                      _setReminder(v, (x, on) => x.morningCheckInReminder = on),
                ),
                ListTile(
                  enabled: s.morningCheckInReminder,
                  minTileHeight: 60,
                  leading: const Icon(Icons.schedule),
                  title: Text(l.settingsCheckInTime),
                  subtitle: Text(formatDayTime(
                      s.morningCheckInTime, localeTagOf(context))),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => _pickCheckInTime(s.morningCheckInTime),
                ),
                SwitchListTile(
                  title: Text(l.settingsMedReminders),
                  subtitle: Text(l.settingsMedRemindersSubtitle),
                  value: s.medicationReminders,
                  onChanged: (v) =>
                      _setReminder(v, (x, on) => x.medicationReminders = on),
                ),
                const Divider(height: 32),
                _Header(l.settingsPrivacy),
                const _PrivacyText(),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Semantics(
        header: true,
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(16, 12, 16, 6),
          child: Text(text, style: Theme.of(context).textTheme.titleLarge),
        ),
      );
}

class _TextScaleTile extends StatelessWidget {
  const _TextScaleTile({
    required this.saved,
    required this.draft,
    required this.onDraft,
    required this.onCommit,
  });

  final double saved;
  final double? draft;
  final ValueChanged<double> onDraft;
  final ValueChanged<double> onCommit;

  @override
  Widget build(BuildContext context) {
    final value = (draft ?? saved).clamp(
        SettingsRepository.minTextScale, SettingsRepository.maxTextScale);
    // L'app applica già `saved` (moltiplicato per la scala di sistema):
    // l'anteprima ricava la base e mostra il valore che si sta scegliendo.
    final current = MediaQuery.textScalerOf(context).scale(1);
    final base = saved > 0 ? current / saved : current;
    final percentFormat =
        NumberFormat.percentPattern(intlLocale(localeTagOf(context)));
    final percent = percentFormat.format(value);
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(16, 8, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(context.l10n.settingsTextSize(percent),
              style: Theme.of(context).textTheme.titleMedium),
          Slider(
            min: SettingsRepository.minTextScale,
            max: SettingsRepository.maxTextScale,
            divisions: 12,
            value: value.toDouble(),
            label: percent,
            semanticFormatterCallback: (v) =>
                context.l10n.settingsTextSize(percentFormat.format(v)),
            onChanged: onDraft,
            onChangeEnd: onCommit,
          ),
          Container(
            padding: const EdgeInsetsDirectional.all(14),
            decoration: BoxDecoration(
              border: Border.all(color: Theme.of(context).colorScheme.outline),
              borderRadius: BorderRadius.circular(12),
            ),
            child: MediaQuery(
              data: MediaQuery.of(context)
                  .copyWith(textScaler: TextScaler.linear(base * value)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(context.l10n.settingsPreview,
                      style: Theme.of(context).textTheme.labelLarge),
                  const SizedBox(height: 4),
                  Text(context.l10n.settingsPreviewQuestion,
                      style: Theme.of(context).textTheme.titleLarge),
                  Text(context.l10n.settingsPreviewSkip,
                      style: Theme.of(context).textTheme.bodyLarge),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PrivacyText extends StatelessWidget {
  const _PrivacyText();

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final l = context.l10n;
    Widget item(IconData icon, String text) => ListTile(
          leading: Icon(icon),
          title: Text(text, style: t.bodyLarge),
          minVerticalPadding: 10,
        );
    return Column(
      children: [
        item(Icons.lock_outline, l.settingsPrivacyLocal),
        item(Icons.cloud_off_outlined, l.settingsPrivacyOffline),
        item(Icons.sos_outlined, l.settingsPrivacySos),
        item(Icons.picture_as_pdf_outlined, l.settingsPrivacyPdf),
      ],
    );
  }
}

/// Lingua dell'app e lingua del report per il medico, indipendenti: chi usa
/// l'app in arabo può dare al medico il PDF in italiano.
class _LanguageSection extends StatelessWidget {
  const _LanguageSection({required this.settings});

  final AppSettings settings;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final t = Theme.of(context).textTheme;
    final appLanguage = settings.languageCode ?? 'it';
    Widget label(String text) => Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(16, 8, 16, 0),
          child: Text(text, style: t.titleMedium),
        );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        label(l.settingsAppLanguage),
        RadioGroup<String>(
          groupValue: appLanguage,
          onChanged: (code) {
            if (code == null) return;
            settingsRepository.update((x) => x.languageCode = code);
          },
          child: Column(
            children: [
              for (final e in appLanguageNames.entries)
                RadioListTile<String>(
                  key: ValueKey('app-language-${e.key}'),
                  value: e.key,
                  title: Text(e.value),
                ),
            ],
          ),
        ),
        if (appLanguage != 'it')
          const Padding(
            padding: EdgeInsetsDirectional.symmetric(horizontal: 16),
            child: MachineTranslationNotice(),
          ),
        label(l.settingsReportLanguage),
        RadioGroup<String>(
          groupValue: effectiveReportLanguage(settings),
          onChanged: (code) {
            if (code == null) return;
            settingsRepository.update((x) => x.reportLanguageCode = code);
          },
          child: Column(
            children: [
              for (final e in reportLanguageNames.entries)
                RadioListTile<String>(
                  key: ValueKey('report-language-${e.key}'),
                  value: e.key,
                  title: Text(e.value),
                ),
            ],
          ),
        ),
        // Il bengalese c'è nell'app ma non nel PDF: la nota spiega perché
        // manca dall'elenco.
        Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(16, 0, 16, 8),
          child: Text(l.settingsReportBengaliUnavailable, style: t.bodyMedium),
        ),
      ],
    );
  }
}
