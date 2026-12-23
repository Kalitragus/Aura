/// Fattori di contesto: circostanze presenti nelle ore o nel giorno prima di
/// un evento (o segnate nel check-in mattutino).
///
/// Sono un dato **descrittivo**: aiutano il medico a leggere il diario, ma
/// non sono cause e non entrano mai nella classificazione ILAE. Le etichette
/// sono neutre e descrittive (es. "dose non presa o presa in ritardo").
///
/// Dart puro: nessuna dipendenza da Flutter. Le chiavi sono stabili e salvate
/// negli eventi e nei check-in cifrati: non rinominarle.
library;

class ContextFactor {
  /// Chiave stabile, non localizzata (es. 'sleep_short').
  final String key;

  /// Etichetta mostrata all'utente, in linguaggio quotidiano.
  final String label;

  /// Raggruppamento per la UI (Sonno, Emozioni, Salute, ...).
  final String family;

  /// Espressioni quotidiane (minuscole, accenti facoltativi) che il matcher
  /// del testo libero riconduce a questo fattore. Solo suggerimenti.
  final List<String> synonyms;

  const ContextFactor({
    required this.key,
    required this.label,
    required this.family,
    this.synonyms = const [],
  });
}

const List<ContextFactor> contextFactorCatalog = [
  // ------------------------------------------------------------------ SONNO
  ContextFactor(
    key: 'sleep_short',
    label: 'Ho dormito poco',
    family: 'Sonno',
    synonyms: [
      'dormito poco',
      'dormito male',
      'poche ore di sonno',
      'poco sonno',
      'non ho dormito',
      'notte in bianco',
      'notte insonne',
      'insonnia',
      'sveglio tutta la notte',
      'sveglia tutta la notte',
    ],
  ),
  ContextFactor(
    key: 'sleep_irregular',
    label: 'Orari di sonno diversi dal solito',
    family: 'Sonno',
    synonyms: [
      'andato a letto tardi',
      'andata a letto tardi',
      'fatto tardi',
      'svegliato presto',
      'svegliata presto',
      'turno di notte',
      'orari diversi',
      'orari sballati',
    ],
  ),

  // --------------------------------------------------------------- EMOZIONI
  ContextFactor(
    key: 'stress',
    label: 'Giornata stressante',
    family: 'Emozioni',
    synonyms: [
      'stress',
      'stressato',
      'stressata',
      'stressante',
      'sotto pressione',
      'giornata pesante',
      'scadenza',
      'scadenze',
      'esame',
      'preoccupazioni',
    ],
  ),
  ContextFactor(
    key: 'strong_emotion',
    label: 'Emozione forte (bella o brutta)',
    family: 'Emozioni',
    synonyms: [
      'emozione forte',
      'emozionato',
      'emozionata',
      'litigio',
      'litigato',
      'brutta notizia',
      'bella notizia',
      'spavento',
      'lutto',
      'pianto',
    ],
  ),

  // ----------------------------------------------------------------- SALUTE
  ContextFactor(
    key: 'fever_illness',
    label: 'Febbre o malattia',
    family: 'Salute',
    synonyms: [
      'febbre',
      'influenza',
      'raffreddore',
      'malato',
      'malata',
      'malattia',
      'infezione',
      'mal di gola',
      'vomito',
      'diarrea',
      'tosse',
    ],
  ),
  ContextFactor(
    key: 'menstrual',
    label: 'Ciclo mestruale',
    family: 'Salute',
    synonyms: [
      'ciclo',
      'ciclo mestruale',
      'mestruazioni',
      'mestruo',
      'premestruale',
    ],
  ),
  ContextFactor(
    key: 'intense_exercise',
    label: 'Sforzo fisico intenso',
    family: 'Salute',
    synonyms: [
      'sforzo fisico',
      'allenamento',
      'palestra',
      'corsa',
      'partita',
      'fatica fisica',
    ],
  ),

  // ---------------------------------------------------------- ALIMENTAZIONE
  ContextFactor(
    key: 'missed_meal',
    label: 'Pasto saltato o digiuno',
    family: 'Alimentazione',
    synonyms: [
      'saltato il pranzo',
      'saltato la cena',
      'saltato la colazione',
      'saltato pasto',
      'saltato un pasto',
      'digiuno',
      'non ho mangiato',
      'mangiato poco',
      'stomaco vuoto',
      'senza mangiare',
    ],
  ),
  ContextFactor(
    key: 'alcohol',
    label: 'Ho bevuto alcolici',
    family: 'Alimentazione',
    synonyms: [
      'alcol',
      'alcool',
      'alcolici',
      'bevuto alcolici',
      'birra',
      'birre',
      'vino',
      'aperitivo',
      'spritz',
      'cocktail',
      'ubriaco',
      'ubriaca',
    ],
  ),
  ContextFactor(
    key: 'heat_dehydration',
    label: 'Caldo o poca acqua',
    family: 'Alimentazione',
    synonyms: [
      'caldo',
      'afa',
      'colpo di calore',
      'troppo sole',
      'sotto il sole',
      'bevuto poca acqua',
      'poca acqua',
      'disidratato',
      'disidratata',
      'sudato tanto',
    ],
  ),

  // --------------------------------------------------------------- AMBIENTE
  ContextFactor(
    key: 'flashing_lights',
    label: 'Luci lampeggianti o schermi',
    family: 'Ambiente',
    synonyms: [
      'luci lampeggianti',
      'luci intermittenti',
      'luce intermittente',
      'luci stroboscopiche',
      'strobo',
      'discoteca',
      'videogiochi',
      'videogioco',
      'schermo',
      'schermi',
      'televisione',
      'riflessi di luce',
    ],
  ),
  ContextFactor(
    key: 'travel_jetlag',
    label: 'Viaggio o cambio di fuso',
    family: 'Ambiente',
    synonyms: [
      'viaggio',
      'viaggiato',
      'fuso orario',
      'jet lag',
      'jetlag',
      'volo',
      'aereo',
      'trasferta',
    ],
  ),

  // ---------------------------------------------------------------- TERAPIA
  ContextFactor(
    key: 'dose_missed_recent',
    label: 'Dose non presa o presa in ritardo (ieri)',
    family: 'Terapia',
    synonyms: [
      'dimenticato la pastiglia',
      'dimenticato la dose',
      'dimenticato le medicine',
      'dimenticato il farmaco',
      'saltato la dose',
      'saltato una dose',
      'saltato la terapia',
      'dose in ritardo',
      'pastiglia in ritardo',
      'preso in ritardo',
      'presa in ritardo',
    ],
  ),
  ContextFactor(
    key: 'therapy_change',
    label: 'Cambio di terapia o di dosaggio',
    family: 'Terapia',
    synonyms: [
      'cambio terapia',
      'cambiato terapia',
      'cambiato la terapia',
      'cambiato dosaggio',
      'cambiato il dosaggio',
      'cambiato la dose',
      'nuovo farmaco',
      'farmaco nuovo',
      'nuova medicina',
      'ridotto la dose',
      'aumentato la dose',
      'cambiato marca',
    ],
  ),
];

final Map<String, ContextFactor> _contextFactorIndex = {
  for (final f in contextFactorCatalog) f.key: f,
};

/// Lookup per chiave; null se la chiave non esiste (es. dato di una versione
/// futura): la UI deve degradare mostrando la chiave grezza o nulla.
ContextFactor? contextFactorByKey(String key) => _contextFactorIndex[key];
