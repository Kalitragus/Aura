import 'package:flutter/material.dart';

import '../data/care_repository.dart';
import '../data/context_factors.dart';
import '../model/care.dart';
import 'l10n.dart';
import 'widgets/big_choice_chip.dart';
import 'widgets/reminder_switch.dart';

/// Check-in mattutino: una domanda per schermata (sonno, ore, circostanze,
/// nota), ognuna saltabile. Dato descrittivo per il medico, mai un voto.
class CheckInScreen extends StatefulWidget {
  const CheckInScreen({super.key, this.day});

  /// Giorno del check-in (default: oggi).
  final DateTime? day;

  @override
  State<CheckInScreen> createState() => _CheckInScreenState();
}

/// Qualità del sonno dal peggiore (0) al migliore (4). Usata anche dalla home.
List<String> sleepQualityLabels(AppLocalizations l) => [
      l.checkinQualityTerrible,
      l.checkinQualityPoor,
      l.checkinQualitySoSo,
      l.checkinQualityGood,
      l.checkinQualityExcellent,
    ];

const _qualityIcons = [
  Icons.sentiment_very_dissatisfied,
  Icons.sentiment_dissatisfied,
  Icons.sentiment_neutral,
  Icons.sentiment_satisfied,
  Icons.sentiment_very_satisfied,
];

/// Ore di sonno proposte: un tocco, niente tastiera. Gli estremi hanno
/// un'etichetta tradotta ("4 o meno", "10 o più").
List<(double, String)> _hourChoices(AppLocalizations l) => [
      (4, l.checkinHoursFourOrLess),
      (5, '5'),
      (6, '6'),
      (7, '7'),
      (8, '8'),
      (9, '9'),
      (10, l.checkinHoursTenOrMore),
    ];

class _CheckInScreenState extends State<CheckInScreen> {
  static const _total = 4;

  late final DateTime _day = widget.day ?? DateTime.now();
  late final DailyCheckIn? _existing = careRepository.checkInFor(_day);
  late int? _quality = _existing?.sleepQuality;
  late double? _hours = _existing?.sleepHours;
  late final Set<String> _factors = {...?_existing?.factorKeys};
  late final TextEditingController _note =
      TextEditingController(text: _existing?.note ?? '');
  int _step = 0;

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  void _next() {
    FocusScope.of(context).unfocus();
    if (_step < _total - 1) {
      setState(() => _step++);
    } else {
      _save();
    }
  }

  void _back() => setState(() => _step--);

  void _save() {
    final note = _note.text.trim();
    careRepository.saveCheckIn(DailyCheckIn(
      day: _day,
      sleepQuality: _quality,
      sleepHours: _hours,
      factorKeys: _factors,
      note: note.isEmpty ? null : note,
    ));
    final messenger = ScaffoldMessenger.maybeOf(context);
    final saved = context.l10n.checkinSaved;
    Navigator.of(context).pop();
    messenger?.showSnackBar(
      SnackBar(content: Text(saved)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = context.l10n;
    final (title, question, body) = switch (_step) {
      0 => (l10n.checkinStepSleep, l10n.checkinQuestionSleep, _quality0()),
      1 => (l10n.checkinStepHours, l10n.checkinQuestionHours, _hours1()),
      2 => (
          l10n.checkinStepCircumstances,
          l10n.checkinQuestionCircumstances,
          _factors2(),
        ),
      _ => (l10n.checkinStepNote, l10n.checkinQuestionNote, _note3()),
    };
    final isLast = _step == _total - 1;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.checkinTitle(title)),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(6),
          child: Semantics(
            label: l10n.checkinProgress(_step + 1, _total),
            child: LinearProgressIndicator(
              value: (_step + 1) / _total,
              minHeight: 6,
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsetsDirectional.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: ListView(
                  children: [
                    Semantics(
                      header: true,
                      child:
                          Text(question, style: theme.textTheme.headlineSmall),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      _step == 2
                          ? l10n.checkinCircumstancesHelper
                          : l10n.checkinSkipHelper,
                      style: theme.textTheme.bodyLarge,
                    ),
                    const SizedBox(height: 20),
                    body,
                  ],
                ),
              ),
              const SizedBox(height: 12),
              FilledButton(
                onPressed: _next,
                child: Text(isLast ? l10n.checkinSave : l10n.checkinNext),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  if (_step > 0) ...[
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: _back,
                        icon: const Icon(Icons.arrow_back),
                        label: Text(l10n.checkinBack),
                      ),
                    ),
                    const SizedBox(width: 12),
                  ],
                  Expanded(
                    child: OutlinedButton(
                      onPressed: isLast ? _save : _next,
                      child: Text(
                        isLast ? l10n.checkinSkipAndSave : l10n.checkinSkip,
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _quality0() {
    final labels = sleepQualityLabels(context.l10n);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = labels.length - 1; i >= 0; i--) ...[
          _WideChoice(
            icon: _qualityIcons[i],
            label: labels[i],
            selected: _quality == i,
            onTap: () => setState(() => _quality = _quality == i ? null : i),
          ),
          const SizedBox(height: 10),
        ],
      ],
    );
  }

  Widget _hours1() => Wrap(
        spacing: 10,
        runSpacing: 10,
        children: [
          for (final (value, label) in _hourChoices(context.l10n))
            BigChoiceChip(
              label: label,
              selected: _hours == value,
              onTap: () =>
                  setState(() => _hours = _hours == value ? null : value),
            ),
        ],
      );

  Widget _factors2() => Wrap(
        spacing: 10,
        runSpacing: 10,
        children: [
          for (final f in contextFactorCatalog)
            BigChoiceChip(
              label: context.domain.contextLabel(f.key),
              selected: _factors.contains(f.key),
              onTap: () => setState(() {
                if (!_factors.remove(f.key)) _factors.add(f.key);
              }),
            ),
        ],
      );

  Widget _note3() => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _noteField(),
          const SizedBox(height: 16),
          const CheckInReminderSwitch(contentPadding: EdgeInsets.zero),
        ],
      );

  Widget _noteField() => TextField(
        controller: _note,
        minLines: 3,
        maxLines: 8,
        keyboardType: TextInputType.multiline,
        textCapitalization: TextCapitalization.sentences,
        style: Theme.of(context).textTheme.bodyLarge,
        decoration: InputDecoration(
          labelText: context.l10n.checkinNoteLabel,
          helperText: context.l10n.checkinDictateHelper,
          alignLabelWithHint: true,
        ),
      );
}

/// Riga a tutta larghezza per scelte ordinate (qualità del sonno): icona +
/// testo + spunta, mai il solo colore.
class _WideChoice extends StatelessWidget {
  const _WideChoice({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      button: true,
      toggled: selected,
      label: label,
      excludeSemantics: true,
      child: Material(
        color:
            selected ? scheme.primaryContainer : scheme.surfaceContainerHighest,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(
            color: selected ? scheme.primary : scheme.outlineVariant,
            width: selected ? 2 : 1,
          ),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 64),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Icon(icon, size: 30),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Text(
                      label,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight:
                            selected ? FontWeight.w700 : FontWeight.w400,
                      ),
                    ),
                  ),
                  if (selected) Icon(Icons.check_circle, color: scheme.primary),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
