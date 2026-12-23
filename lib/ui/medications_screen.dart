import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show DateFormat;

import '../data/care_repository.dart';
import '../data/settings_repository.dart';
import '../model/care.dart';
import '../services/reminder_service.dart';
import '../services/report_pdf.dart';
import 'dialogs.dart';
import 'l10n.dart';

/// Ripianifica i promemoria dopo ogni modifica a farmaci o impostazioni.
Future<void> _reschedule() => reminderService.reschedule(
    settingsRepository.settings, careRepository.medications);

/// **Farmaci**: terapia attuale (aggiunta, modifica, sospensione,
/// eliminazione con conferma) e storico delle assunzioni degli ultimi 14
/// giorni, dove si può anche segnare una dose non presa o presa in ritardo.
/// Un farmaco eliminato esce da terapia e promemoria, ma lo storico ne
/// conserva il nome (vedi `CareRepository.removeMedication`).
class MedicationsScreen extends StatelessWidget {
  const MedicationsScreen({super.key});

  Future<void> _edit(BuildContext context, [Medication? med]) async {
    final saved = await Navigator.of(context).push<Medication>(
      MaterialPageRoute(builder: (_) => _MedicationEditor(initial: med)),
    );
    if (saved == null) return;
    careRepository.upsertMedication(saved);
    await _reschedule();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l.medsTitle)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _edit(context),
        icon: const Icon(Icons.add),
        label: Text(l.medsAdd),
      ),
      body: SafeArea(
        child: ListenableBuilder(
          listenable: careRepository,
          builder: (context, _) {
            final meds = careRepository.medications;
            final t = Theme.of(context).textTheme;
            return ListView(
              padding: const EdgeInsetsDirectional.fromSTEB(12, 8, 12, 96),
              children: [
                Padding(
                  padding: const EdgeInsetsDirectional.all(4),
                  child: Text(
                    l.medsIntro,
                    style: t.bodyMedium,
                  ),
                ),
                const SizedBox(height: 8),
                _Header(l.medsTherapyHeader),
                if (meds.isEmpty)
                  Padding(
                    padding: const EdgeInsetsDirectional.all(16),
                    child: Text(
                      l.medsEmpty,
                      style: t.bodyLarge,
                    ),
                  )
                else
                  for (final m in meds)
                    _MedicationCard(med: m, onEdit: () => _edit(context, m)),
                const SizedBox(height: 16),
                _Header(l.medsHistoryHeader(14)),
                Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(4, 0, 4, 8),
                  child: Text(
                    l.medsHistoryIntro,
                    style: t.bodyMedium,
                  ),
                ),
                if (meds.isEmpty && careRepository.doseLogs.isEmpty)
                  Padding(
                    padding: const EdgeInsetsDirectional.all(16),
                    child: Text(l.medsNoLogs, style: t.bodyLarge),
                  )
                else
                  for (var i = 0; i < 14; i++)
                    _DayHistory(day: _daysAgo(i), isToday: i == 0),
              ],
            );
          },
        ),
      ),
    );
  }
}

DateTime _daysAgo(int n) {
  final now = DateTime.now();
  return DateTime(now.year, now.month, now.day - n);
}

class _Header extends StatelessWidget {
  const _Header(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Semantics(
        header: true,
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(4, 4, 4, 8),
          child: Text(text, style: Theme.of(context).textTheme.titleLarge),
        ),
      );
}

class _MedicationCard extends StatelessWidget {
  const _MedicationCard({required this.med, required this.onEdit});

  final Medication med;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final times = [...med.times]..sort(
        (a, b) => (a.hour * 60 + a.minute).compareTo(b.hour * 60 + b.minute));
    final locale = localeTagOf(context);
    final l = context.l10n;
    final dose = med.doseLabel.trim();
    final timesText =
        context.care.joinList(times.map((x) => formatDayTime(x, locale)));

