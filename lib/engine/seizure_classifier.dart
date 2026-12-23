import '../data/descriptor_catalog.dart';
import '../model/descriptor.dart';
import '../model/ilae.dart';

/// Livello verbale della confidenza. Più onesto di una percentuale: il numero
/// non è una probabilità calibrata, è una misura di quanto il dato è ricco e
/// coerente.
enum ConfidenceLevel { none, low, medium, high }

extension ConfidenceLevelLabel on ConfidenceLevel {
  String get label => switch (this) {
        ConfidenceLevel.none => 'nessuna',
        ConfidenceLevel.low => 'bassa',
        ConfidenceLevel.medium => 'media',
        ConfidenceLevel.high => 'alta',
      };
}

/// Codici stabili dei conflitti fra risposte (vedi
/// [ClassificationResult.conflictCodes]). Il testo mostrato viene da
/// `DomainStrings.conflict(code)` nella lingua scelta.
abstract final class ConflictCode {
  /// Coscienza: risposte sia "conservata" sia "compromessa".
  static const awarenessBoth = 'awareness_both';

  /// Esordio: segni sia focali sia generalizzati.
  static const onsetBoth = 'onset_both';

  static const all = [awarenessBoth, onsetBoth];
}

/// Frasi italiane dei conflitti: fonte unica, letta da `DomainStringsIt` e
/// dal campo di compatibilità [ClassificationResult.conflicts].
const Map<String, String> conflictLabelsIt = {
  ConflictCode.awarenessBoth:
      'Coscienza: risposte sia "conservata" sia "compromessa".',
  ConflictCode.onsetBoth: 'Esordio: segni sia focali sia generalizzati '
      '(potrebbe essere una crisi focale che si estende).',
};

/// Esito della traduzione linguaggio naturale → classe clinica.
///
/// Deliberatamente NON restituisce una sola risposta secca: come le "alternative
/// interpretative" di Wordsound, espone la proposta principale + la confidenza +
/// il perché (quali descrittori l'hanno spinta) + alternative plausibili. Sarà
/// la UI a marcarla come "proposta da confermare col medico", mai come diagnosi.
class ClassificationResult {
  final IlaeClass primary;

  /// 0..[SeizureClassifier.maxConfidence]. Bassa = descrizione ambigua/povera;
  /// la UI dovrebbe invitare a completare o a chiedere al medico, non a fidarsi
  /// del sottotipo.
  final double confidence;

  /// Chiavi dei descrittori che hanno determinato la proposta.
  final List<String> rationale;

  /// Altre classi plausibili, ordinate per punteggio decrescente.
  final List<IlaeClass> alternatives;

  /// Risposte fra loro contraddittorie, da chiarire col medico, come codici
  /// stabili ([ConflictCode]). Il motore non le media in silenzio: le espone.
  /// Il testo si ottiene con `DomainStrings.conflict(code)`.
  final List<String> conflictCodes;

  /// **Compatibilità, da non usare nel codice nuovo**: le stesse
  /// contraddizioni come frasi italiane. Sostituire con
  /// `conflictCodes.map(context.domain.conflict)`.
  List<String> get conflicts =>
      [for (final c in conflictCodes) conflictLabelsIt[c] ?? c];

  const ClassificationResult({
    required this.primary,
    required this.confidence,
    required this.rationale,
    required this.alternatives,
    this.conflictCodes = const [],
  });

  ConfidenceLevel get level {
    if (confidence <= 0) return ConfidenceLevel.none;
    if (confidence < 0.4) return ConfidenceLevel.low;
    if (confidence < 0.7) return ConfidenceLevel.medium;
    return ConfidenceLevel.high;
  }
}

/// Motore di traduzione **puro e deterministico** (nessuna rete, nessun LLM).
///
/// Aggrega le spinte dei descrittori selezionati su ciascuna dimensione ILAE con
/// una media pesata, poi sceglie il valore dominante. Il sottotipo vince solo se
/// stacca abbastanza dalla concorrenza, altrimenti si resta sulla descrizione
/// dimensionale (onset/awareness/motor) — degradazione pulita quando il dato è povero.
class SeizureClassifier {
  const SeizureClassifier();

  /// Il motore non arriva mai alla certezza: anche il caso più netto resta una
  /// proposta da confermare.
  static const double maxConfidence = 0.9;

  /// Quota minima del sottotipo vincente sul totale dei voti.
  static const double subtypeMinShare = 0.55;

