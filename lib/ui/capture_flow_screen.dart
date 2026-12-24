import 'dart:async';

import 'package:flutter/material.dart';

import '../data/context_factors.dart';
import '../data/descriptor_catalog.dart';
import '../data/event_repository.dart';
import '../engine/event_narrator.dart';
import '../engine/seizure_classifier.dart';
import '../engine/text_matcher.dart';
import '../i18n/intl_format.dart';
import '../model/descriptor.dart';
import '../model/seizure_event.dart';
import 'dialogs.dart';
import 'l10n.dart';
import 'widgets/big_choice_chip.dart';
import 'widgets/event_time_sheet.dart';
import 'widgets/info_banner.dart';
import 'widgets/pictogram.dart';
import 'widgets/sos_button.dart';

/// Tipo di passo del flusso guidato.
enum _StepKind {
  /// Testo libero ("Descrivi a parole tue") → chip suggeriti dal matcher.
  freeText,

  /// Scelta fra i descrittori di una famiglia del catalogo.
  descriptors,

  /// Fattori di contesto ("Cosa c'era prima?").
  context,

  /// Durata della crisi, a fasce ([SeizureDuration]).
  duration,
}

/// Identifica un passo del flusso: titolo e domande vengono dall'ARB.
enum _StepId {
  freeText,
  mood,
  meds,
  missedDoses,
  context,
  senses,
  auraType,
  body,
  awareness,
  after,
  auraDuration,
  seizureDuration,
  confusion,
}

/// Un passo = una domanda per schermata. Ogni passo ha la domanda per chi ha
/// avuto l'evento e quella riformulata per il testimone (terza persona).
/// [family] è la chiave italiana stabile della famiglia nel catalogo, non un
/// testo mostrato.
class _Step {
  const _Step(this.id, this.kind, {this.family = ''});

  final _StepId id;
  final _StepKind kind;
  final String family;

  String title(AppLocalizations l) => switch (id) {
        _StepId.freeText => l.captureStepFreeTextTitle,
        _StepId.mood => l.captureStepMoodTitle,
        _StepId.meds => l.captureStepMedsTitle,
        _StepId.missedDoses => l.captureStepMissedDosesTitle,
        _StepId.context => l.captureStepContextTitle,
        _StepId.senses => l.captureStepSensesTitle,
        _StepId.auraType => l.captureStepAuraTypeTitle,
        _StepId.body => l.captureStepBodyTitle,
        _StepId.awareness => l.captureStepAwarenessTitle,
        _StepId.after => l.captureStepAfterTitle,
        _StepId.auraDuration ||
        _StepId.seizureDuration =>
          l.captureStepAuraDurationTitle,
        _StepId.confusion => l.captureStepConfusionTitle,
      };

  String question(AppLocalizations l, {required bool witness}) => switch (id) {
        _StepId.freeText => witness
            ? l.captureStepFreeTextWitnessQuestion
            : l.captureStepFreeTextQuestion,
        _StepId.mood => witness
            ? l.captureStepMoodWitnessQuestion
            : l.captureStepMoodQuestion,
        _StepId.meds => witness
            ? l.captureStepMedsWitnessQuestion
            : l.captureStepMedsQuestion,
        _StepId.missedDoses => witness
            ? l.captureStepMissedDosesWitnessQuestion
            : l.captureStepMissedDosesQuestion,
        _StepId.context => witness
            ? l.captureStepContextWitnessQuestion
            : l.captureStepContextQuestion,
        _StepId.senses => witness
            ? l.captureStepSensesWitnessQuestion
            : l.captureStepSensesQuestion,
        _StepId.auraType => witness
            ? l.captureStepAuraTypeWitnessQuestion
            : l.captureStepAuraTypeQuestion,
        // Stessa domanda per chi ha avuto l'evento e per il testimone.
        _StepId.body => l.captureStepBodyQuestion,
        _StepId.awareness => witness
            ? l.captureStepAwarenessWitnessQuestion
            : l.captureStepAwarenessQuestion,
        _StepId.after => l.captureStepAfterQuestion,
        _StepId.auraDuration ||
        _StepId.seizureDuration =>
          l.captureStepAuraDurationQuestion,
        _StepId.confusion => witness
            ? l.captureStepConfusionWitnessQuestion
            : l.captureStepConfusionQuestion,
      };
}

const _freeText = _Step(_StepId.freeText, _StepKind.freeText);
const _mood =
    _Step(_StepId.mood, _StepKind.descriptors, family: "Stato d'animo");
const _meds = _Step(_StepId.meds, _StepKind.descriptors, family: 'Farmaci');
const _missedDoses =
    _Step(_StepId.missedDoses, _StepKind.descriptors, family: 'Dosi saltate');
const _context = _Step(_StepId.context, _StepKind.context);
const _senses =
    _Step(_StepId.senses, _StepKind.descriptors, family: 'Sensi / preavviso');
const _auraType =
    _Step(_StepId.auraType, _StepKind.descriptors, family: 'Sensi / preavviso');
const _body = _Step(_StepId.body, _StepKind.descriptors, family: 'Corpo');
const _awareness =
    _Step(_StepId.awareness, _StepKind.descriptors, family: 'Coscienza');
