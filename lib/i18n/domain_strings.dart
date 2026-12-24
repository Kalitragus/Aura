/// Testi **clinici e di dominio** per lingua: etichette dei descrittori (in
/// prima persona e per il testimone), fattori di contesto, nomi delle
/// famiglie, sinonimi per il matcher del testo libero, etichette ILAE,
/// livelli di confidenza.
///
/// Dart puro: lo usano UI, motore (matcher, racconto) e report PDF. Le chiavi
/// (descrittori, fattori, famiglie) restano stabili e in italiano: si
/// traducono solo i testi mostrati.
///
/// Regole per ogni lingua (vedi docs/RIFACIMENTO.md §7-8):
/// - glossario ILAE fisso, mai tradotto liberamente;
/// - la categoria ILAE è sempre una *proposta da confermare col medico*;
/// - farmaci con tono neutro ("dose non presa o presa in ritardo");
/// - etichette per il testimone neutre rispetto al genere quando la lingua lo
///   permette, altrimenti concordate con "la persona".
library;

import '../engine/seizure_classifier.dart' show ConfidenceLevel;
import '../model/ilae.dart';
import '../model/seizure_event.dart';
import 'domain_ar.dart';
import 'domain_en.dart';
import 'domain_es.dart';
import 'domain_fr.dart';
import 'domain_uk.dart';
import 'domain_it.dart';

abstract class DomainStrings {
  const DomainStrings();

  String get languageCode;

  /// Etichetta di un descrittore; [witness] = formulazione per il testimone.
  String descriptorLabel(String key, {bool witness = false});

  /// Etichetta di un fattore di contesto.
  String contextLabel(String key, {bool witness = false});

  /// Nome mostrato di una famiglia (chiave italiana stabile, es.
  /// "Stato d'animo", "Sonno").
  String familyLabel(String family);

  /// Espressioni quotidiane in questa lingua per il matcher.
  List<String> descriptorSynonyms(String key);
  List<String> contextSynonyms(String key);

  /// Etichetta clinica della classe ILAE (glossario fisso).
  String clinicalLabel(IlaeClass c);

  String confidenceLabel(ConfidenceLevel level);

  /// Fascia di durata indicata a memoria (la stima, non il cronometro).
  String seizureDurationLabel(SeizureDuration d);

  /// Frase per un conflitto del classificatore (codici in [ConflictCode],
  /// es. 'awareness_both', 'onset_both'). Codice sconosciuto → il codice.
  String conflict(String code);

  // ------------------------------------------------- regole del matcher
  //
  // Parole funzionali della lingua per `DescriptorMatcher`. Vanno scritte
  // come le scrive l'utente: il matcher le normalizza con le regole della
  // lingua. Il default è vuoto: una lingua senza elenchi funziona lo stesso,
  // solo senza negazioni né parole vuote.

  /// Negazioni ("non", "senza"…): poco prima di un'espressione la escludono.
  List<String> get negations => const [];

  /// Parole senza contenuto (articoli, preposizioni, ausiliari), ignorate.
  List<String> get stopWords => const [];

  /// Congiunzioni avversative ("ma"): separano le frasi.
  List<String> get boundaryWords => const [];

  /// Parole che chiudono la portata di una negazione ("poi", "dopo").
  List<String> get negationStoppers => const [];

  /// Marcatori di dubbio ("se" in "non ricordo se…"): annullano la
  /// negazione presa in prestito da un'altra espressione.
  List<String> get doubtMarkers => const [];
}

/// Lingue con testi di dominio. Finché una lingua manca si usa l'italiano.
DomainStrings domainStringsFor(String languageCode) => switch (languageCode) {
      'en' => const DomainStringsEn(),
      'uk' => const DomainStringsUk(),
      'fr' => const DomainStringsFr(),
      'es' => const DomainStringsEs(),
      'ar' => const DomainStringsAr(),
      _ => const DomainStringsIt(),
    };
