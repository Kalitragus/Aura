import 'package:flutter/material.dart';

import 'contacts_screen.dart';
import 'l10n.dart';
import 'medications_screen.dart';
import 'report_screen.dart';
import 'settings_screen.dart';
import 'widgets/sos_button.dart';

/// Scheda **Altro**: poche voci, grandi e ben distinte.
class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    void open(Widget screen) =>
        Navigator.of(context).push(MaterialPageRoute(builder: (_) => screen));
    return Scaffold(
      appBar: AppBar(
        title: Text(l.moreTitle),
        actions: const [SosButton()],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsetsDirectional.all(12),
          children: [
            // Avviso sulle traduzioni automatiche, per ogni lingua tranne
            // l'italiano (lingua di riferimento).
            if (context.languageCode != 'it') const MachineTranslationNotice(),
            _BigEntry(
              icon: Icons.medication_outlined,
              title: l.moreMeds,
              subtitle: l.moreMedsSubtitle,
              onTap: () => open(const MedicationsScreen()),
            ),
            _BigEntry(
              icon: Icons.contact_phone_outlined,
              title: l.moreContacts,
              subtitle: l.moreContactsSubtitle,
              onTap: () => open(const ContactsScreen()),
            ),
            _BigEntry(
              icon: Icons.description_outlined,
              title: l.moreReport,
              subtitle: l.moreReportSubtitle,
              onTap: () => open(const ReportScreen()),
            ),
            _BigEntry(
              icon: Icons.settings_outlined,
              title: l.moreSettings,
              subtitle: l.moreSettingsSubtitle,
              onTap: () => open(const SettingsScreen()),
            ),
          ],
        ),
      ),
    );
  }
}

class _BigEntry extends StatelessWidget {
  const _BigEntry({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      margin: const EdgeInsetsDirectional.only(bottom: 10),
      clipBehavior: Clip.antiAlias,
      child: MergeSemantics(
        child: InkWell(
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 84),
            child: Padding(
              padding: const EdgeInsetsDirectional.symmetric(
                  horizontal: 16, vertical: 14),
              child: Row(
                children: [
                  Icon(icon, size: 36, color: scheme.primary),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(title,
                            style: Theme.of(context).textTheme.titleLarge),
                        Text(subtitle,
                            style: Theme.of(context).textTheme.bodyMedium),
                      ],
                    ),
                  ),
                  Icon(Icons.chevron_right, color: scheme.outline),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Avviso: traduzione automatica non ancora rivista da un madrelingua; fa
/// fede la versione italiana. Usato in Altro e sotto il selettore di lingua.
class MachineTranslationNotice extends StatelessWidget {
  const MachineTranslationNotice({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      margin: const EdgeInsetsDirectional.only(bottom: 10),
      padding: const EdgeInsetsDirectional.all(12),
      decoration: BoxDecoration(
        color: scheme.tertiaryContainer,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(Icons.translate, color: scheme.onTertiaryContainer),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              context.l10n.commonMachineTranslationWarning,
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(color: scheme.onTertiaryContainer),
            ),
          ),
        ],
      ),
    );
  }
}
