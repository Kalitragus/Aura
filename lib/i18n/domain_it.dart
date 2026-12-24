/// Italiano: lingua di base. Etichette e sinonimi vengono dai cataloghi
/// (`descriptor_catalog.dart`, `context_factors.dart`), scritti in italiano;
/// qui stanno solo le varianti per il testimone.
library;

import '../data/context_factors.dart';
import '../data/descriptor_catalog.dart';
import '../engine/seizure_classifier.dart'
    show ConfidenceLevel, ConfidenceLevelLabel, conflictLabelsIt;
import '../model/ilae.dart';
import '../model/seizure_event.dart';
import 'domain_strings.dart';

/// Etichette in terza persona per il testimone. Il catalogo è scritto in
/// prima persona ("Ero tranquillo", "Ho perso conoscenza"): qui la UI lo
/// riformula, le chiavi salvate restano le stesse. Gli aggettivi concordano
/// con "la persona" (soggetto delle domande), così il testo non presuppone il
/// genere di chi ha avuto la crisi. Le chiavi assenti usano l'etichetta del
/// catalogo, già neutra (es. "Il corpo si è irrigidito").
const Map<String, String> _witnessDescriptorLabels = {
  // Stato d'animo
  'mood_calm': 'Tranquilla',
  'mood_stressed': 'Stressata / sotto pressione',
  'mood_anxious': 'Ansiosa / agitata',
  'mood_tired': 'Molto stanca / aveva dormito poco',
  'mood_sad': 'Giù di morale',
  'mood_angry': 'Arrabbiata',
  // Farmaci
  'meds_missed_unknown': 'Non lo so',
  // Sensi / preavviso (riferiti dalla persona)
  'strange_smell': 'Un odore strano',
  'sudden_fear': 'Paura improvvisa',
  // Confusione
  'confusion_none': 'No, era lucida',
  'confusion_mild': 'Un po\' confusa ma orientata',
  'confusion_clear': 'Confusa / faticava a orientarsi',
  'confusion_memory_gap': 'Non ricorda cosa è successo',
  // Coscienza
  'fainted': 'Ha perso conoscenza / è svenuta',
  'staring_blank': 'Fissava il vuoto, assente',
  'aware_no_control':
      'Sembrava cosciente ma non controllava il corpo (da chiederle dopo)',
  'unresponsive_to_name': 'Non rispondeva se chiamata',
};
const Map<String, String> _witnessContextLabels = {
  'sleep_short': 'Ha dormito poco',
  'alcohol': 'Ha bevuto alcolici',
};

class DomainStringsIt extends DomainStrings {
  const DomainStringsIt();

  @override
  String get languageCode => 'it';

  @override
  String descriptorLabel(String key, {bool witness = false}) {
    if (witness) {
      final w = _witnessDescriptorLabels[key];
      if (w != null) return w;
    }
    return descriptorByKey[key]?.labelNatural ?? key;
  }

  @override
  String contextLabel(String key, {bool witness = false}) {
    if (witness) {
      final w = _witnessContextLabels[key];
      if (w != null) return w;
    }
    return contextFactorByKey(key)?.label ?? key;
  }

  @override
  String familyLabel(String family) => family;

  @override
  List<String> descriptorSynonyms(String key) =>
      descriptorByKey[key]?.synonyms ?? const [];

  @override
  List<String> contextSynonyms(String key) =>
      contextFactorByKey(key)?.synonyms ?? const [];

  @override
  String clinicalLabel(IlaeClass c) => c.clinicalLabel;

  @override
  String seizureDurationLabel(SeizureDuration d) => switch (d) {
        SeizureDuration.under30s => 'Meno di 30 secondi',
        SeizureDuration.from30sTo2m => '30 secondi - 2 minuti',
        SeizureDuration.from2To5m => '2-5 minuti',
        SeizureDuration.over5m => 'Oltre 5 minuti',
      };

  @override
  String confidenceLabel(ConfidenceLevel level) => level.label;

  @override
  String conflict(String code) => conflictLabelsIt[code] ?? code;

  // Regole del matcher: le stesse della prima versione di text_matcher.dart.

  @override
  List<String> get negations => const [
        'non', 'senza', 'nessun', 'nessuna', 'nessuno', 'mai', //
        'neanche', 'nemmeno', 'neppure', 'niente', 'nulla',
      ];

  @override
  List<String> get stopWords => const [
        'il', 'lo', 'la', 'i', 'gli', 'le', 'l', //
        'di', 'a', 'da', 'in', 'con', 'su', 'per', 'tra', 'fra', //
        'del', 'dello', 'della', 'dei', 'degli', 'delle', 'dell', //
        'al', 'allo', 'alla', 'ai', 'agli', 'alle', 'all', //
        'dal', 'dallo', 'dalla', 'dai', 'dagli', 'dalle', 'dall', //
        'nel', 'nello', 'nella', 'nei', 'negli', 'nelle', 'nell', //
        'sul', 'sullo', 'sulla', 'sui', 'sugli', 'sulle', 'sull', 'col', 'coi',
        'mi', 'ti', 'si', 'ci', 'vi', 'me', 'te', 'se', 'ce', 'c', 'ne', //
        'ho', 'ha', 'hai', 'hanno', 'abbiamo', 'avete', //
        'avevo', 'aveva', 'avevi', 'avevano', //
        'sono', 'sei', 'e', 'ed', 'o', 'era', 'ero', 'eri', 'erano', //
        'siamo', 'siete', 'stato', 'stata', 'stati', 'state', //
        'che', 'chi', 'cui', 'come', 'd', 'anche',
      ];

  @override
  List<String> get boundaryWords => const ['ma', 'però', 'invece'];

  @override
  List<String> get negationStoppers =>
      const ['poi', 'dopo', 'quindi', 'allora'];

  @override
  List<String> get doubtMarkers => const ['se'];
}
