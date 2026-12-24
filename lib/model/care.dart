/// Modelli "di cura" accanto al diario: farmaci, assunzioni, check-in
/// giornalieri, contatti di emergenza, impostazioni. Dart puro, nessuna
/// dipendenza da Flutter. Tutto resta on-device e cifrato a riposo.
library;

/// Orario del giorno (Dart puro, al posto di TimeOfDay di Flutter).
class DayTime {
  final int hour;
  final int minute;
  const DayTime(this.hour, this.minute)
      : assert(hour >= 0 && hour < 24),
        assert(minute >= 0 && minute < 60);

  String get label =>
      '${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}';

  Map<String, dynamic> toJson() => {'h': hour, 'm': minute};
  factory DayTime.fromJson(Map<String, dynamic> j) =>
      DayTime(j['h'] as int, j['m'] as int);

  @override
  bool operator ==(Object other) =>
      other is DayTime && other.hour == hour && other.minute == minute;
  @override
  int get hashCode => hour * 60 + minute;
}

/// Orari e stato di un farmaco validi da un certo giorno in poi. Serve allo
/// storico: cambiare gli orari oggi non deve riscrivere i giorni passati.
class MedicationPeriod {
  /// Primo giorno di validità (mezzanotte locale); null = da sempre.
  final DateTime? from;
  final List<DayTime> times;
  final bool active;

  MedicationPeriod(
      {this.from, required List<DayTime> times, this.active = true})
      : times = List.unmodifiable(times);

  bool sameAs(Medication m) =>
      active == m.active &&
      times.length == m.times.length &&
      times.toSet().containsAll(m.times);

  Map<String, dynamic> toJson() => {
        'from': from?.toIso8601String(),
        'times': times.map((t) => t.toJson()).toList(),
        'active': active,
      };
  factory MedicationPeriod.fromJson(Map<String, dynamic> j) => MedicationPeriod(
        from: j['from'] == null ? null : DateTime.parse(j['from'] as String),
        times: ((j['times'] as List?) ?? const [])
            .map((e) => DayTime.fromJson((e as Map).cast<String, dynamic>()))
            .toList(),
        active: (j['active'] as bool?) ?? true,
      );
}

/// Un farmaco in terapia, con gli orari previsti.
class Medication {
  final String id;
  String name;

  /// Dose come la scrive l'utente (es. "500 mg", "1 compressa").
  String doseLabel;
  List<DayTime> times;
  bool active;

  /// Orari validi nel tempo, dal più vecchio. Lo tiene aggiornato
  /// `CareRepository.upsertMedication`: chi modifica un farmaco non se ne cura.
  List<MedicationPeriod> periods;

  Medication({
    required this.id,
    required this.name,
    this.doseLabel = '',
    List<DayTime>? times,
    this.active = true,
    List<MedicationPeriod>? periods,
  })  : times = times ?? <DayTime>[],
        periods = periods ?? <MedicationPeriod>[];

  /// Orari in cui il farmaco era previsto in [day]: vuoto prima che fosse
  /// aggiunto e nei giorni in cui era sospeso.
  List<DayTime> timesOn(DateTime day) {
    if (periods.isEmpty) return active ? times : const [];
    final d = DateTime(day.year, day.month, day.day);
    for (final p in periods.reversed) {
      if (p.from == null || !p.from!.isAfter(d)) {
        return p.active ? p.times : const [];
      }
    }
    return const [];
  }

  /// Registra gli orari attuali come validi da [today], se sono cambiati.
  void recordPeriod(DateTime today) {
    if (periods.isNotEmpty && periods.last.sameAs(this)) return;
    final d = DateTime(today.year, today.month, today.day);
    periods = [
      ...periods.where((p) => p.from == null || p.from!.isBefore(d)),
      MedicationPeriod(from: d, times: times, active: active),
    ];
  }

  /// Farmaci salvati prima che esistessero i periodi: l'id è l'istante di
  /// creazione in microsecondi, quindi dice da quale giorno esistono.
  static DateTime? _createdOn(String id) {
    final us = int.tryParse(id);
    if (us == null) return null;
    // Solo istanti plausibili: dal 2020 al 2100.
    if (us < 1577836800000000 || us > 4102444800000000) return null;
    final t = DateTime.fromMicrosecondsSinceEpoch(us);
    return DateTime(t.year, t.month, t.day);
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'doseLabel': doseLabel,
        'times': times.map((t) => t.toJson()).toList(),
        'active': active,
        'periods': periods.map((p) => p.toJson()).toList(),
      };
  factory Medication.fromJson(Map<String, dynamic> j) {
    final med = Medication(
      id: j['id'] as String,
      name: j['name'] as String,
      doseLabel: (j['doseLabel'] as String?) ?? '',
      times: ((j['times'] as List?) ?? const [])
          .map((e) => DayTime.fromJson((e as Map).cast<String, dynamic>()))
          .toList(),
      active: (j['active'] as bool?) ?? true,
      periods: ((j['periods'] as List?) ?? const [])
          .map((e) =>
              MedicationPeriod.fromJson((e as Map).cast<String, dynamic>()))
          .toList(),
    );
    if (med.periods.isEmpty) {
      med.periods = [
        MedicationPeriod(
            from: _createdOn(med.id), times: med.times, active: med.active),
      ];
    }
    return med;
  }
}

enum DoseStatus { taken, late, skipped }

/// Registrazione di una singola assunzione prevista. Linguaggio mai
/// colpevolizzante: "saltata" è un dato, non una colpa.
class DoseLog {
  final String medicationId;

  /// Giorno + orario previsto (ora locale).
  final DateTime scheduledAt;
  DoseStatus status;
  DateTime loggedAt;