    return Card(
      margin: const EdgeInsetsDirectional.only(bottom: 8),
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(16, 12, 8, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(med.name,
                          style: t.titleMedium?.copyWith(
                            decoration:
                                med.active ? null : TextDecoration.lineThrough,
                          )),
                      if (dose.isNotEmpty)
                        Text(l.medsDose(dose), style: t.bodyMedium),
                      Text(
                          times.isEmpty
                              ? l.medsNoTimes
                              : l.medsTimes(timesText),
                          style: t.bodyMedium),
                      Text(
                          med.active
                              ? l.medsStatusActive
                              : l.medsStatusSuspended,
                          style: t.labelLarge?.copyWith(
                              color: med.active
                                  ? scheme.primary
                                  : scheme.outline)),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: l.medsEditTooltip(med.name),
                  iconSize: 28,
                  constraints:
                      const BoxConstraints(minWidth: 48, minHeight: 48),
                  icon: const Icon(Icons.edit_outlined),
                  onPressed: onEdit,
                ),
                IconButton(
                  tooltip: l.medsDeleteTooltip(med.name),
                  iconSize: 28,
                  constraints:
                      const BoxConstraints(minWidth: 48, minHeight: 48),
                  icon: Icon(Icons.delete_outline, color: scheme.error),
                  onPressed: () async {
                    final ok = await confirmDelete(
                      context,
                      title: l.medsDeleteTitle(med.name),
                      message: l.medsDeleteMessage,
                    );
                    if (!ok) return;
                    careRepository.removeMedication(med.id);
                    await _reschedule();
                  },
                ),
              ],
            ),
            SwitchListTile(
              contentPadding: EdgeInsetsDirectional.zero,
              title:
                  Text(med.active ? l.medsSwitchActive : l.medsStatusSuspended),
              subtitle: Text(
                  med.active ? l.medsActiveSubtitle : l.medsSuspendedSubtitle),
              value: med.active,
              onChanged: (v) async {
                careRepository.upsertMedication(_copy(med)..active = v);
                await _reschedule();
              },
            ),
          ],
        ),
      ),
    );
  }
}

Medication _copy(Medication m) => Medication(
      id: m.id,
      name: m.name,
      doseLabel: m.doseLabel,
      times: [...m.times],
      active: m.active,
    );

/// Un giorno dello storico: riassunto + dettaglio espandibile delle dosi.
class _DayHistory extends StatelessWidget {
  const _DayHistory({required this.day, required this.isToday});

  final DateTime day;
  final bool isToday;

  @override
  Widget build(BuildContext context) {
    final doses = careRepository.dosesFor(day);
    if (doses.isEmpty) return const SizedBox.shrink();
    final now = DateTime.now();
    var taken = 0, late = 0, skipped = 0, open = 0;
    for (final d in doses) {
      switch (d.log?.status) {
        case DoseStatus.taken:
          taken++;
        case DoseStatus.late:
          late++;
        case DoseStatus.skipped:
          skipped++;
        case null:
          open++;
      }
    }
    // Frasi intere "etichetta: numero", senza plurali.
    final l = context.l10n;
    final summary = [
      if (taken > 0) l.medsSummaryTaken(taken),
      if (late > 0) l.medsSummaryLate(late),
      if (skipped > 0) l.medsSummarySkipped(skipped),
      if (open > 0) l.medsSummaryOpen(open),
    ].join(' ');
    final locale = localeTagOf(context);
    final texts = context.care;

    return Card(
      margin: const EdgeInsetsDirectional.only(bottom: 6),
      child: ExpansionTile(
        minTileHeight: 60,
        title: Text(isToday
            ? l.medsToday
            : DateFormat.MMMEd(intlLocale(locale)).format(day)),
        subtitle: Text(summary),
        children: [
          for (final d in doses)
            ListTile(
              minTileHeight: 56,
              title: Text(l.medsDoseLine(
                  formatTime(d.scheduledAt, locale), d.med.name)),
              subtitle: Text(d.log != null
                  ? texts.doseStatus(d.log!.status)
                  : (d.scheduledAt.isAfter(now)
                      ? l.medsDoseScheduled
                      : l.medsDoseNotIndicated)),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => _pickStatus(context, d),
            ),
        ],
      ),
    );
  }

  Future<void> _pickStatus(BuildContext context, ScheduledDose d) async {
    final status = await showModalBottomSheet<DoseStatus>(
      context: context,
      showDragHandle: true,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(16, 0, 16, 8),
              child: Text(
                ctx.l10n.medsDoseSheetTitle(
                    d.med.name, formatTime(d.scheduledAt, localeTagOf(ctx))),
                style: Theme.of(ctx).textTheme.titleMedium,
              ),
            ),
            for (final s in DoseStatus.values)
              ListTile(
                minTileHeight: 60,
                leading: Icon(switch (s) {
                  DoseStatus.taken => Icons.check_circle_outline,
                  DoseStatus.late => Icons.schedule,
                  DoseStatus.skipped => Icons.remove_circle_outline,
                }),
                title: Text(ctx.care.doseStatus(s)),
                selected: d.log?.status == s,
                onTap: () => Navigator.pop(ctx, s),
              ),
          ],
        ),
      ),
    );
    if (status != null) {
      careRepository.logDose(d.med.id, d.scheduledAt, status);
    }
  }
}