  /// Stacco minimo (sul totale) fra primo e secondo sottotipo.
  static const double subtypeMinMargin = 0.15;

  ClassificationResult classify(Iterable<String> descriptorKeys) {
    final selected = <Descriptor>[];
    for (final k in descriptorKeys) {
      final d = descriptorByKey[k];
      if (d != null) selected.add(d);
    }

    if (selected.isEmpty) {
      return const ClassificationResult(
        primary: IlaeClass(),
        confidence: 0.0,
        rationale: [],
        alternatives: [],
      );
    }

    final hasIctalCoreSignal =
        selected.any((d) => d.family == 'Corpo' || d.family == 'Coscienza');
    if (!hasIctalCoreSignal) {
      return ClassificationResult(
        primary: const IlaeClass(),
        confidence: 0.0,
        rationale: selected.map((d) => d.key).toList(),
        alternatives: const [],
      );
    }

    // Un'aura focale dice da dove parte la crisi; i segni "in tutto il corpo"
    // dicono dove arriva. Con un preavviso focale, i segni bilaterali non
    // votano per l'esordio generalizzato: leggiamo un'evoluzione bilaterale.
    final focalWarning = selected
        .any((d) => d.phase == SeizurePhase.aura && d.onsetHint == Onset.focal);

    final onset = _voteEnum<Onset>(selected, (d) {
      final h = d.onsetHint;
      if (focalWarning && h == Onset.generalized) return null;
      return h;
    });
    final awareness = _voteEnum<Awareness>(selected, (d) => d.awarenessHint);
    final motor = _voteEnum<MotorClass>(selected, (d) => d.motorHint);
    final subtypeVotes = _voteEnum<String>(selected, (d) {
      final s = d.subtypeHint;
      if (!focalWarning) return s;
      // L'assenza tipica non ha preavviso: con un'aura focale non la proponiamo.
      if (s == 'absence') return null;
      if (s == 'tonic_clonic') return 'focal_to_bilateral_tonic_clonic';
      return s;
    });

    final primary = IlaeClass(
      onset: onset.top ?? Onset.unknown,
      awareness: awareness.top ?? Awareness.unknown,
      motor: motor.top ?? MotorClass.unknown,
    );

    // Il sottotipo si applica solo se ha un vincitore netto: quota sufficiente
    // E stacco reale dal secondo. Altrimenti la proposta resta dimensionale.
    IlaeClass withSubtype = primary;
    final subtypeStrong = subtypeVotes.top != null &&
        subtypeVotes.share >= subtypeMinShare &&
        subtypeVotes.margin >= subtypeMinMargin;
    if (subtypeStrong) {
      withSubtype = _applySubtype(primary, subtypeVotes.top!);
    }

    // Confidenza = nettezza delle dimensioni votate × quanto il quadro è
    // completo (quanti descrittori clinici, quante dimensioni coperte). Un solo
    // tocco non deve mai dare una confidenza alta.
    final voted = [onset, awareness, motor].where((v) => v.total > 0).toList();
    final sharpness = voted.isEmpty
        ? 0.0
        : voted.map((v) => v.share).reduce((a, b) => a + b) / voted.length;
    // Solo i descrittori con almeno una spinta ILAE contano come "segnale"
    // classificatorio. Umore, farmaci e contesto restano importanti nel report,
    // ma non devono decidere da soli il tipo clinico della crisi.
    final signalCount = selected
        .where((d) =>
            d.onsetHint != null ||
            d.awarenessHint != null ||
            d.motorHint != null ||
            d.subtypeHint != null)
        .length;
    final signalCoverage =
        (signalCount / 4).clamp(0.0, 1.0); // ~4 descrittori = ricco
    final dimCoverage = voted.length / 3;
    final confidence = (sharpness * (0.5 * signalCoverage + 0.5 * dimCoverage))
        .clamp(0.0, maxConfidence);

    final alternatives = _alternatives(
      primary: primary,
      chosen: withSubtype,
      subtypeVotes: subtypeVotes,
      onset: onset,
      awareness: awareness,
    );

    return ClassificationResult(
      primary: withSubtype,
      confidence: double.parse(confidence.toStringAsFixed(2)),
      rationale: selected.map((d) => d.key).toList(),
      alternatives: alternatives,
      conflictCodes: _conflicts(selected, focalWarning),
    );
  }