const _after = _Step(_StepId.after, _StepKind.descriptors, family: 'Dopo');
const _auraDuration =
    _Step(_StepId.auraDuration, _StepKind.descriptors, family: 'Durata aura');
const _confusion =
    _Step(_StepId.confusion, _StepKind.descriptors, family: 'Confusione');

const _seizureDuration = _Step(_StepId.seizureDuration, _StepKind.duration);

/// Domande essenziali: ciò che rischia di svanire dalla memoria. Dopo queste
/// c'è la pausa ("Per ora basta così") e tutto il resto è facoltativo.
/// Il testimone parte da ciò che ha visto.
const _seizureSelfCore = [_senses, _body, _awareness, _seizureDuration];
const _seizureWitnessCore = [_body, _awareness, _seizureDuration, _after];
const _auraCore = [_auraType, _auraDuration, _confusion];

/// Domande di dopo, anche ore più tardi: scrivere viene per ultimo.
const _seizureSelfLater = [_after, _mood, _meds, _context, _freeText];
const _seizureWitnessLater = [_senses, _mood, _meds, _context, _freeText];
const _auraLater = [_mood, _meds, _context, _freeText];

/// Una pagina del flusso.
enum _PageKind { recorded, question, pause, review }

class _Page {
  const _Page(this.kind, {this.step, this.number = 0, this.total = 0});

  final _PageKind kind;
  final _Step? step;

  /// "Domanda [number] di [total]", contate dentro il proprio gruppo.
  final int number;
  final int total;
}

const _singleChoiceFamilies = {
  'Farmaci',
  'Dosi saltate',
  'Durata aura',
  'Confusione',
};

class CaptureFlowScreen extends StatefulWidget {
  const CaptureFlowScreen({
    super.key,
    required this.event,
    this.startAtReview = false,
    this.justCaptured = false,
  });

  final SeizureEvent event;

  /// Se true si apre direttamente sulla pagina finale (proposta), saltando le
  /// domande. Usato per riaprire un evento già completato.
  final bool startAtReview;

  /// Se true la prima pagina conferma l'orario appena registrato. Una bozza
  /// riaperta parte invece dalla prima domanda senza risposta.
  final bool justCaptured;

  @override
  State<CaptureFlowScreen> createState() => _CaptureFlowScreenState();
}

class _CaptureFlowScreenState extends State<CaptureFlowScreen> {
  /// Matcher nella lingua dell'app: sinonimi e normalizzazione per lingua.
  DescriptorMatcher get _matcher =>
      DescriptorMatcher(languageCode: context.languageCode);

  late final TextEditingController _noteController =
      TextEditingController(text: widget.event.note ?? '');

  SeizureEvent get _event => widget.event;
  bool get _witness => _event.reporter == Reporter.witness;
  bool get _isAura => _event.kind == EventKind.aura;

  /// Le domande essenziali. La durata non si chiede se è già cronometrata.
  List<_Step> get _core => [
        for (final step in switch ((_isAura, _witness)) {
          (true, _) => _auraCore,
          (false, false) => _seizureSelfCore,
          (false, true) => _seizureWitnessCore,
        })
          if (step.kind != _StepKind.duration || _event.duration == null) step,
      ];

  List<_Step> get _later => [
        for (final step in switch ((_isAura, _witness)) {
          (true, _) => _auraLater,
          (false, false) => _seizureSelfLater,
          (false, true) => _seizureWitnessLater,
        }) ...[
          step,
          if (step.family == 'Farmaci' && _hasMissedMedication) _missedDoses,
        ],
      ];

  List<_Page> get _pages {
    Iterable<_Page> questions(List<_Step> steps) => [
          for (final (i, step) in steps.indexed)
            _Page(_PageKind.question,
                step: step, number: i + 1, total: steps.length),
        ];
    return [
      if (widget.justCaptured) const _Page(_PageKind.recorded),
      ...questions(_core),
      const _Page(_PageKind.pause),
      ...questions(_later),
      const _Page(_PageKind.review),
    ];
  }

  late int _index = _initialIndex();

  int _initialIndex() {
    final pages = _pages;
    if (widget.startAtReview) return pages.length - 1;
    if (widget.justCaptured) return 0;
    final open = pages.indexWhere(
        (p) => p.kind == _PageKind.question && !_isAnswered(p.step!));
    return open == -1 ? pages.length - 1 : open;
  }

  bool _isAnswered(_Step step) => switch (step.kind) {
        _StepKind.freeText => (_event.note ?? '').trim().isNotEmpty,
        _StepKind.context => _event.contextKeys.isNotEmpty,
        _StepKind.duration => _event.durationBand != null,
        _StepKind.descriptors => _event.descriptorKeys
            .any((k) => descriptorByKey[k]?.family == step.family),
      };

  /// Domande in cui la persona ha chiesto di vedere tutte le risposte.
  final Set<_StepId> _expanded = {};

  bool get _hasMissedMedication =>
      _event.descriptorKeys.any(_isMissedMedicationKey);

  /// Salvataggio ritardato del testo libero (mentre si scrive o si detta).
  Timer? _noteSave;
  static const _noteSaveDelay = Duration(milliseconds: 800);

  /// Nella pausa la persona ha scelto di scrivere subito due parole.
  bool _writingNow = false;