/// Aggiunta/modifica di un farmaco: nome, dose come testo libero, orari.
class _MedicationEditor extends StatefulWidget {
  const _MedicationEditor({this.initial});

  final Medication? initial;

  @override
  State<_MedicationEditor> createState() => _MedicationEditorState();
}

class _MedicationEditorState extends State<_MedicationEditor> {
  late final TextEditingController _name =
      TextEditingController(text: widget.initial?.name ?? '');
  late final TextEditingController _dose =
      TextEditingController(text: widget.initial?.doseLabel ?? '');
  late final List<DayTime> _times = [...?widget.initial?.times];
  late bool _active = widget.initial?.active ?? true;
  String? _nameError;

  @override
  void dispose() {
    _name.dispose();
    _dose.dispose();
    super.dispose();
  }

  void _sortTimes() => _times.sort(
      (a, b) => (a.hour * 60 + a.minute).compareTo(b.hour * 60 + b.minute));

  Future<void> _addTime([int? replaceAt]) async {
    final current = replaceAt == null ? null : _times[replaceAt];
    final picked = await showTimePicker(
      context: context,
      initialTime: current == null
          ? const TimeOfDay(hour: 8, minute: 0)
          : TimeOfDay(hour: current.hour, minute: current.minute),
      helpText: context.l10n.medsTimePickerHelp,
      cancelText: context.l10n.commonCancel,
      confirmText: context.l10n.commonOk,
    );
    if (picked == null) return;
    final t = DayTime(picked.hour, picked.minute);
    setState(() {
      if (replaceAt != null) _times.removeAt(replaceAt);
      if (!_times.contains(t)) _times.add(t);
      _sortTimes();
    });
  }

  void _save() {
    final name = _name.text.trim();
    if (name.isEmpty) {
      setState(() => _nameError = context.l10n.medsNameRequired);
      return;
    }
    Navigator.of(context).pop(Medication(
      id: widget.initial?.id ??
          DateTime.now().microsecondsSinceEpoch.toString(),
      name: name,
      doseLabel: _dose.text.trim(),
      times: [..._times],
      active: _active,
    ));
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final locale = localeTagOf(context);
    final l = context.l10n;
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.initial == null ? l.medsNew : l.medsEdit),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsetsDirectional.all(16),
          children: [
            TextField(
              controller: _name,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                labelText: l.medsNameLabel,
                errorText: _nameError,
                border: const OutlineInputBorder(),
              ),
              onChanged: (_) {
                if (_nameError != null) setState(() => _nameError = null);
              },
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _dose,
              decoration: InputDecoration(
                labelText: l.medsDoseLabel,
                hintText: l.medsDoseHint,
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            Semantics(
              header: true,
              child: Text(l.medsTimesHeader, style: t.titleMedium),
            ),
            const SizedBox(height: 8),
            if (_times.isEmpty) Text(l.medsNoTimesEditor, style: t.bodyMedium),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (var i = 0; i < _times.length; i++)
                  InputChip(
                    label: Text(formatDayTime(_times[i], locale),
                        style: t.titleMedium),
                    tooltip: l.medsChangeTime(formatDayTime(_times[i], locale)),
                    onPressed: () => _addTime(i),
                    deleteButtonTooltipMessage:
                        l.medsRemoveTime(formatDayTime(_times[i], locale)),
                    onDeleted: () => setState(() => _times.removeAt(i)),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: OutlinedButton.icon(
                style: OutlinedButton.styleFrom(minimumSize: const Size(0, 52)),
                onPressed: () => _addTime(),
                icon: const Icon(Icons.add_alarm),
                label: Text(l.medsAddTime),
              ),
            ),
            const SizedBox(height: 12),
            SwitchListTile(
              contentPadding: EdgeInsetsDirectional.zero,
              title: Text(l.medsActiveNow),
              subtitle: Text(l.medsActiveNowSubtitle),
              value: _active,
              onChanged: (v) => setState(() => _active = v),
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(56)),
              onPressed: _save,
              icon: const Icon(Icons.check),
              label: Text(l.commonSave),
            ),
          ],
        ),
      ),
    );
  }
}
