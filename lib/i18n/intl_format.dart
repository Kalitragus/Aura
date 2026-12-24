/// Locale e formati di date e numeri (intl), condivisi da UI e PDF. Dart puro.
library;

import 'package:intl/intl.dart';

import '../model/care.dart' show DayTime;

/// Locale utilizzabile da `intl` per le date: quello richiesto se i suoi dati
/// sono stati caricati (`initializeDateFormatting`), altrimenti la sola
/// lingua, altrimenti l'inglese incorporato. Non lancia mai eccezioni.
String intlLocale(String localeTag) {
  final canonical = Intl.canonicalizedLocale(localeTag);
  if (_dateDataLoaded(canonical)) return canonical;
  final short = Intl.shortLocale(canonical);
  if (_dateDataLoaded(short)) return short;
  return 'en_US';
}

/// `DateFormat.localeExists` lancia se nessun locale è stato inizializzato
/// (es. nei test o prima di `initializeDateFormatting`).
bool _dateDataLoaded(String locale) {
  try {
    return DateFormat.localeExists(locale);
  } catch (_) {
    return false;
  }
}

/// Data breve (es. 22/12/2026 in italiano). In inglese il mese è in lettere
/// (4 Dec 2026): 12/4/2026 si leggerebbe 4 dicembre o 12 aprile secondo il
/// Paese, un equivoco da evitare in un report per il medico.
String formatDate(DateTime d, String localeTag) =>
    _shortDate(localeTag).format(d);

/// Data e ora brevi.
String formatDateTime(DateTime d, String localeTag) =>
    _shortDate(localeTag).add_Hm().format(d);

DateFormat _shortDate(String localeTag) {
  final locale = intlLocale(localeTag);
  return locale.startsWith('en')
      ? DateFormat('d MMM y', locale)
      : DateFormat.yMd(locale);
}

/// Ora (es. 08:30).
String formatTime(DateTime d, String localeTag) =>
    DateFormat.Hm(intlLocale(localeTag)).format(d);

/// Orario di un farmaco nel formato della lingua.
String formatDayTime(DayTime t, String localeTag) =>
    formatTime(DateTime(2000, 1, 1, t.hour, t.minute), localeTag);