  /// L'evento è stato eliminato: non va più salvato.
  bool _deleted = false;

  @override
  void dispose() {
    _noteSave?.cancel();
    // Qualunque uscita (indietro di sistema, chiusura, cambio di pagina)
    // salva quello che c'è, testo libero compreso. Dopo il frame corrente:
    // durante lo smontaggio dell'albero non si possono notificare widget.
    if (!_deleted) {
      final event = _event;
      scheduleMicrotask(() => eventRepository.update(event));
    }
    _noteController.dispose();
    super.dispose();
  }

  List<Descriptor> _descriptorsFor(String family) =>
      descriptorCatalog.where((d) => d.family == family).toList();

  String _label(String key) =>
      context.domain.descriptorLabel(key, witness: _witness);

  void _toggle(String key) {
    setState(() {
      if (!_event.descriptorKeys.remove(key)) _event.descriptorKeys.add(key);
    });
  }

  void _toggleContext(String key) {
    setState(() {
      if (!_event.contextKeys.remove(key)) _event.contextKeys.add(key);
    });
  }

  /// Aggiunge il racconto composto dalle scelte al testo libero, dove la
  /// persona può correggerlo a mano.
  void _copyNarrativeToNote(String narrative) {
    final current = _noteController.text.trim();
    final text = current.isEmpty ? narrative : '$current\n\n$narrative';
    _noteController.text = text;
    _noteSave?.cancel();
    setState(() => _event.note = text);
    eventRepository.update(_event);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(context.l10n.captureNarrativeCopied)),
    );
  }

  void _onNoteChanged(String text) {
    setState(() {
      _event.note = text.trim().isEmpty ? null : text;
    });
    _noteSave?.cancel();
    _noteSave = Timer(_noteSaveDelay, () {
      if (!_deleted) eventRepository.update(_event);
    });
  }

  // Ogni passo salva la bozza: se la persona chiude l'app a metà, quello
  // che ha già indicato resta (cifrato) nel diario.
  void _next() => _goTo(_index + 1);

  void _back() => _goTo(_index - 1);

  void _goTo(int index) {
    FocusScope.of(context).unfocus();
    setState(() {
      _index = index;
      _writingNow = false;
    });
    eventRepository.update(_event);
  }

  /// "Basta così": tutto resta salvato fra le registrazioni da completare.
  void _enough() => _close();

  void _save() {
    _event.status = EventStatus.completed;
    _close();
  }

  void _close() {
    _noteSave?.cancel();
    eventRepository.update(_event);
    ScaffoldMessenger.maybeOf(context)?.showSnackBar(
      SnackBar(content: Text(context.l10n.captureSavedMessage)),
    );
    Navigator.of(context).popUntil((r) => r.isFirst);
  }

  Future<void> _changeTime() async {
    final picked = await showEventTimeSheet(context, _event.startedAt);
    if (picked == null || !mounted) return;
    setState(() => eventRepository.moveStart(_event, picked));
  }

  Future<void> _delete() async {
    final navigator = Navigator.of(context);
    if (await confirmDeleteEvent(context)) {
      _deleted = true;
      _noteSave?.cancel();
      eventRepository.remove(_event);
      navigator.popUntil((r) => r.isFirst);
    }
  }

  @override
  Widget build(BuildContext context) {
    final pages = _pages;
    final page = pages[_index];
    // Il tasto indietro di sistema torna alla domanda precedente invece di
    // chiudere tutto il flusso. Un evento riaperto sul riepilogo si chiude.
    final canPop =
        _index == 0 || (widget.startAtReview && page.kind == _PageKind.review);
    return PopScope(
      canPop: canPop,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop || _index == 0) return;
        // Da "due parole" si torna alla pausa, non all'ultima domanda.
        _writingNow ? _goTo(_index) : _back();
      },
      child: Scaffold(
        appBar: AppBar(
          // Con il testo molto grande si stringe invece di essere tagliato.
          title: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(_titleOf(page)),
          ),
          actions: const [SosButton()],
          bottom: page.kind != _PageKind.question
              ? null
              : PreferredSize(
                  preferredSize: const Size.fromHeight(6),
                  // Il numero della domanda è già scritto nel titolo.
                  child: ExcludeSemantics(
                    child: LinearProgressIndicator(
                      value: page.number / page.total,
                      minHeight: 6,
                    ),
                  ),
                ),
        ),
        body: SafeArea(
          child: switch (page.kind) {
            _PageKind.recorded => _buildRecorded(context),
            _PageKind.question =>
              _buildStep(context, page, isLast: _index == pages.length - 2),
            _PageKind.pause =>
              _writingNow ? _buildWriteNow(context) : _buildPause(context),
            _PageKind.review =>
              _isAura ? _buildAuraReview(context) : _buildReview(context),
          },
        ),
      ),
    );
  }

  String _titleOf(_Page page) {
    final l10n = context.l10n;
    return switch (page.kind) {
      _PageKind.question => l10n.captureProgress(page.number, page.total),
      _PageKind.review =>
        _isAura ? l10n.captureAuraReviewTitle : l10n.captureReviewTitle,
      // Queste due pagine hanno già il loro titolo grande.
      _PageKind.recorded || _PageKind.pause => '',
    };
  }

  // ------------------------------------------------------- conferma e pausa

  Widget _buildRecorded(BuildContext context) {
    final l10n = context.l10n;
    final locale = localeTagOf(context);
    final start = _event.startedAt;
    final now = DateTime.now();
    final today = DateUtils.isSameDay(start, now);
    return _MessagePage(
      figure: Icon(
        Icons.check_circle,
        size: 96,
        color: Theme.of(context).colorScheme.primary,
      ),
      title: l10n.captureRegisteredAt(formatTime(start, locale)),
      body: today
          ? l10n.captureAlreadySaved
          : '${formatDate(start, locale)}\n${l10n.captureAlreadySaved}',
      extra: TextButton.icon(
        onPressed: _changeTime,
        icon: const Icon(Icons.history),
        label: Text(l10n.captureChangeTime, textAlign: TextAlign.center),
      ),
      actions: [
        FilledButton(
          onPressed: _next,
          child: Text(l10n.captureAnswerQuestions(_core.length),
              textAlign: TextAlign.center),
        ),
        OutlinedButton(
          onPressed: _enough,
          child: Text(l10n.captureEnoughNow),
        ),
      ],
    );
  }

  Widget _buildPause(BuildContext context) {
    final l10n = context.l10n;
    return _MessagePage(
      // Con il testo molto grande lo spazio serve alle parole.
      figure: MediaQuery.textScalerOf(context).scale(1) >= 1.4
          ? null
          : const PictogramView(Pictogram.rest, size: 136),
      title: l10n.capturePauseTitle,
      body: l10n.capturePauseBody,
      actions: [
        FilledButton(
          onPressed: _enough,
          child: Text(l10n.captureEnoughNow),
        ),
        OutlinedButton(
          onPressed: () => setState(() => _writingNow = true),
          child: Text(l10n.captureWriteNow, textAlign: TextAlign.center),
        ),
        TextButton(
          onPressed: _next,
          child: Text(l10n.captureMoreQuestions, textAlign: TextAlign.center),
        ),
      ],
    );
  }

  /// Solo il campo di testo, senza suggerimenti: fissa un ricordo che potrebbe
  /// svanire. È la stessa nota dell'ultima domanda, dove si può completare.
  Widget _buildWriteNow(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsetsDirectional.fromSTEB(20, 20, 20, 16),
            children: [
              Semantics(
                header: true,
                child: Text(
                  _freeText.question(l10n, witness: _witness),
                  style: Theme.of(context)
                      .textTheme
                      .headlineSmall
                      ?.copyWith(fontWeight: FontWeight.w700),
                ),
              ),
              const SizedBox(height: 16),
              _buildNoteField(context, autofocus: true),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(20, 8, 20, 16),
          child: FilledButton(
            onPressed: _enough,
            child: Text(l10n.captureEnoughNow),
          ),
        ),
      ],
    );
  }

  // ------------------------------------------------------------------ passi

  Widget _buildStep(BuildContext context, _Page page, {required bool isLast}) {
    final theme = Theme.of(context);
    final l10n = context.l10n;
    final step = page.step!;
    final content = switch (step.kind) {
      _StepKind.freeText => _buildFreeText(context),
      _StepKind.descriptors => step.family == 'Corpo'
          ? _buildBodyChoices(step)
          : _buildDescriptorChoices(step),
      _StepKind.context => _buildContextChoices(),
      _StepKind.duration => _buildDurationChoices(),
    };
    // Con il testo molto grande lo spazio serve alle risposte.
    final largeText = MediaQuery.textScalerOf(context).scale(1) >= 1.4;
    final figure = largeText ? null : _pictogramFor(step);
    final question = Semantics(
      header: true,
      child: Text(
        step.question(l10n, witness: _witness),
        style: theme.textTheme.headlineSmall
            ?.copyWith(fontWeight: FontWeight.w700),
      ),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: ListView(
            // Ogni domanda riparte dall'alto.
            key: ValueKey(step.id),
            padding: const EdgeInsetsDirectional.fromSTEB(20, 20, 20, 16),
            children: [
              if (figure == null)
                question
              else
                Row(
                  children: [
                    Expanded(child: question),
                    const SizedBox(width: 12),
                    PictogramView(figure, size: 72),
                  ],
                ),
              const SizedBox(height: 8),
              if (_helperTextFor(step) case final helper when helper.isNotEmpty)
                Text(helper, style: theme.textTheme.bodyLarge),
              const SizedBox(height: 16),
              content,
            ],
          ),
        ),
        _StepButtons(
          enoughLabel: l10n.captureEnoughNow,
          // Un solo pulsante per proseguire: senza risposta dice già
          // "Non ricordo / salta", così non c'è da scegliere quale toccare.
          nextLabel: isLast
              ? (_isAura ? l10n.captureSeeSummary : l10n.captureSeeProposal)
              : _isAnswered(step)
                  ? l10n.captureNext
                  : l10n.captureSkip,
          onEnough: _enough,
          onNext: _next,
        ),
      ],
    );
  }

  Widget _buildDurationChoices() => _ChoiceColumn(
        children: [
          for (final d in SeizureDuration.values)
            BigChoiceChip(
              label: context.domain.seizureDurationLabel(d),
              selected: _event.durationBand == d,
              onTap: () => setState(() =>
                  _event.durationBand = _event.durationBand == d ? null : d),
            ),
        ],
      );

  /// Le risposte sul corpo si riconoscono dalla figura; il testo resta sempre.
  Widget _buildBodyChoices(_Step step) {
    final tiles = [
      for (final d in _descriptorsFor(step.family))
        PictogramChoice(
          pictogram: Pictogram.forBodyAnswer(d.key) ?? Pictogram.body,
          label: _label(d.key),
          selected: _event.descriptorKeys.contains(d.key),
          onTap: () => _toggle(d.key),
        ),
    ];
    // Due colonne quando le parole ci stanno, altrimenti una.
    return LayoutBuilder(builder: (context, constraints) {
      final wide =
          constraints.maxWidth / MediaQuery.textScalerOf(context).scale(1);
      if (wide < 250) return _ChoiceColumn(children: tiles);
      return Column(
        children: [
          for (var i = 0; i < tiles.length; i += 2)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(child: tiles[i]),
                    const SizedBox(width: 10),
                    Expanded(
                      child: i + 1 < tiles.length
                          ? tiles[i + 1]
                          : const SizedBox.shrink(),
                    ),
                  ],
                ),
              ),
            ),
        ],
      );
    });
  }

  Widget _buildDescriptorChoices(_Step step) {
    final all = _descriptorsFor(step.family);
    // Fino a sei risposte si vedono tutte; di più, quattro alla volta. Quelle
    // già scelte non si nascondono mai.
    final collapsed = all.length > 6 && !_expanded.contains(step.id);
    return _ChoiceColumn(
      children: [
        for (final (i, d) in all.indexed)
          if (!collapsed || i < 4 || _event.descriptorKeys.contains(d.key))
            BigChoiceChip(
              label: _label(d.key),
              selected: _event.descriptorKeys.contains(d.key),
              onTap: () => _singleChoiceFamilies.contains(step.family)
                  ? _selectOnlyInFamily(d)
                  : _toggle(d.key),
            ),
        if (collapsed)
          OutlinedButton.icon(
            onPressed: () => setState(() => _expanded.add(step.id)),
            icon: const Icon(Icons.expand_more),
            label: Text(context.l10n.captureMoreAnswers),
          ),
      ],
    );
  }

  Widget _buildContextChoices() {
    final families = <String>[];
    for (final f in contextFactorCatalog) {
      if (!families.contains(f.family)) families.add(f.family);
    }
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final family in families) ...[
          Semantics(
            header: true,
            child: Text(context.domain.familyLabel(family),
                style: theme.textTheme.titleMedium),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              for (final f
                  in contextFactorCatalog.where((f) => f.family == family))
                BigChoiceChip(
                  label: context.domain.contextLabel(f.key, witness: _witness),
                  selected: _event.contextKeys.contains(f.key),
                  onTap: () => _toggleContext(f.key),
                ),
            ],
          ),
          const SizedBox(height: 16),
        ],
      ],
    );
  }

  Widget _buildNoteField(BuildContext context, {bool autofocus = false}) {
    final l10n = context.l10n;
    return TextField(
      controller: _noteController,
      autofocus: autofocus,
      onChanged: _onNoteChanged,
      minLines: 4,
      maxLines: 10,
      keyboardType: TextInputType.multiline,
      textCapitalization: TextCapitalization.sentences,
      style: Theme.of(context).textTheme.bodyLarge,
      decoration: InputDecoration(
        labelText:
            _witness ? l10n.captureWitnessNoteLabel : l10n.captureNoteLabel,
        hintText: _witness ? l10n.captureWitnessNoteHint : l10n.captureNoteHint,
        helperText: l10n.captureDictateHelper,
        helperMaxLines: 2,
        alignLabelWithHint: true,
        prefixIcon: const Padding(
          padding: EdgeInsetsDirectional.only(bottom: 60),
          child: Icon(Icons.keyboard_voice_outlined),
        ),
      ),
    );
  }

  Widget _buildFreeText(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = context.l10n;
    final text = _noteController.text;
    // Le famiglie che il flusso di questo evento non chiede (es. "Corpo" per
    // un'aura) non vengono suggerite: finirebbero in dati non mostrati. Il
    // filtro va al matcher, così il limite di risultati vale dopo il filtro.
    final allowedFamilies = {
      for (final s in [..._core, ..._later]) s.family,
    };
    final suggestions = text.trim().isEmpty
        ? const <MatchSuggestion>[]
        : _matcher.match(text, families: allowedFamilies);
    final contextHits = text.trim().isEmpty
        ? const <ContextSuggestion>[]
        : _matcher.matchContextFactors(text);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildNoteField(context),
        if (suggestions.isNotEmpty || contextHits.isNotEmpty) ...[
          const SizedBox(height: 20),
          Semantics(
            header: true,
            child: Text(l10n.captureSuggestionsTitle,
                style: theme.textTheme.titleMedium),
          ),
          const SizedBox(height: 4),
          Text(
            l10n.captureSuggestionsBody,
            style: theme.textTheme.bodyMedium,
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              for (final s in suggestions)
                BigChoiceChip(
                  label: _label(s.descriptorKey),
                  leading: Icons.add_circle_outline,
                  semanticHint: l10n.captureSuggestedBy(s.matchedTerm),
                  selected: _event.descriptorKeys.contains(s.descriptorKey),
                  onTap: () {
                    final d = descriptorByKey[s.descriptorKey];
                    if (d != null && _singleChoiceFamilies.contains(d.family)) {
                      _selectOnlyInFamily(d);
                    } else {
                      _toggle(s.descriptorKey);
                    }
                  },
                ),
              for (final c in contextHits)
                BigChoiceChip(
                  label: context.domain
                      .contextLabel(c.factorKey, witness: _witness),
                  leading: Icons.add_circle_outline,
                  semanticHint: l10n.captureContextSuggestedBy(c.matchedTerm),
                  selected: _event.contextKeys.contains(c.factorKey),
                  onTap: () => _toggleContext(c.factorKey),
                ),
            ],
          ),
        ],
      ],
    );
  }

  // --------------------------------------------------------------- riepiloghi

  Widget _buildReview(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = context.l10n;
    final domain = context.domain;
    final result = const SeizureClassifier().classify(_event.descriptorKeys);
    // La presenza di una proposta si decide sull'etichetta italiana (chiave
    // stabile); quella mostrata segue la lingua.
    final hasProposal =
        result.confidence > 0 && result.primary.clinicalLabel.isNotEmpty;
    final confidence = l10n.captureConfidence(
      domain.confidenceLabel(result.level),
    );

    return ListView(
      padding: const EdgeInsetsDirectional.all(20),
      children: [
        // Disclaimer non violabile: stesso testo del report PDF.
        InfoBanner(text: context.care.shortDisclaimer),
        const SizedBox(height: 20),
        if (!hasProposal)
          Text(
            l10n.captureNotEnoughDetails,
            style: theme.textTheme.bodyLarge,
          )
        else ...[
          Text(l10n.captureProposedCategory, style: theme.textTheme.labelLarge),
          const SizedBox(height: 4),
          Text(domain.clinicalLabel(result.primary),
              style: theme.textTheme.headlineSmall),
          const SizedBox(height: 16),
          Text(confidence, style: theme.textTheme.bodyLarge),
          const SizedBox(height: 6),
          Semantics(
            label: confidence,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: result.confidence,
                minHeight: 10,
              ),
            ),
          ),
          if (result.conflictCodes.isNotEmpty) ...[
            const SizedBox(height: 24),
            _SectionTitle(l10n.captureToClarify),
            // I conflitti arrivano dal motore, per ora solo in italiano.
            for (final c in result.conflictCodes) _Bullet(domain.conflict(c)),
          ],
          if (result.alternatives.isNotEmpty) ...[
            const SizedBox(height: 24),
            _SectionTitle(l10n.captureAlternatives),
            for (final alt in result.alternatives)
              _Bullet(domain.clinicalLabel(alt)),
          ],
        ],
        ..._commonReviewDetails(context),
        const SizedBox(height: 28),
        ..._reviewActions(
          saveLabel: l10n.captureSaveEvent,
          deleteLabel: l10n.captureDeleteSeizure,
        ),
      ],
    );
  }

  Widget _buildAuraReview(BuildContext context) {
    final l10n = context.l10n;
    return ListView(
      padding: const EdgeInsetsDirectional.all(20),
      children: [
        InfoBanner(
          icon: Icons.auto_awesome,
          tone: InfoTone.calm,
          text: l10n.captureAuraBanner,
        ),
        const SizedBox(height: 20),
        Semantics(
          header: true,
          child: Text(l10n.captureAuraSummaryTitle,
              style: Theme.of(context).textTheme.headlineSmall),
        ),
        const SizedBox(height: 14),
        _reviewLine(
            context, l10n.captureAuraMood, _labelsForFamily("Stato d'animo")),
        _reviewLine(context, l10n.captureAuraMeds, _labelsForFamily('Farmaci')),
        _reviewLine(context, l10n.captureAuraMissedDoses,
            _labelsForFamily('Dosi saltate')),
        _reviewLine(context, l10n.captureAuraType,
            _labelsForFamily('Sensi / preavviso')),
        _reviewLine(
            context, l10n.captureAuraDuration, _labelsForFamily('Durata aura')),
        _reviewLine(
            context, l10n.captureAuraConfusion, _labelsForFamily('Confusione')),
        if (_event.descriptorKeys.isEmpty) ...[
          const SizedBox(height: 12),
          Text(l10n.captureAuraNoDetails),
        ],
        ..._commonReviewDetails(context, showDescriptors: false),
        const SizedBox(height: 28),
        ..._reviewActions(
          saveLabel: l10n.captureSaveAura,
          deleteLabel: l10n.captureDeleteAura,
        ),
      ],
    );
  }

  /// Dettagli condivisi: chi ha registrato, durata cronometrata, descrittori,
  /// parole libere e circostanze.
  List<Widget> _commonReviewDetails(
    BuildContext context, {
    bool showDescriptors = true,
  }) {
    final duration = _event.duration;
    final l10n = context.l10n;
    final narrative = EventNarrator(context.narrative).narrate(_event).text;
    final alreadyInNote = (_event.note ?? '').contains(narrative);
    return [
      const SizedBox(height: 24),
      _SectionTitle(l10n.captureNarrativeTitle),
      Text(
        l10n.captureNarrativeBody,
        style: Theme.of(context).textTheme.bodyMedium,
      ),
      const SizedBox(height: 8),
      Card(
        child: Padding(
          padding: const EdgeInsetsDirectional.all(16),
          child: SelectableText(
            narrative,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
        ),
      ),
      Align(
        alignment: AlignmentDirectional.centerStart,
        child: TextButton.icon(
          onPressed:
              alreadyInNote ? null : () => _copyNarrativeToNote(narrative),
          icon: const Icon(Icons.edit_note),
          label: Text(alreadyInNote
              ? l10n.captureNarrativeAlreadyCopied
              : l10n.captureNarrativeCopy),
        ),
      ),
      if (_event.durationBand case final band? when duration == null) ...[
        const SizedBox(height: 24),
        _reviewLine(context, l10n.reportFieldDuration,
            context.domain.seizureDurationLabel(band)),
      ],
      if (_witness || duration != null) ...[
        const SizedBox(height: 24),
        if (_witness)
          _Bullet(l10n.captureRecordedByWitness, icon: Icons.visibility),
        if (duration != null)
          _Bullet(l10n.captureTimedDuration(formatDuration(l10n, duration)),
              icon: Icons.timer_outlined),
      ],
      if (showDescriptors) ...[
        const SizedBox(height: 24),
        _SectionTitle(
            _witness ? l10n.captureSeenTitle : l10n.captureDescribedTitle),
        if (_event.descriptorKeys.isEmpty)
          Text(l10n.captureNothingSelected)
        else
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final key in _event.descriptorKeys)
                Chip(label: Text(_label(key))),
            ],
          ),
      ],
      if ((_event.note ?? '').trim().isNotEmpty) ...[
        const SizedBox(height: 24),
        _SectionTitle(
            _witness ? l10n.captureWitnessWords : l10n.captureYourWords),
        Text(_event.note!.trim(), style: Theme.of(context).textTheme.bodyLarge),
      ],
      if (_event.contextKeys.isNotEmpty) ...[
        const SizedBox(height: 24),
        _SectionTitle(l10n.captureContextTitle),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final key in _event.contextKeys)
              Chip(
                  label: Text(
                      context.domain.contextLabel(key, witness: _witness))),
          ],
        ),
      ],
    ];
  }

  List<Widget> _reviewActions({
    required String saveLabel,
    required String deleteLabel,
  }) {
    final error = Theme.of(context).colorScheme.error;
    return [
      OutlinedButton.icon(
        // Dalla prima domanda: da lì si rivedono tutte.
        onPressed: () =>
            _goTo(_pages.indexWhere((p) => p.kind == _PageKind.question)),
        icon: const Icon(Icons.edit),
        label: Text(context.l10n.captureBackToEdit),
      ),
      const SizedBox(height: 12),
      OutlinedButton.icon(
        onPressed: _changeTime,
        icon: const Icon(Icons.history),
        label:
            Text(context.l10n.captureChangeTime, textAlign: TextAlign.center),
      ),
      const SizedBox(height: 12),
      FilledButton.icon(
        onPressed: _save,
        icon: const Icon(Icons.save),
        label: Text(saveLabel),
      ),
      const SizedBox(height: 12),
      TextButton.icon(
        onPressed: _delete,
        icon: Icon(Icons.delete_outline, color: error),
        label: Text(deleteLabel, style: TextStyle(color: error)),
      ),
    ];
  }

  Widget _reviewLine(BuildContext context, String label, String? value) {
    if (value == null) return const SizedBox.shrink();
    // Etichetta e valore su due righe: nessuna concatenazione di frammenti.
    final style = Theme.of(context).textTheme.bodyLarge;
    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: style?.copyWith(fontWeight: FontWeight.w700)),
          Text(value, style: style),
        ],
      ),
    );
  }

  /// Etichette scelte nella famiglia, unite col separatore della lingua;
  /// null se non c'è nulla (la riga non si mostra).
  String? _labelsForFamily(String family) {
    final labels = [
      for (final k in _event.descriptorKeys)
        if (descriptorByKey[k]?.family == family) _label(k),
    ];
    return labels.isEmpty ? null : context.care.joinList(labels);
  }

  void _selectOnlyInFamily(Descriptor descriptor) {
    final keysInFamily = descriptorCatalog
        .where((d) => d.family == descriptor.family)
        .map((d) => d.key)
        .toSet();
    final missedDoseKeys = descriptorCatalog
        .where((d) => d.family == 'Dosi saltate')
        .map((d) => d.key)
        .toSet();
    setState(() {
      if (_event.descriptorKeys.contains(descriptor.key)) {
        _event.descriptorKeys.remove(descriptor.key);
      } else {
        _event.descriptorKeys.removeAll(keysInFamily);
        _event.descriptorKeys.add(descriptor.key);
      }
      // Nessuna risposta "non presa / in ritardo" rimasta (cambiata o
      // deselezionata): via anche il numero di dosi, che non avrebbe più
      // una domanda a cui riferirsi.
      if (descriptor.family == 'Farmaci' && !_hasMissedMedication) {
        _event.descriptorKeys.removeAll(missedDoseKeys);
      }
    });
  }

  String _helperTextFor(_Step step) {
    final l10n = context.l10n;
    switch (step.kind) {
      case _StepKind.freeText:
        return _witness
            ? l10n.captureHelperFreeTextWitness
            : l10n.captureHelperFreeText;
      case _StepKind.context:
        return l10n.captureHelperContext;
      case _StepKind.duration:
        // Una risposta sola: "tocca tutto ciò che riconosci" non vale qui.
        return '';
      case _StepKind.descriptors:
        break;
    }
    // Le famiglie sono chiavi italiane stabili, non testo mostrato.
    if (step.family == 'Durata aura') return '';
    if (step.family == 'Farmaci') return l10n.captureHelperMeds;
    if (step.family == 'Dosi saltate') return l10n.captureHelperMissedDoses;
    if (_witness) {
      if (step.family == 'Sensi / preavviso' ||
          step.family == "Stato d'animo") {
        return l10n.captureHelperWitnessHearsay;
      }
      return l10n.captureHelperWitness;
    }
    return l10n.captureHelperSelf;
  }
}

