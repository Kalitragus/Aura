# Architettura di Aura

Per chi vuole leggere o modificare il codice. I vincoli per i contributi stanno in
[CONTRIBUTING.md](../CONTRIBUTING.md), le motivazioni del progetto nel
[README](../README.md).

## Architettura (il quadro d'insieme)

Il cuore **non è la UI**, è un **motore di traduzione deterministico** linguaggio → clinica.
Il flusso dati:

```
UI (descrittori selezionati)
  → SeizureEvent.descriptorKeys : Set<String>        (model/seizure_event.dart)
      → SeizureClassifier.classify(keys)             (engine/seizure_classifier.dart)
          ├─ legge le spinte pesate dei descrittori  (data/descriptor_catalog.dart)
          └─ produce ClassificationResult { primary ILAE, confidence, rationale, alternatives }
              → mostrato nella pagina proposta + nel report/PDF
```

Punti chiave da capire prima di modificare:

- **`data/descriptor_catalog.dart` è l'unico posto dove si estende il vocabolario.** Ogni
  `Descriptor` porta *hint pesati* verso le dimensioni ILAE (`onsetHint`, `awarenessHint`,
  `motorHint`) e/o un `subtypeHint`. Nessun descrittore da solo decide la classe: è la
  **media pesata** delle spinte a produrre la proposta. È l'equivalente del dizionario del
  progetto gemello **Wordsound**.

- **Filosofia non dogmatica** (ereditata da Wordsound, non violarla): il motore *propone*,
  non impone. Il sottotipo si applica solo se ha un vincitore netto (quota ≥ 0.55 **e**
  stacco dal secondo ≥ 0.15), altrimenti resta la descrizione dimensionale. La confidenza
  è mostrata a livelli (bassa/media/alta), ha un tetto a 0.9 e un solo descrittore non
  arriva mai ad "alta". Alternative sempre esposte quando il dato è ambiguo; le
  contraddizioni nella fase ictale (`conflicts`) vengono segnalate, non mediate. Un'aura
  focale prevale sui segni "in tutto il corpo" per l'esordio (→ focale con evoluzione
  bilaterale; niente assenza). A input vuoto → confidenza 0, classe ignota (degradazione
  pulita). I test in `test/seizure_classifier_test.dart` e le proprietà in
  `test/classifier_invariants_test.dart` codificano queste regole: se le cambi, aggiorna
  i test di conseguenza.

- **Stato d'animo, durata aura, confusione e farmaci sono dati clinicamente utili,
  ma non classificatori ILAE.** I descrittori con `family: "Stato d'animo"`,
  `family: "Durata aura"`, `family: "Confusione"`, `family: "Farmaci"` e
  `family: "Dosi saltate"` devono restare visibili nel diario/report perché aiutano il
  medico a leggere trigger e contesto. Non devono però forzare il tipo di crisi: il motore
  calcola la confidenza solo dai descrittori con hint clinici (`signalCount` in
  `seizure_classifier.dart`) e non propone una categoria se mancano segnali durante
  l'evento (`Corpo` o `Coscienza`).

- **`engine/` e `model/ilae.dart` sono Dart puro**: nessuna dipendenza da Flutter,
  testabili in isolamento. Tenerli così — la UI ci sta sopra, non dentro.

- **Persistenza**: `data/event_repository.dart` è un `ChangeNotifier` (istanza globale
  `eventRepository`) che salva/carica gli eventi tramite
  `services/encrypted_event_store.dart`. Il JSON degli eventi viene cifrato con AES-GCM e
  la chiave resta nel secure storage della piattaforma. Lo store migra automaticamente il
  vecchio `events_v1` in chiaro verso `events_v2_encrypted`. Viene caricato in `main()`
  prima di `runApp`. Ogni mutazione chiama `notifyListeners()` + `_persist()`.

- **UI**: `app_shell` (Oggi, Diario, Andamento, Altro) → `capture_flow_screen`, il flusso
  guidato: conferma dell'ora, domande essenziali, pausa («Per ora basta così»), domande
  facoltative, proposta. `startAtReview: true` riapre un evento completato sulla pagina
  finale; una bozza riparte dalla prima domanda senza risposta. `report_screen` genera il PDF
  via `services/report_pdf.dart`. L'eliminazione passa sempre da
  `dialogs.dart::confirmDeleteEvent` (conferma obbligatoria).

- **La durata della crisi** (`SeizureDuration`, quattro fasce) è un dato per il medico: compare
  in riepilogo, racconto, report e PDF e **non** entra nel classificatore. Se il testimone ha
  cronometrato la crisi, il cronometro prevale sulla stima.

- **Lingue**: italiano, inglese, arabo (da destra a sinistra), ucraino, francese, spagnolo. I
  testi delle schermate stanno in `lib/l10n/`; `app_it.arb` è **generato** dai frammenti in
  `lib/l10n/src/` con `tool/merge_arb.dart`: si modificano i frammenti, non il file finale. I
  testi del motore, del racconto e del report stanno in `lib/i18n/`.

## Convenzioni

- **Privacy**: i dati sono sanitari e restano **on-device**. Non introdurre chiamate di
  rete o telemetria. La cifratura a riposo è implementata nello store eventi; non
  reintrodurre storage in chiaro per eventi, note o descrittori clinici.
- **Disclaimer non violabile**: mai presentare la categoria ILAE come diagnosi; sempre
  "proposta automatica, da confermare col medico".
- **Licenza AGPL-3.0**: il codice è libero ma copyleft forte — chi lo distribuisce o lo
  offre come servizio di rete deve pubblicare il sorgente completo sotto la stessa
  licenza. I vincoli per chi contribuisce stanno in `CONTRIBUTING.md`.
- **Accessibilità**: l'utente può usare l'app in stato post-critico → target touch ampi,
  testo scalato (`TextScaler` in `main.dart`), una domanda per schermata, opzioni "salta".
