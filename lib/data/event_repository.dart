import 'dart:convert';

import 'package:flutter/foundation.dart';

import '../model/seizure_event.dart';
import '../services/encrypted_event_store.dart';

/// Repository degli eventi con persistenza locale cifrata on-device.
class EventRepository extends ChangeNotifier {
  EventRepository({EncryptedEventStore? store, DateTime Function()? clock})
      : _store = store ?? EncryptedEventStore(),
        _clock = clock ?? DateTime.now;

  final EncryptedEventStore _store;
  final DateTime Function() _clock;
  final List<SeizureEvent> _events = [];
  bool _loaded = false;
  bool _hadUnreadableData = false;

  /// Eventi dal più recente al più vecchio.
  List<SeizureEvent> get events => List.unmodifiable(_events.reversed);

  bool get isLoaded => _loaded;

  /// true se all'avvio i dati salvati non erano leggibili: sono stati
  /// conservati a parte (non cancellati) e il diario è ripartito da vuoto.
  bool get hadUnreadableData => _hadUnreadableData;

  int get draftCount => _events.where((e) => e.isDraft).length;

  /// Carica gli eventi salvati. Da chiamare una volta all'avvio.
  Future<void> load() async {
    try {
      final raw = await _store.read();
      if (raw != null) {
        final list = jsonDecode(raw) as List;
        final parsed = list
            .map((e) =>
                SeizureEvent.fromJson((e as Map).cast<String, dynamic>()))
            .toList();
        _events
          ..clear()
          ..addAll(parsed);
      }
    } catch (e) {
      // Solo il tipo di errore: il messaggio potrebbe contenere dati.
      debugPrint('Aura: storage eventi non leggibile (${e.runtimeType})');
      _hadUnreadableData = true;
      // Dato corrotto o chiave non disponibile: si riparte da vuoto senza
      // crashare. Il ciphertext illeggibile viene messo da parte, così una
      // nuova registrazione non lo cancella.
      await _quarantine();
    }
    _loaded = true;
    notifyListeners();
  }

  Future<void> _quarantine() async {
    try {
      await _store.quarantine();
    } catch (e) {
      debugPrint('Aura: impossibile conservare lo storage eventi '
          '(${e.runtimeType})');
    }
  }

  Future<void> _persist() async {
    try {
      await _store.write(jsonEncode(_events.map((e) => e.toJson()).toList()));
    } catch (e) {
      debugPrint('Aura: salvataggio eventi non riuscito (${e.runtimeType})');
    }
  }

  /// Attende che i salvataggi in corso siano scritti (utile prima di chiudere
  /// l'app e nei test).
  Future<void> flush() => _store.flush();

  /// Quick-capture: crea subito un evento con timestamp. Nient'altro richiesto.
  SeizureEvent quickCapture({
    EventKind kind = EventKind.seizure,
    Reporter reporter = Reporter.self,
  }) {
    final now = _clock();
    final e = SeizureEvent(
      id: _newId(now),
      kind: kind,
      startedAt: now,
      reporter: reporter,
    );
    _events.add(e);
    notifyListeners();
    _persist();
    return e;
  }

  /// Segnala che un evento è stato modificato (descrittori, stato, nota).
  void touch() {
    notifyListeners();
    _persist();
  }

  /// Salva le modifiche a [event]. Alias di [touch] per l'evento già in
  /// lista; se l'id esiste con un'altra istanza la sostituisce, se non esiste
  /// lo aggiunge (es. evento creato dalla modalità testimone).
  void update(SeizureEvent event) {
    final i = _events.indexWhere((e) => e.id == event.id);
    if (i == -1) {
      _events
        ..add(event)
        ..sort((a, b) => a.startedAt.compareTo(b.startedAt));
    } else if (!identical(_events[i], event)) {
      _events[i] = event;
    }
    touch();
  }

  /// Corregge l'inizio di un evento registrato in ritardo. Una durata già
  /// cronometrata resta la stessa; un inizio nel futuro diventa "adesso".
  void moveStart(SeizureEvent event, DateTime start) {
    final now = _clock();
    final to = start.isAfter(now) ? now : start;
    final measured = event.duration;
    event.startedAt = to;
    if (measured != null) event.endedAt = to.add(measured);
    if (!_events.any((e) => e.id == event.id)) _events.add(event);
    _events.sort((a, b) => a.startedAt.compareTo(b.startedAt));
    touch();
  }

  void remove(SeizureEvent e) {
    _events.remove(e);
    notifyListeners();
    _persist();
  }

  String _newId(DateTime now) {
    var id = now.microsecondsSinceEpoch;
    while (_events.any((e) => e.id == id.toString())) {
      id++;
    }
    return id.toString();
  }
}

/// Istanza condivisa (semplice per la v1; sostituibile con un provider vero).
final EventRepository eventRepository = EventRepository();