bool _isMissedMedicationKey(String key) =>
    key == 'meds_missed_today' ||
    key == 'meds_missed_yesterday' ||
    key == 'meds_missed_2_3_days' ||
    key == 'meds_missed_multiple_days';

/// "4 min 12 s" — durata leggibile nella lingua dell'app.
String formatDuration(AppLocalizations l, Duration d) {
  final m = d.inMinutes;
  final s = d.inSeconds % 60;
  if (m == 0) return l.captureDurationSeconds(s);
  return l.captureDurationMinutesSeconds(m, s);
}

/// Barra in fondo a ogni domanda: uscire o proseguire, sempre negli stessi
/// posti. Per tornare indietro c'è la freccia in alto.
class _StepButtons extends StatelessWidget {
  const _StepButtons({
    required this.enoughLabel,
    required this.nextLabel,
    required this.onEnough,
    required this.onNext,
  });

  final String enoughLabel;
  final String nextLabel;
  final VoidCallback onEnough;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(20, 8, 20, 16),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              flex: 2,
              child: OutlinedButton(
                style: _compact,
                onPressed: onEnough,
                child: Text(enoughLabel, textAlign: TextAlign.center),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              flex: 3,
              child: FilledButton(
                style: _compact,
                onPressed: onNext,
                child: Text(nextLabel, textAlign: TextAlign.center),
              ),
            ),
          ],
        ),
      ),
    );
  }

  static const _compact = ButtonStyle(
    padding: WidgetStatePropertyAll(
        EdgeInsets.symmetric(horizontal: 12, vertical: 10)),
  );
}

