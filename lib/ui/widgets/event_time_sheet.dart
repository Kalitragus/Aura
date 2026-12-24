import 'package:flutter/material.dart';

import '../l10n.dart';

/// Corregge l'ora di un evento registrato in ritardo: poche scelte rapide,
/// poi calendario e orologio per un momento preciso. Null = nessuna modifica.
Future<DateTime?> showEventTimeSheet(BuildContext context, DateTime current) {
  return showModalBottomSheet<DateTime>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (_) => _EventTimeSheet(current: current),
  );
}

class _EventTimeSheet extends StatelessWidget {
  const _EventTimeSheet({required this.current});

  final DateTime current;

  Future<void> _choose(BuildContext context) async {
    final navigator = Navigator.of(context);
    final now = DateTime.now();
    final day = await showDatePicker(
      context: context,
      initialDate: current.isAfter(now) ? now : current,
      firstDate: DateTime(now.year - 5),
      lastDate: now,
    );
    if (day == null || !context.mounted) return;
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(current),
    );
    if (time == null) return;
    navigator
        .pop(DateTime(day.year, day.month, day.day, time.hour, time.minute));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    void ago(int minutes) => Navigator.pop(
        context, DateTime.now().subtract(Duration(minutes: minutes)));
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsetsDirectional.fromSTEB(20, 0, 20, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Semantics(
              header: true,
              child: Text(
                l10n.captureWhenTitle,
                style: Theme.of(context)
                    .textTheme
                    .headlineSmall
                    ?.copyWith(fontWeight: FontWeight.w700),
              ),
            ),
            const SizedBox(height: 16),
            for (final m in const [5, 15, 30]) ...[
              FilledButton.tonal(
                onPressed: () => ago(m),
                child: Text(l10n.captureMinutesAgo(m)),
              ),
              const SizedBox(height: 10),
            ],
            FilledButton.tonal(
              onPressed: () => ago(60),
              child: Text(l10n.captureHourAgo),
            ),
            const SizedBox(height: 10),
            OutlinedButton.icon(
              onPressed: () => _choose(context),
              icon: const Icon(Icons.calendar_month),
              label: Text(l10n.captureChooseDateTime),
            ),
          ],
        ),
      ),
    );
  }
}