  /// Prima i sottotipi in concorrenza; se non bastano, letture dimensionali
  /// con il secondo valore più votato. Così le alternative ci sono ogni volta
  /// che il dato lascia spazio a un'altra lettura.
  List<IlaeClass> _alternatives({
    required IlaeClass primary,
    required IlaeClass chosen,
    required _Vote<String> subtypeVotes,
    required _Vote<Onset> onset,
    required _Vote<Awareness> awareness,
  }) {
    final out = <IlaeClass>[];
    void add(IlaeClass c) {
      if (out.length < 2 && c != chosen && !out.contains(c)) out.add(c);
    }

    for (final entry in subtypeVotes.ranked) {
      add(_applySubtype(primary, entry.key));
    }
    if (onset.ranked.length > 1) {
      add(IlaeClass(
        onset: onset.ranked[1].key,
        awareness: primary.awareness,
        motor: primary.motor,
      ));
    }
    if (awareness.ranked.length > 1) {
      add(IlaeClass(
        onset: primary.onset,
        awareness: awareness.ranked[1].key,
        motor: primary.motor,
      ));
    }
    return out;
  }

  /// Contraddizioni fra descrittori della fase ictale (durante l'evento). Il
  /// post-evento è escluso: confusione dopo una crisi a coscienza conservata è
  /// possibile e non contraddice nulla. Restituisce codici [ConflictCode].
  List<String> _conflicts(List<Descriptor> ds, bool focalWarning) {
    final ictal = ds.where((d) => d.phase == SeizurePhase.ictal);
    final out = <String>[];
    final aw = ictal.map((d) => d.awarenessHint).whereType<Awareness>().toSet();
    if (aw.contains(Awareness.aware) && aw.contains(Awareness.impaired)) {
      out.add(ConflictCode.awarenessBoth);
    }
    final on = ictal.map((d) => d.onsetHint).whereType<Onset>().toSet();
    if (!focalWarning &&
        on.contains(Onset.focal) &&
        on.contains(Onset.generalized)) {
      out.add(ConflictCode.onsetBoth);
    }
    return out;
  }

  IlaeClass _applySubtype(IlaeClass base, String subtype) {
    // Alcuni sottotipi implicano dimensioni: le fissiamo per coerenza clinica.
    return switch (subtype) {
      'tonic_clonic' => base.copyWith(
          onset: Onset.generalized,
          awareness: Awareness.impaired,
          motor: MotorClass.motor,
          subtype: subtype,
        ),
      // ILAE non classifica la coscienza nella focale con evoluzione bilaterale.
      'focal_to_bilateral_tonic_clonic' => base.copyWith(
          onset: Onset.focal,
          motor: MotorClass.motor,
          subtype: subtype,
        ),
      'absence' => base.copyWith(
          onset: Onset.generalized,
          awareness: Awareness.impaired,
          motor: MotorClass.nonMotor,
          subtype: subtype,
        ),
      'myoclonic' ||
      'atonic' ||
      'tonic' ||
      'clonic' =>
        base.copyWith(motor: MotorClass.motor, subtype: subtype),
      'focal_impaired_awareness' => base.copyWith(
          onset: Onset.focal,
          awareness: Awareness.impaired,
          subtype: subtype,
        ),
      'focal_aware' => base.copyWith(
          onset: Onset.focal,
          awareness: Awareness.aware,
          subtype: subtype,
        ),
      _ => base.copyWith(subtype: subtype),
    };
  }

  _Vote<T> _voteEnum<T>(List<Descriptor> ds, T? Function(Descriptor) pick) {
    final scores = <T, double>{};
    for (final d in ds) {
      final v = pick(d);
      if (v != null) scores[v] = (scores[v] ?? 0) + d.weight;
    }
    return _Vote.fromScores(scores);
  }
}

/// Risultato di una votazione pesata su una dimensione.
class _Vote<T> {
  final T? top;
  final double total;
  final double share; // quota del vincitore sul totale (0..1)
  final double margin; // (primo − secondo) / totale (0..1)
  final List<MapEntry<T, double>> ranked;

  const _Vote(this.top, this.total, this.share, this.margin, this.ranked);

  factory _Vote.fromScores(Map<T, double> scores) {
    if (scores.isEmpty) return const _Vote(null, 0, 0, 0, []);
    final ranked = scores.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    final total = scores.values.reduce((a, b) => a + b);
    if (total == 0) return _Vote(ranked.first.key, 0, 0, 0, ranked);
    final first = ranked.first.value;
    final second = ranked.length > 1 ? ranked[1].value : 0.0;
    return _Vote(ranked.first.key, total, first / total,
        (first - second) / total, ranked);
  }
}
