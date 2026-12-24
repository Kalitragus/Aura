/// Testi del racconto dalle scelte (`EventNarrator`), per lingua. Dart puro.
library;

import '../model/seizure_event.dart';
import 'narrative_ar.dart';
import 'narrative_en.dart';
import 'narrative_es.dart';
import 'narrative_fr.dart';
import 'narrative_uk.dart';
import 'narrative_it.dart';

/// Testi di una lingua. Per aggiungere una lingua basta implementarla.
abstract class NarrativeStrings {
  const NarrativeStrings();

  /// "Crisi di martedì 22 dicembre 2026, ore 14:30 circa."
  String opening(EventKind kind, DateTime at);

  String get witnessNote;
  String get noDetails;

  /// "Stato d'animo prima: ...", lista di sintagmi nominali.
  String mood(List<String> items);

  /// "Nelle ore prima: ..."
  String context(List<String> items);

  /// Preavviso/aura: "ho notato ..." oppure "ha riferito ...".
  String aura(List<String> items, Reporter reporter);
  String auraDuration(String key);

  /// "Durante la crisi ..." con proposizioni complete.
  String ictal(EventKind kind, List<String> clauses);

  /// "È durata circa ..."
  String duration(EventKind kind, Duration d);

  /// Durata indicata a memoria, a fasce: "La crisi è durata tra ..."
  String seizureDuration(SeizureDuration d);

  /// "Dopo ..."
  String after(List<String> clauses);

  /// Farmaci: `when` è la chiave `meds_*`, `count` la chiave `missed_doses_*`.
  String? medications(String? when, String? count);

  /// Sintagma per descrittore (aura, umore) o proposizione (corpo, coscienza,
  /// dopo). Null = la chiave non entra nel racconto.
  String? phrase(String key, Reporter reporter);

  /// Sintagma per un fattore di contesto.
  String? contextPhrase(String key);

  /// "a, b e c".
  String joinList(List<String> items);
}

/// Testi del racconto per lingua: le altre lingue si aggiungono qui come
/// `narrative_<lingua>.dart`; finché mancano si usa l'italiano.
NarrativeStrings narrativeStringsFor(String languageCode) =>
    switch (languageCode) {
      'en' => const NarrativeStringsEn(),
      'uk' => const NarrativeStringsUk(),
      'fr' => const NarrativeStringsFr(),
      'es' => const NarrativeStringsEs(),
      'ar' => const NarrativeStringsAr(),
      _ => const NarrativeStringsIt(),
    };
