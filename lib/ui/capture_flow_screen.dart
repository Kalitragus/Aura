import 'dart:async';

import 'package:flutter/material.dart';

import '../data/context_factors.dart';
import '../data/descriptor_catalog.dart';
import '../data/event_repository.dart';
import '../engine/event_narrator.dart';
import '../engine/seizure_classifier.dart';
import '../engine/text_matcher.dart';
import '../model/descriptor.dart';
import '../model/seizure_event.dart';
import 'dialogs.dart';
import 'l10n.dart';
import 'widgets/big_choice_chip.dart';
import 'widgets/info_banner.dart';

/// Tipo di passo del flusso guidato.
enum _StepKind {
  /// Testo libero ("Descrivi a parole tue") → chip suggeriti dal matcher.
  freeText,

  /// Scelta fra i descrittori di una famiglia del catalogo.
  descriptors,

  /// Fattori di contesto ("Cosa c'era prima?").
  context,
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
        _StepId.auraDuration => l.captureStepAuraDurationTitle,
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
        _StepId.auraDuration => l.captureStepAuraDurationQuestion,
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

/// Chi ha avuto la crisi parte dai ricordi "di prima"; il testimone parte da
/// ciò che ha visto (corpo, presenza, dopo) e lascia per ultimo ciò che può
/// sapere solo per sentito dire.
const _seizureSelf = [
  _freeText, _mood, _meds, _context, _senses, _body, _awareness, _after, //
];
const _seizureWitness = [
  _freeText, _body, _awareness, _after, _senses, _mood, _meds, _context, //
];
const _auraSelf = [
  _freeText, _mood, _meds, _context, _auraType, _auraDuration, _confusion, //
];
const _auraWitness = [
  _freeText, _auraType, _auraDuration, _confusion, _mood, _meds, _context, //
];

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
  });

  final SeizureEvent event;

  /// Se true si apre direttamente sulla pagina finale (proposta), saltando le
  /// domande. Usato per riaprire un evento già completato.
  final bool startAtReview;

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

  List<_Step> get _steps {
    final base = switch ((_isAura, _witness)) {
      (false, false) => _seizureSelf,
      (false, true) => _seizureWitness,
      (true, false) => _auraSelf,
      (true, true) => _auraWitness,
    };
    final steps = <_Step>[];
    for (final step in base) {
      steps.add(step);
      if (step.family == 'Farmaci' && _hasMissedMedication) {
        steps.add(_missedDoses);
      }
    }
    return steps;
  }

  late int _step = widget.startAtReview ? _steps.length : 0;

  bool get _isReview => _step >= _steps.length;

  bool get _hasMissedMedication =>
      _event.descriptorKeys.any(_isMissedMedicationKey);

  /// Salvataggio ritardato del testo libero (mentre si scrive o si detta).
  Timer? _noteSave;
  static const _noteSaveDelay = Duration(milliseconds: 800);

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
  void _next() {
    FocusScope.of(context).unfocus();
    setState(() => _step++);
    eventRepository.update(_event);
  }

  void _back() {
    FocusScope.of(context).unfocus();
    setState(() => _step--);
    eventRepository.update(_event);
  }

  void _save() {
    _event.status = EventStatus.completed;
    eventRepository.update(_event);
    Navigator.of(context).popUntil((r) => r.isFirst);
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
    final steps = _steps;
    final progress = (_step / steps.length).clamp(0.0, 1.0);
    final l10n = context.l10n;
    final title = _isReview
        ? (_isAura ? l10n.captureAuraReviewTitle : l10n.captureReviewTitle)
        : steps[_step].title(l10n);
    // Il tasto indietro di sistema torna alla domanda precedente invece di
    // chiudere tutto il flusso. Un evento riaperto sul riepilogo si chiude.
    final canPop = _step == 0 || (widget.startAtReview && _isReview);
    return PopScope(
      canPop: canPop,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && _step > 0) _back();
      },
      child: _buildScaffold(context, steps, progress, title),
    );
  }

  Widget _buildScaffold(
    BuildContext context,
    List<_Step> steps,
    double progress,
    String title,
  ) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(6),
          child: Semantics(
            label: _isReview
                ? context.l10n.captureFinalSummarySemantic
                : context.l10n.captureProgress(_step + 1, steps.length),
            child: LinearProgressIndicator(
              value: _isReview ? 1 : progress,
              minHeight: 6,
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: _isReview
            ? (_isAura ? _buildAuraReview(context) : _buildReview(context))
            : _buildStep(context, steps[_step], steps.length),
      ),
    );
  }

  // ------------------------------------------------------------------ passi

  Widget _buildStep(BuildContext context, _Step step, int total) {
    final theme = Theme.of(context);
    final content = switch (step.kind) {
      _StepKind.freeText => _buildFreeText(context),
      _StepKind.descriptors => _buildDescriptorChoices(step),
      _StepKind.context => _buildContextChoices(),
    };
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: ListView(
              children: [
                if (step.kind == _StepKind.descriptors)
                  _StepIllustration(family: step.family),
                if (step.kind == _StepKind.descriptors)
                  const SizedBox(height: 12),
                Semantics(
                  header: true,
                  child: Text(
                    step.question(context.l10n, witness: _witness),
                    style: theme.textTheme.headlineSmall,
                  ),
                ),
                const SizedBox(height: 6),
                Text(_helperTextFor(step), style: theme.textTheme.bodyLarge),
                const SizedBox(height: 20),
                content,
              ],
            ),
          ),
          const SizedBox(height: 12),
          _StepButtons(
            canGoBack: _step > 0,
            isLast: _step == total - 1,
            lastLabel: _isAura
                ? context.l10n.captureSeeSummary
                : context.l10n.captureSeeProposal,
            onBack: _back,
            onSkip: _next,
            onNext: _next,
          ),
        ],
      ),
    );
  }

  Widget _buildDescriptorChoices(_Step step) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: [
        for (final d in _descriptorsFor(step.family))
          BigChoiceChip(
            label: _label(d.key),
            selected: _event.descriptorKeys.contains(d.key),
            onTap: () => _singleChoiceFamilies.contains(step.family)
                ? _selectOnlyInFamily(d)
                : _toggle(d.key),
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

  Widget _buildFreeText(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = context.l10n;
    final text = _noteController.text;
    // Le famiglie che il flusso di questo evento non chiede (es. "Corpo" per
    // un'aura) non vengono suggerite: finirebbero in dati non mostrati. Il
    // filtro va al matcher, così il limite di risultati vale dopo il filtro.
    final allowedFamilies = {for (final s in _steps) s.family};
    final suggestions = text.trim().isEmpty
        ? const <MatchSuggestion>[]
        : _matcher.match(text, families: allowedFamilies);
    final contextHits = text.trim().isEmpty
        ? const <ContextSuggestion>[]
        : _matcher.matchContextFactors(text);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          controller: _noteController,
          onChanged: _onNoteChanged,
          minLines: 4,
          maxLines: 10,
          keyboardType: TextInputType.multiline,
          textCapitalization: TextCapitalization.sentences,
          style: theme.textTheme.bodyLarge,
          decoration: InputDecoration(
            labelText:
                _witness ? l10n.captureWitnessNoteLabel : l10n.captureNoteLabel,
            hintText:
                _witness ? l10n.captureWitnessNoteHint : l10n.captureNoteHint,
            helperText: l10n.captureDictateHelper,
            helperMaxLines: 2,
            alignLabelWithHint: true,
            prefixIcon: const Padding(
              padding: EdgeInsetsDirectional.only(bottom: 60),
              child: Icon(Icons.keyboard_voice_outlined),
            ),
          ),
        ),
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
        onPressed: _back,
        icon: const Icon(Icons.edit),
        label: Text(context.l10n.captureBackToEdit),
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
      if (_step > _steps.length) _step = _steps.length;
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
      case _StepKind.descriptors:
        break;
    }
    // Le famiglie sono chiavi italiane stabili, non testo mostrato.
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

class _StepButtons extends StatelessWidget {
  const _StepButtons({
    required this.canGoBack,
    required this.isLast,
    required this.lastLabel,
    required this.onBack,
    required this.onSkip,
    required this.onNext,
  });

  final bool canGoBack;
  final bool isLast;
  final String lastLabel;
  final VoidCallback onBack;
  final VoidCallback onSkip;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        FilledButton(
          onPressed: onNext,
          child: Text(isLast ? lastLabel : l10n.captureNext),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            if (canGoBack) ...[
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: onBack,
                  icon: const Icon(Icons.arrow_back),
                  label: Text(l10n.captureBack),
                ),
              ),
              const SizedBox(width: 12),
            ],
            Expanded(
              child: OutlinedButton(
                onPressed: onSkip,
                child: Text(
                  l10n.captureSkip,
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ],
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

class _StepIllustration extends StatelessWidget {
  const _StepIllustration({required this.family});

  final String family;

  @override
  Widget build(BuildContext context) {
    final asset = _illustrationForFamily(family);
    if (asset == null) return const SizedBox.shrink();
    // Decorativa: la domanda è già nel testo.
    return ExcludeSemantics(
      child: SizedBox(
        height: 104,
        child: Center(
          child: Image.asset(
            asset,
            height: 104,
            fit: BoxFit.contain,
            filterQuality: FilterQuality.medium,
          ),
        ),
      ),
    );
  }
}

String? _illustrationForFamily(String family) => switch (family) {
      "Stato d'animo" => 'assets/illustrations/mood.png',
      'Farmaci' => 'assets/illustrations/medication.png',
      'Dosi saltate' => 'assets/illustrations/missed_dose.png',
      'Sensi / preavviso' => 'assets/illustrations/aura.png',
      'Durata aura' => 'assets/illustrations/duration.png',
      'Confusione' => 'assets/illustrations/unknown.png',
      'Corpo' => 'assets/illustrations/body.png',
      'Coscienza' => 'assets/illustrations/awareness.png',
      'Dopo' => 'assets/illustrations/after.png',
      _ => null,
    };