/// Risposte una sotto l'altra, tutte larghe uguali.
class _ChoiceColumn extends StatelessWidget {
  const _ChoiceColumn({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final child in children)
            Padding(padding: const EdgeInsets.only(bottom: 10), child: child),
        ],
      );
}

/// Pagina con un solo messaggio (orario registrato, pausa) e due pulsanti.
class _MessagePage extends StatelessWidget {
  const _MessagePage({
    required this.figure,
    required this.title,
    required this.body,
    required this.actions,
    this.extra,
  });

  final Widget? figure;
  final String title;
  final String body;
  final Widget? extra;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Column(
                children: [
                  if (figure != null) ...[
                    ExcludeSemantics(child: figure!),
                    const SizedBox(height: 20),
                  ],
                  Semantics(
                    header: true,
                    liveRegion: true,
                    child: Text(
                      title,
                      textAlign: TextAlign.center,
                      style: text.headlineMedium
                          ?.copyWith(fontWeight: FontWeight.w700),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(body,
                      textAlign: TextAlign.center, style: text.titleLarge),
                  if (extra != null) ...[const SizedBox(height: 20), extra!],
                ],
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(20, 8, 20, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final (i, a) in actions.indexed) ...[
                if (i > 0) const SizedBox(height: 12),
                a,
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsetsDirectional.only(bottom: 6),
        child: Semantics(
          header: true,
          child: Text(text, style: Theme.of(context).textTheme.titleMedium),
        ),
      );
}

class _Bullet extends StatelessWidget {
  const _Bullet(this.text, {this.icon = Icons.circle});

  final String text;
  final IconData icon;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 3),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ExcludeSemantics(
              child: Padding(
                padding: const EdgeInsetsDirectional.only(top: 4),
                child: Icon(icon, size: icon == Icons.circle ? 8 : 20),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(text, style: Theme.of(context).textTheme.bodyLarge),
            ),
          ],
        ),
      );
}

/// Figura accanto alla domanda. Per il corpo non c'è: le figure sono le
/// risposte.
Pictogram? _pictogramFor(_Step step) => switch (step.id) {
      _StepId.mood => Pictogram.mood,
      _StepId.meds => Pictogram.medication,
      _StepId.missedDoses => Pictogram.missedDoses,
      _StepId.senses || _StepId.auraType => Pictogram.senses,
      _StepId.auraDuration || _StepId.seizureDuration => Pictogram.duration,
      _StepId.confusion => Pictogram.confusion,
      _StepId.awareness => Pictogram.awareness,
      _StepId.after => Pictogram.rest,
      _StepId.body || _StepId.context || _StepId.freeText => null,
    };
