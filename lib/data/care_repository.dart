import 'dart:convert';

import 'package:flutter/foundation.dart';

import '../model/care.dart';
import '../services/encrypted_store.dart';

/// Una dose prevista in un giorno: il farmaco, l'orario e l'eventuale
/// registrazione dell'utente (null = non ancora indicata).
typedef ScheduledDose = ({Medication med, DateTime scheduledAt, DoseLog? log});

/// Terapia, registro assunzioni, check-in giornalieri e contatti di
/// emergenza. Persistenza cifrata on-device (`care_v1_encrypted`).
class CareRepository extends ChangeNotifier {
  CareRepository({EncryptedJsonStore? store, DateTime Function()? clock})
      : _store = store ?? EncryptedJsonStore(storageKey),
        _clock = clock ?? DateTime.now;

  static const storageKey = 'care_v1_encrypted';

  final EncryptedJsonStore _store;
  final DateTime Function() _clock;

  final List<Medication> _medications = [];

  /// Farmaci eliminati dalla terapia: non compaiono più in elenco né nei
  /// promemoria, ma restano qui (cifrati) perché lo storico delle assunzioni
  /// già registrate continui a mostrarne il nome.
  final List<Medication> _removedMedications = [];
  final List<DoseLog> _doseLogs = [];
  final List<DailyCheckIn> _checkIns = [];
  final List<EmergencyContact> _contacts = [];
  bool _loaded = false;
  bool _hadUnreadableData = false;

  bool get isLoaded => _loaded;

  /// true se all'avvio i dati salvati non erano leggibili: sono stati
  /// conservati a parte (non cancellati) e si è ripartiti da vuoto.
  bool get hadUnreadableData => _hadUnreadableData;

  /// Farmaci (attivi e sospesi) nell'ordine di inserimento.
  List<Medication> get medications => List.unmodifiable(_medications);

  /// Solo i farmaci attivi.
  List<Medication> get activeMedications =>
      List.unmodifiable(_medications.where((m) => m.active));

  /// Registro assunzioni, in ordine cronologico di orario previsto.
  List<DoseLog> get doseLogs => List.unmodifiable(_doseLogs);

  /// Check-in giornalieri, dal più vecchio al più recente.
  List<DailyCheckIn> get checkIns => List.unmodifiable(_checkIns);

  List<EmergencyContact> get contacts => List.unmodifiable(_contacts);

  /// Farmaci eliminati dalla terapia, conservati per lo storico.
  List<Medication> get removedMedications =>
      List.unmodifiable(_removedMedications);

  /// Cerca anche fra i farmaci eliminati: lo storico ne mostra il nome.
  Medication? medicationById(String id) {
    for (final m in _medications) {
      if (m.id == id) return m;
    }
    for (final m in _removedMedications) {
      if (m.id == id) return m;
    }
    return null;
  }

  /// Carica i dati salvati. Da chiamare una volta all'avvio.
  Future<void> load() async {
    try {
      final raw = await _store.read();
      if (raw != null) {
        final j = (jsonDecode(raw) as Map).cast<String, dynamic>();
        List<Map<String, dynamic>> list(String k) =>
            ((j[k] as List?) ?? const [])
                .map((e) => (e as Map).cast<String, dynamic>())
                .toList();
        final meds = list('medications').map(Medication.fromJson).toList();
        final removed =
            list('removedMedications').map(Medication.fromJson).toList();
        final logs = list('doseLogs').map(DoseLog.fromJson).toList();
        final checkIns = list('checkIns').map(DailyCheckIn.fromJson).toList();
        final contacts =
            list('contacts').map(EmergencyContact.fromJson).toList();
        _medications
          ..clear()
          ..addAll(meds);
        _removedMedications
          ..clear()
          ..addAll(removed);
        _doseLogs
          ..clear()
          ..addAll(logs)
          ..sort(_byScheduledAt);
        _checkIns
          ..clear()
          ..addAll(checkIns)
          ..sort((a, b) => a.day.compareTo(b.day));
        _contacts
          ..clear()
          ..addAll(contacts);
      }
    } catch (e) {
      // Solo il tipo di errore: il messaggio potrebbe contenere dati.
      debugPrint('Aura: storage cura non leggibile (${e.runtimeType})');
      _hadUnreadableData = true;
      // Si riparte da vuoto senza crashare; il ciphertext illeggibile resta
      // da parte e non viene sovrascritto dalle prossime modifiche.
      try {
        await _store.quarantine();
      } catch (e) {
        debugPrint(
            'Aura: impossibile conservare lo storage cura (${e.runtimeType})');
      }
    }
    _loaded = true;
    notifyListeners();
  }

  /// Attende che i salvataggi in corso siano scritti.
  Future<void> flush() => _store.flush();

  // ---------------------------------------------------------------- farmaci

  /// Inserisce o sostituisce (per id) un farmaco.
  /// Gli orari nuovi valgono da oggi: i giorni passati tengono i loro.
  void upsertMedication(Medication med) {
    final i = _medications.indexWhere((m) => m.id == med.id);
    med.periods = medicationById(med.id)?.periods ?? med.periods;
    med.recordPeriod(_clock());
    if (i == -1) {
      _medications.add(med);
    } else {
      _medications[i] = med;
    }
    _removedMedications.removeWhere((m) => m.id == med.id);
    _changed();
  }

