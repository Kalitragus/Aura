/// Tipo di evento registrato nel diario.
enum EventKind {
  /// Crisi epilettica completa o sospetta.
  seizure,

  /// Aura/preavviso registrato come evento autonomo.
  aura,
}

/// Chi ha compilato la registrazione.
enum Reporter {
  /// La persona che ha avuto l'evento.
  self,

  /// Un testimone (familiare, collega, caregiver).
  witness,
}

/// Un evento registrato nel diario, con persistenza locale on-device.
enum EventStatus {
  /// Catturato al volo (quick-capture) ma non ancora dettagliato.
  draft,

  /// L'utente ha completato la descrizione.
  completed,
}

/// Durata della crisi indicata a memoria, a fasce. È contesto per il medico:
/// non entra mai nel classificatore ILAE. (Per l'aura esiste già la famiglia
/// di descrittori "Durata aura".)
enum SeizureDuration { under30s, from30sTo2m, from2To5m, over5m }

class SeizureEvent {
  final String id;

  /// Distingue una crisi da un'aura registrata come evento autonomo.
  final EventKind kind;

  /// Timestamp di cattura (auto). È l'unico dato obbligatorio: basta un tap.
  /// Si corregge con `EventRepository.moveStart` se l'evento è di prima.
  DateTime startedAt;

  /// Fine, se il testimone ha cronometrato la durata.
  DateTime? endedAt;

  /// Durata stimata a memoria. Null = non indicata.
  SeizureDuration? durationBand;

  EventStatus status;

  /// Chiavi dei descrittori in linguaggio naturale selezionati.
  final Set<String> descriptorKeys;

  /// Nota libera (dettabile col microfono della tastiera di sistema).
  String? note;

  /// Chi ha registrato l'evento.
  Reporter reporter;

  /// Fattori di contesto (chiavi di `contextFactorCatalog`) presenti nelle
  /// ore precedenti: dato descrittivo, mai causale, mai classificatore ILAE.
  final Set<String> contextKeys;

  SeizureEvent({
    required this.id,
    required this.startedAt,
    this.kind = EventKind.seizure,
    this.status = EventStatus.draft,
    Set<String>? descriptorKeys,
    this.endedAt,
    this.durationBand,
    this.note,
    this.reporter = Reporter.self,
    Set<String>? contextKeys,
  })  : descriptorKeys = descriptorKeys ?? <String>{},
        contextKeys = contextKeys ?? <String>{};

  Duration? get duration => endedAt?.difference(startedAt);

  bool get isDraft => status == EventStatus.draft;

  Map<String, dynamic> toJson() => {
        'id': id,
        'kind': kind.name,
        'startedAt': startedAt.toIso8601String(),
        'endedAt': endedAt?.toIso8601String(),
        'durationBand': durationBand?.name,
        'status': status.name,
        'descriptorKeys': descriptorKeys.toList(),
        'note': note,
        'reporter': reporter.name,
        'contextKeys': contextKeys.toList(),
      };

  factory SeizureEvent.fromJson(Map<String, dynamic> j) => SeizureEvent(
        id: j['id'] as String,
        startedAt: DateTime.parse(j['startedAt'] as String),
        kind: j['kind'] == null
            ? EventKind.seizure
            : EventKind.values.byName(j['kind'] as String),
        endedAt: j['endedAt'] == null
            ? null
            : DateTime.parse(j['endedAt'] as String),
        durationBand: SeizureDuration.values.asNameMap()[j['durationBand']],
        status: EventStatus.values.byName(j['status'] as String),
        descriptorKeys:
            (j['descriptorKeys'] as List).map((e) => e as String).toSet(),
        note: j['note'] as String?,
        reporter: j['reporter'] == null
            ? Reporter.self
            : Reporter.values.byName(j['reporter'] as String),
        contextKeys: ((j['contextKeys'] as List?) ?? const [])
            .map((e) => e as String)
            .toSet(),
      );
}