  DoseLog({
    required this.medicationId,
    required this.scheduledAt,
    required this.status,
    required this.loggedAt,
  });

  /// Identità logica: un farmaco a un orario previsto.
  String get slotKey => '$medicationId@${scheduledAt.toIso8601String()}';

  Map<String, dynamic> toJson() => {
        'medicationId': medicationId,
        'scheduledAt': scheduledAt.toIso8601String(),
        'status': status.name,
        'loggedAt': loggedAt.toIso8601String(),
      };
  factory DoseLog.fromJson(Map<String, dynamic> j) => DoseLog(
        medicationId: j['medicationId'] as String,
        scheduledAt: DateTime.parse(j['scheduledAt'] as String),
        status: DoseStatus.values.byName(j['status'] as String),
        loggedAt: DateTime.parse(j['loggedAt'] as String),
      );
}

/// Check-in giornaliero (mattina): come è andata la notte, fattori presenti.
class DailyCheckIn {
  /// Giorno di riferimento, a mezzanotte locale.
  final DateTime day;

  /// Qualità del sonno 0 (pessima) .. 4 (ottima); null = non indicato.
  int? sleepQuality;

  /// Ore di sonno approssimative; null = non indicato.
  double? sleepHours;

  /// Chiavi di `contextFactorCatalog` presenti quel giorno.
  final Set<String> factorKeys;
  String? note;

  DailyCheckIn({
    required DateTime day,
    this.sleepQuality,
    this.sleepHours,
    Set<String>? factorKeys,
    this.note,
  })  : day = DateTime(day.year, day.month, day.day),
        factorKeys = factorKeys ?? <String>{};

  Map<String, dynamic> toJson() => {
        'day': day.toIso8601String(),
        'sleepQuality': sleepQuality,
        'sleepHours': sleepHours,
        'factorKeys': factorKeys.toList(),
        'note': note,
      };
  factory DailyCheckIn.fromJson(Map<String, dynamic> j) => DailyCheckIn(
        day: DateTime.parse(j['day'] as String),
        sleepQuality: j['sleepQuality'] as int?,
        sleepHours: (j['sleepHours'] as num?)?.toDouble(),
        factorKeys: ((j['factorKeys'] as List?) ?? const [])
            .map((e) => e as String)
            .toSet(),
        note: j['note'] as String?,
      );
}

/// Contatto da chiamare/avvisare: SEMPRE su azione esplicita dell'utente.
class EmergencyContact {
  final String id;
  String name;
  String phone;
  String? relation;

  EmergencyContact({
    required this.id,
    required this.name,
    required this.phone,
    this.relation,
  });

  Map<String, dynamic> toJson() =>
      {'id': id, 'name': name, 'phone': phone, 'relation': relation};
  factory EmergencyContact.fromJson(Map<String, dynamic> j) => EmergencyContact(
        id: j['id'] as String,
        name: j['name'] as String,
        phone: j['phone'] as String,
        relation: j['relation'] as String?,
      );
}

enum AppThemeMode { system, light, dark }

/// Preferenze. Nessun valore qui abilita rete o telemetria.
class AppSettings {
  AppThemeMode themeMode;
  bool highContrast;

  /// Moltiplicatore testo, 1.0 .. 1.6 (default 1.15 come la v1).
  double textScale;

  bool morningCheckInReminder;
  DayTime morningCheckInTime;
  bool medicationReminders;

  /// Istruzioni per chi soccorre, mostrate nella schermata SOS/testimone.
  String emergencyInstructions;

  /// Lingua dell'app ('it','en','ar','uk','fr','es'); null = lingua di sistema.
  String? languageCode;

  /// Lingua del report PDF per il medico ('it','en','ar','uk','fr','es').
  /// Indipendente dall'app: chi usa l'app in arabo può dare al medico il PDF in italiano.
  String reportLanguageCode;

  AppSettings({
    this.themeMode = AppThemeMode.system,
    this.highContrast = false,
    this.textScale = 1.15,
    this.morningCheckInReminder = false,
    this.morningCheckInTime = const DayTime(8, 30),
    this.medicationReminders = false,
    this.emergencyInstructions = '',
    this.languageCode,
    this.reportLanguageCode = 'it',
  });

  Map<String, dynamic> toJson() => {
        'themeMode': themeMode.name,
        'highContrast': highContrast,
        'textScale': textScale,
        'morningCheckInReminder': morningCheckInReminder,
        'morningCheckInTime': morningCheckInTime.toJson(),
        'medicationReminders': medicationReminders,
        'emergencyInstructions': emergencyInstructions,
        'languageCode': languageCode,
        'reportLanguageCode': reportLanguageCode,
      };
  factory AppSettings.fromJson(Map<String, dynamic> j) => AppSettings(
        themeMode:
            AppThemeMode.values.byName((j['themeMode'] as String?) ?? 'system'),
        highContrast: (j['highContrast'] as bool?) ?? false,
        textScale: ((j['textScale'] as num?) ?? 1.15).toDouble(),
        morningCheckInReminder: (j['morningCheckInReminder'] as bool?) ?? false,
        morningCheckInTime: j['morningCheckInTime'] == null
            ? const DayTime(8, 30)
            : DayTime.fromJson(
                (j['morningCheckInTime'] as Map).cast<String, dynamic>()),
        medicationReminders: (j['medicationReminders'] as bool?) ?? false,
        emergencyInstructions: (j['emergencyInstructions'] as String?) ?? '',
        languageCode: j['languageCode'] as String?,
        reportLanguageCode: (j['reportLanguageCode'] as String?) ?? 'it',
      );
}