  /// Toglie il farmaco dalla terapia e dai promemoria. Non è un'eliminazione
  /// definitiva: il farmaco passa fra quelli rimossi, così il registro delle
  /// assunzioni già fatte (storia clinica utile al medico) ne mostra ancora
  /// il nome.
  void removeMedication(String id) {
    final i = _medications.indexWhere((m) => m.id == id);
    if (i == -1) return;
    final med = _medications.removeAt(i)..active = false;
    _removedMedications
      ..removeWhere((m) => m.id == id)
      ..add(med);
    _changed();
  }

  /// Dosi previste in [day]: uno slot per ogni orario che ogni farmaco in
  /// terapia aveva **quel giorno** (nessuno prima che fosse aggiunto), unito al log se l'utente l'ha già registrato. Include anche le dosi già
  /// registrate quel giorno per orari/farmaci poi cambiati, sospesi o
  /// eliminati, così la storia non sparisce.
  /// Ordinate per orario, poi per nome del farmaco.
  List<ScheduledDose> dosesFor(DateTime day) {
    final logsBySlot = <String, DoseLog>{
      for (final l in _doseLogs)
        if (_sameDay(l.scheduledAt, day)) l.slotKey: l,
    };
    final result = <ScheduledDose>[];
    final seen = <String>{};

    for (final med in _medications) {
      for (final t in med.timesOn(day).toSet()) {
        final at = DateTime(day.year, day.month, day.day, t.hour, t.minute);
        final key = _slotKey(med.id, at);
        if (!seen.add(key)) continue;
        result.add((med: med, scheduledAt: at, log: logsBySlot[key]));
      }
    }
    for (final log in logsBySlot.values) {
      if (seen.contains(log.slotKey)) continue;
      final med = medicationById(log.medicationId);
      if (med == null) continue;
      seen.add(log.slotKey);
      result.add((med: med, scheduledAt: log.scheduledAt, log: log));
    }

    result.sort((a, b) {
      final c = a.scheduledAt.compareTo(b.scheduledAt);
      return c != 0
          ? c
          : a.med.name.toLowerCase().compareTo(b.med.name.toLowerCase());
    });
    return result;
  }

  /// Registra (o corregge) l'assunzione di uno slot: un eventuale log
  /// esistente per lo stesso farmaco e orario viene sostituito.
  void logDose(String medicationId, DateTime scheduledAt, DoseStatus status) {
    final log = DoseLog(
      medicationId: medicationId,
      scheduledAt: scheduledAt,
      status: status,
      loggedAt: _clock(),
    );
    _doseLogs
      ..removeWhere((l) => l.slotKey == log.slotKey)
      ..add(log)
      ..sort(_byScheduledAt);
    _changed();
  }

  // --------------------------------------------------------------- check-in

  DailyCheckIn? checkInFor(DateTime day) {
    for (final c in _checkIns) {
      if (_sameDay(c.day, day)) return c;
    }
    return null;
  }

  /// Salva il check-in, sostituendo quello eventualmente già presente per lo
  /// stesso giorno.
  void saveCheckIn(DailyCheckIn checkIn) {
    _checkIns
      ..removeWhere((c) => _sameDay(c.day, checkIn.day))
      ..add(checkIn)
      ..sort((a, b) => a.day.compareTo(b.day));
    _changed();
  }

  // --------------------------------------------------------------- contatti

  void upsertContact(EmergencyContact contact) {
    final i = _contacts.indexWhere((c) => c.id == contact.id);
    if (i == -1) {
      _contacts.add(contact);
    } else {
      _contacts[i] = contact;
    }
    _changed();
  }

  void removeContact(String id) {
    _contacts.removeWhere((c) => c.id == id);
    _changed();
  }

  // ---------------------------------------------------------------- interni

  void _changed() {
    notifyListeners();
    _persist();
  }

  Future<void> _persist() async {
    try {
      await _store.write(jsonEncode({
        'v': 1,
        'medications': _medications.map((m) => m.toJson()).toList(),
        'removedMedications':
            _removedMedications.map((m) => m.toJson()).toList(),
        'doseLogs': _doseLogs.map((l) => l.toJson()).toList(),
        'checkIns': _checkIns.map((c) => c.toJson()).toList(),
        'contacts': _contacts.map((c) => c.toJson()).toList(),
      }));
    } catch (e) {
      debugPrint('Aura: salvataggio cura non riuscito (${e.runtimeType})');
    }
  }

  static int _byScheduledAt(DoseLog a, DoseLog b) =>
      a.scheduledAt.compareTo(b.scheduledAt);

  static bool _sameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  static String _slotKey(String medicationId, DateTime scheduledAt) => DoseLog(
        medicationId: medicationId,
        scheduledAt: scheduledAt,
        status: DoseStatus.taken,
        loggedAt: scheduledAt,
      ).slotKey;
}

/// Istanza condivisa.
final CareRepository careRepository = CareRepository();
