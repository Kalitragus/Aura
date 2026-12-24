# Rifacimento Aura v2 — specifica per il team di agenti

Branch: `rifacimento`. Backup completo della v1: `../aura-backup-2026-12-22`.
I principi di `ARCHITETTURA.md` e `README.md` restano **non negoziabili**: dati solo
on-device e cifrati, nessuna rete/telemetria, mai diagnosi ("proposta automatica,
da confermare col medico"), una domanda per schermata, "Non ricordo / salta"
ovunque, target touch grandi.

## 1. Brainstorming filtrato

| Idea | Decisione | Come |
|---|---|---|
| Riconoscimento vocale | Adattata | Campo "Descrivi a parole tue": la dettatura passa dal microfono della tastiera di sistema. Niente plugin speech (può usare la rete). |
| Correzione / linguaggio naturale | Accolta (deterministica) | `DescriptorMatcher`: testo libero → descrittori suggeriti tramite `synonyms`. L'utente conferma. Niente ML. |
| ML, traduzione automatica | Esclusa | Rete / scatola nera, contro il motore deterministico. |
| "Salvataggio automatico" fattori (dormito poco…) | Accolta | Check-in mattutino + fattori di contesto sull'evento (`contextFactorCatalog`). |
| Suggerimenti in amnesia | Accolta | Modalità **testimone** (domande riformulate, cronometro) + suggerimenti "puoi chiedere a chi era con te". |
| Promemoria | Accolta | Notifiche **locali** (check-in mattutino, farmaci). |
| Temi / contrasto / testo regolabile / screen reader | Accolta | Tema chiaro/scuro/alto contrasto, slider testo, `Semantics` ovunque. |
| Gestione farmaci | Accolta | Terapia + registro assunzioni; collegata ai report. |
| Allarme emergenza | Adattata | Schermata SOS: chiama/SMS a contatti o 112 **solo su tocco**. Mai invii automatici. |
| Analisi pattern | Adattata | Descrittiva: frequenze, fasce orarie, associazioni osservate con soglia minima di dati. **Mai predizione, mai causalità.** |
| Consigli personalizzati | Esclusa | Sarebbe consiglio medico. |
| Wearable, dispositivi medici, rilevamento automatico | Rimandata | Fuori scope v2 (richiede validazione clinica e integrazioni). |
| Integrazione con altre app, community, gamification | Esclusa | Privacy / inappropriata per un diario sanitario. |

## 2. Architettura e proprietà dei file

```
lib/
  model/        (Dart puro)  seizure_event.dart, descriptor.dart, ilae.dart, care.dart   ← CONTRATTI, già scritti
  engine/       (Dart puro)  seizure_classifier.dart, text_matcher.dart, pattern_analyzer.dart
  data/         descriptor_catalog.dart, context_factors.dart, *_repository.dart
  services/     encrypted_store.dart, encrypted_event_store.dart, report_pdf.dart,
                reminder_service.dart, emergency_service.dart
  ui/           theme/, shell, schermate
```

| Agente | Possiede (scrive solo qui) |
|---|---|
| **dominio** | `lib/engine/**`, `lib/data/descriptor_catalog.dart`, `lib/data/context_factors.dart`, `test/engine_*`, `test/seizure_classifier_test.dart`, `test/classifier_invariants_test.dart` |
| **dati** | `lib/data/*_repository.dart`, `lib/services/encrypted_*.dart`, `lib/services/reminder_service.dart`, `lib/services/emergency_service.dart`, `pubspec.yaml`, `android/**`, `test/data_*`, `test/encrypted_event_store_test.dart` |
| **ui-cattura** (fase 2) | `lib/main.dart`, `lib/ui/theme/**`, `lib/ui/app_shell.dart`, `lib/ui/home_screen.dart`, `lib/ui/capture_flow_screen.dart`, `lib/ui/witness_screen.dart`, `lib/ui/sos_screen.dart`, `lib/ui/checkin_screen.dart`, `lib/ui/widgets/**` |
| **ui-cura** (fase 2) | `lib/ui/medications_screen.dart`, `lib/ui/contacts_screen.dart`, `lib/ui/patterns_screen.dart`, `lib/ui/settings_screen.dart`, `lib/ui/calendar_screen.dart`, `lib/ui/report_screen.dart`, `lib/services/report_pdf.dart`, `lib/ui/dialogs.dart` |

`lib/model/**` è dell'orchestratore: se serve un cambio, segnalarlo nel report finale invece di farlo.

## 3. Contratti API

### dominio

```dart
// lib/data/context_factors.dart
class ContextFactor { final String key; final String label; final String family; }
const List<ContextFactor> contextFactorCatalog;   // ≥ 10: sonno scarso, stress, alcol,
                                                  // febbre/malattia, ciclo mestruale, pasto saltato,
                                                  // luci lampeggianti/schermi, dose saltata ieri,
                                                  // caldo/disidratazione, cambio terapia, viaggio/fuso
ContextFactor? contextFactorByKey(String key);

// lib/engine/text_matcher.dart
class MatchSuggestion { final String descriptorKey; final double score; final String matchedTerm; }
class DescriptorMatcher {
  const DescriptorMatcher();
  List<MatchSuggestion> match(String text, {int limit = 8}); // normalizza accenti/maiuscole,
                                                            // gestisce negazioni semplici ("non ho perso coscienza")
}

// lib/engine/pattern_analyzer.dart
class PatternReport {
  final int seizureCount, auraCount;            // nel periodo
  final Map<DateTime, int> perMonth;            // chiave = primo del mese
  final Map<String, int> perDayPart;            // 'notte','mattina','pomeriggio','sera'
  final Map<int, int> perWeekday;               // 1..7
  final Duration? medianInterval;               // fra crisi consecutive
  final List<FactorAssociation> associations;   // solo se dati sufficienti
  final int missedDoseBeforeEventCount;         // eventi con dose saltata/ritardata nelle 24h prima
  final bool enoughData;                        // false → UI mostra "servono più registrazioni"
}
class FactorAssociation {
  final String factorKey;
  final double shareOnEventDays;   // quota giorni-con-evento in cui il fattore era presente
  final double shareOnOtherDays;   // quota negli altri giorni con check-in
  final int eventDays, otherDays;  // campioni (soglia minima: 5 e 5)
}
class PatternAnalyzer {
  const PatternAnalyzer();
  PatternReport analyze({required List<SeizureEvent> events, List<DailyCheckIn> checkIns = const [],
      List<DoseLog> doseLogs = const [], DateTime? from, DateTime? to});
}
```

### dati

```dart
// Tutti i repository: ChangeNotifier, istanza globale, load() all'avvio, ogni mutazione → notifyListeners + persist cifrato.
eventRepository     // esistente, invariato + update(SeizureEvent) alias di touch, quickCapture(kind, reporter)
careRepository      // medications, doseLogs, checkIns, contacts
  List<Medication> get medications; void upsertMedication(Medication); void removeMedication(String id);
  List<({Medication med, DateTime scheduledAt, DoseLog? log})> dosesFor(DateTime day);
  void logDose(String medicationId, DateTime scheduledAt, DoseStatus status);
  List<DoseLog> get doseLogs;
  List<DailyCheckIn> get checkIns; DailyCheckIn? checkInFor(DateTime day); void saveCheckIn(DailyCheckIn);
  List<EmergencyContact> get contacts; void upsertContact(EmergencyContact); void removeContact(String id);
settingsRepository  // AppSettings get settings; void update(void Function(AppSettings) change);
reminderService     // abstract ReminderService { Future<void> init(); Future<void> reschedule(AppSettings, List<Medication>); }
                    // impl locale (flutter_local_notifications) su Android, no-op su web/test
emergencyService    // Future<bool> call(String phone); Future<bool> sms(String phone, String body); — url_launcher, solo su tocco
```

Persistenza: `EncryptedJsonStore(storageKey)` generalizza lo store attuale e **condivide la stessa chiave AES** (`events_v2_key`). `EncryptedEventStore` resta compatibile (stessa chiave `events_v2_encrypted`, migrazione da `events_v1`). Nuove chiavi: `care_v1_encrypted`, `settings_v1_encrypted`.

## 4. UI (fase 2)

Navigazione a 4 schede (NavigationBar grande): **Oggi · Diario · Andamento · Altro**.

- **Oggi**: due pulsanti enormi *Crisi* / *Aura*; pulsante *Sto assistendo a una crisi* (testimone); SOS sempre raggiungibile; card check-in mattutino; card dosi di oggi; bozze da completare.
- **Flusso cattura**: passi esistenti + "Descrivi a parole tue" (testo libero → chip suggeriti dal matcher) + "Cosa c'era prima?" (fattori di contesto). Variante testimone: domande in terza persona.
- **Testimone**: cronometro grande, cosa fare/non fare (istruzioni dell'utente + default prudenti: posizione laterale, non mettere nulla in bocca, chiamare 112 se dura oltre 5 minuti), chiama contatto/112; allo stop crea evento con `endedAt` e `reporter: witness`.
- **Andamento**: grafici semplici dal `PatternReport` con frase fissa "associazioni osservate nei tuoi dati, non cause".
- **Altro**: Farmaci, Contatti & SOS, Impostazioni (tema, contrasto, testo, promemoria, privacy), Report/PDF.
- Report/PDF: aggiungere terapia, aderenza, fattori di contesto, riepilogo pattern, sempre col disclaimer.

## 5. Definizione di fatto

`flutter analyze` pulito, `flutter test` verde, nessuna dipendenza di rete nuova (eccetto `url_launcher` per chiamate/SMS avviate dall'utente), nessun dato sanitario in chiaro.

## 6. Verifica dei contenuti di salute (MedGemma locale)

Ogni contenuto di salute va fatto confermare a **MedGemma 4B in locale** (Ollama, `127.0.0.1:11434`, modello `medgemma:4b`): sinonimi e mappature ILAE, fattori di contesto, istruzioni di primo soccorso, testi di report e disclaimer. Nessun dato esce dalla macchina.
È una **seconda opinione**, non un'autorità: un modello da 4B tende ad approvare. Quindi domande mirate, disaccordi segnalati all'orchestratore e mai applicati da soli ai pesi del motore.
Esempio già emerso: MedGemma ha approvato "posizione laterale di sicurezza" senza precisare che va **dopo** la fine delle convulsioni. Durante la crisi: proteggere la testa, allontanare gli oggetti pericolosi, non trattenere la persona.

## 7. Traduzioni (TranslateGemma locale)

Ogni traduzione si fa con **TranslateGemma 4B in locale**: Ollama, modello `translategemma:4b`, script `translategemma.sh <lingua> "testo"` nello scratchpad di sessione. Nessun dato esce dalla macchina.
Prima prova: "esordio focale" è diventato "Sudden onset" e il disclaimer è diventato "Proposed diagnosis". Quindi:
- **i termini ILAE e il disclaimer NON si traducono col modello**: si usa il glossario fisso qui sotto;
- ogni testo clinico tradotto va riletto, eventualmente con MedGemma, prima di finire nell'app o nel PDF.

Francese e spagnolo hanno il loro glossario in `lib/l10n/glossary/glossary_{fr,es}.json`, con i termini delle traduzioni ufficiali ILAE:
«conscience préservée / altération de la conscience», «conciencia preservada / alteración de la conciencia», «début / inicio» focale, generalizzato, sconosciuto.

| Italiano | English (ILAE 2017) |
|---|---|
| esordio focale / generalizzato / sconosciuto | focal / generalized / unknown onset |
| coscienza conservata / compromessa | aware / impaired awareness |
| motorio / non motorio | motor / non-motor |
| tonico-clonica bilaterale (evoluzione) | focal to bilateral tonic-clonic |
| assenza | absence |
| Proposta automatica, da confermare col medico. Non è una diagnosi. | Automatically generated suggestion, to be confirmed by a physician. This is not a diagnosis. |

## 8. Localizzazione (fase 4, dopo l'integrazione)

Lingue: **italiano (base e riferimento)**, inglese `en`, arabo `ar` (RTL), ucraino `uk`, francese `fr`, spagnolo `es`.
Cinese e bengalese sono stati **tolti il 2026-12-24** su richiesta del proprietario, che ha scelto francese (Nord Africa) e spagnolo (Sud America). Chi li aveva selezionati torna alla lingua predefinita. I file restano nella storia di git (commit `efbfcf0`).
Criterio: comunità extra-UE numerose, con immigrazione recente e italiano poco diffuso (Marocco ed Egitto → arabo; Marocco, Tunisia, Algeria → francese; Perù, Ecuador e altri → spagnolo; Ucraina; l'inglese copre molte comunità africane e asiatiche). L'albanese è escluso: la comunità è numerosa ma conosce bene l'italiano.

- **Infrastruttura**: `flutter_localizations` + `gen-l10n`, `lib/l10n/app_it.arb` come template, la lingua segue il sistema con override nelle Impostazioni. RTL verificato su ogni schermata.
- **Motore**: etichette e `synonyms` dei descrittori e dei fattori per lingua (le chiavi restano invariate). `DescriptorMatcher` riceve il `languageCode`. Classificazione e pesi NON cambiano per lingua.
- **Report PDF**: lingua scelta indipendentemente dall'app (default italiano: il medico in Italia legge italiano), oppure bilingue. Lingue PDF: tutte quelle dell'app. Font Noto (Sans, Arabic) inclusi come asset: nessun font scaricato a runtime. Se una nota o il nome di un farmaco contiene lettere fuori dai font standard (arabo, cirillico, «œ»), anche il report in italiano passa ai font Noto, altrimenti quelle lettere sparirebbero.
- **Traduzione**:
  1. TranslateGemma locale con il glossario §7;
  2. termini ILAE, disclaimer e primo soccorso da glossario fisso;
  3. testi clinici riletti con MedGemma.
  I sinonimi colloquiali (es. darija marocchino vs arabo standard) sono il punto più debole.
- **Onestà verso l'utente**: le traduzioni sono automatiche e vanno riviste da madrelingua (meglio se mediatori culturali/sanitari) prima di un uso reale. Fino ad allora un avviso nell'app per le lingue diverse dall'italiano.

### 8.1 Contratto tecnico (fase 4)

**Testi della UI: gen-l10n**
- Configurazione in `l10n.yaml`. Il codice generato va in `lib/l10n/gen/`: non si modifica a mano.
- Il template `lib/l10n/app_it.arb` è **generato**: non si modifica a mano. Lo compone `tool/l10n.sh` dai frammenti `lib/l10n/src/<area>_it.arb`, uno per agente. Lo script controlla le chiavi duplicate, poi lancia `flutter gen-l10n`, con un lock perché più agenti possono lanciarlo insieme.
- Le chiavi sono in camelCase, con il prefisso dell'area o della schermata (`home…`, `capture…`, `witness…`, `sos…`, `checkin…`, `firstAid…`, `calendar…`, `patterns…`, `meds…`, `contacts…`, `settings…`, `more…`, `report…`, `common…`).
- Ogni chiave ha `@chiave.description`, che è il contesto per chi traduce. Dove serve si aggiungono `placeholders`.
- I plurali sono **ICU** (`{n, plural, =1{…} other{…}}`). Mai plurali costruiti nel codice, perché l'arabo ne ha sei forme. `fill()` e `plural()` di `widgets/plural.dart` vanno sostituiti.
- Nelle schermate si scrive `context.l10n.chiave`, da `lib/ui/l10n.dart`.
- Le traduzioni stanno in `lib/l10n/app_<lingua>.arb`. Una chiave mancante prende il testo italiano.

**Testi clinici e di dominio: `lib/i18n/`, in Dart puro**
- `DomainStrings` (`domain_strings.dart`) contiene: etichette dei descrittori in prima persona e per il testimone, fattori, nomi delle famiglie, sinonimi per il matcher, etichetta ILAE, confidenza, conflitti.
- Ogni lingua è un file `domain_<lingua>.dart`, registrato in `domainStringsFor`. Le chiavi italiane (descrittori, fattori, famiglie) **non cambiano**.
- Nelle schermate si usano `context.domain`, `context.care` (`ReportStrings`) e `context.narrative`.
- Il report PDF usa `reportStringsFor`, `domainStringsFor` e `narrativeStringsFor` con la **lingua del report**, non quella dell'app.
- Le altre lingue si aggiungono come `report_<lingua>.dart` e `narrative_<lingua>.dart` in `lib/i18n/`.

**Font**
- Noto Sans e Noto Sans Arabic in `assets/fonts/`, dichiarati nel pubspec.
- Il PDF li carica dagli asset. Il tema usa `fontFamilyFallback`. Nessun download a runtime.

### 8.2 Testi medici: protocollo rafforzato (richiesta del proprietario, 2026-12-22)

"Testo clinico" vuol dire: primo soccorso, SOS e regola dei 5 minuti, disclaimer, descrittori dei sintomi, etichette ILAE, conflitti, farmaci e dosi, racconto, frase "non cause" dell'andamento.

1. **In italiano non si riformula.** L'estrazione nelle ARB e lo spostamento delle classi conservano il testo parola per parola. Le chiavi cliniche hanno nella description "TESTO CLINICO: tradurre letteralmente, non semplificare".
2. **Bozza con TranslateGemma.** I termini del glossario §7 sono protetti da segnaposto e reinseriti dopo.
3. **Retrotraduzione** in italiano con TranslateGemma. Si confronta il significato: deriva, frase più attenuata o più allarmante, istruzione persa.
4. **Revisione con MedGemma, in inglese.** Per ogni testo clinico si danno l'originale italiano e la traduzione (o la sua retrotraduzione per ar e uk). Si chiede se sono conservati significato, urgenza, numeri e tempi (112, 5 minuti, dosi) e istruzioni di sicurezza (non mettere niente in bocca, mettere su un fianco dopo le scosse). MedGemma è una seconda opinione: i disaccordi vanno nel report, non si applicano in silenzio.
5. **Controllo automatico** (test): ogni numero presente nel testo clinico italiano (112, 5, 2, 10, 30…) deve comparire anche nella traduzione. Il disclaimer e le etichette ILAE devono coincidere col glossario.
6. **Dichiarazione.** Ogni lingua ha l'elenco dei testi clinici con lo stato (confermato, dubbio, disaccordo). Prima di un uso reale servono un madrelingua sanitario e il neurologo.

## 9. Racconto dalle scelte (aggiunto il 2026-12-22, richiesta del proprietario)

`lib/engine/event_narrator.dart` compone un breve racconto dell'evento dalle
scelte, **senza modello**, con modelli di frase. È in Dart puro e deterministico.

- Le frasi seguono l'ordine del tempo: data e ora, poi testimone, ore prima,
  stato d'animo, preavviso e sua durata, durante, durata cronometrata, dopo,
  farmaci.
- Le frasi sono neutre rispetto al genere, non contengono mai la categoria
  ILAE e non dicono "non ricordo". Sui farmaci il tono è neutro.
- Il racconto compare in tre punti:
  - nel riepilogo finale del flusso, con il tasto "Copia nelle tue parole";
  - nel diario, dove sostituisce le righe sparse;
  - nel PDF, nella sezione "Racconto degli episodi".
- Tutto il testo sta in `NarrativeStrings`. Per la **fase 4** serve una classe
  per lingua, registrata in `narrativeStringsFor`. Il PDF usa la lingua del
  report.
- I test in `test/engine_event_narrator_test.dart` controllano che ogni
  descrittore e ogni fattore abbia la sua frase, e che non compaiano parole
  di genere, parole giudicanti o termini ILAE.
- MedGemma ha giudicato fedeli le frasi
  (`scratchpad/mg-racconto/`). Ha contestato "prima irrigidito, poi scosse"
  come sequenza illogica: la segnalazione è **respinta**, perché è proprio la
  sequenza tonico-clonica. Le frasi su durata dell'aura e dosi sono state
  riscritte su sua indicazione e poi confermate.

## 10. Francese e spagnolo (2026-12-24)

- **Francese** con «vous»; **spagnolo** latinoamericano neutro con «tú». Il 112 resta 112: si presume che chi usa l'app viva in Italia o nell'UE.
- Le bozze di TranslateGemma sono servite solo da confronto. Sui testi clinici erano spesso sbagliate: «scosse» → «crises», «Proteggi la testa» → «Protégez votre tête», «Aura» → «Présence». I testi finali sono scritti e riletti a mano.
- Prima persona: «(e)» in francese, «o/a» in spagnolo. Testimone: accordo con «la personne» / «la persona».
- Lo spazio unificatore prima di «:» «;» «?» in francese è `\u00A0`.
- I sinonimi del matcher sono parlati, con varianti regionali. In francese le espressioni negative sono elencate con e senza «ne».
- Test: `test/l10n_fr_test.dart`, `test/l10n_es_test.dart` (ogni sinonimo propone la propria voce, negazioni, ILAE, disclaimer, racconto neutro).
- Serve ancora la revisione di un madrelingua sanitario: l'avviso di traduzione automatica resta nell'app.
- Revisione MedGemma (fr/es): lette tutte le 136 segnalazioni, nessun errore reale. Quasi sempre ripeteva la stessa frase o rimetteva l'italiano.

## 11. Rifacimento delle schermate in inglese, ucraino e arabo (2026-12-24)

- Le traduzioni automatiche delle schermate erano state accettate senza una rilettura completa. C'erano errori pericolosi nel primo soccorso: in ucraino «Durante le scosse» era «Durante i terremoti»; in arabo il titolo «Cosa non fare» era «Cosa fare». L'inglese conteneva frasi in spagnolo, francese e italiano.
- Ucraino e arabo sono stati riscritti per intero dall'italiano, l'inglese dal Diario in poi. I termini sono quelli del report: «напад», «аура»; «نوبة», «أورة».
- Report arabo: «episodi» comprende le aure, quindi è «نوبات أو أورات» e non solo «نوبات» (crisi).
- `test/l10n_translations_test.dart` controlla che non restino parole di altre lingue o frasi non tradotte. Non può accorgersi di un significato sbagliato: serve sempre una rilettura.
- MedGemma da sola non basta come controllo: sui testi brevi dà molti falsi allarmi.
- Revisione MedGemma (en/uk/ar) su 1.331 testi: 650 OK, 343 segnalazioni, 338 senza risposta leggibile. Di 343 segnalazioni, 247 riproponevano la stessa frase o l'italiano; le altre 96 sono state lette una per una. Una sola fondata: in inglese «Do not hold back their movements» è diventata «Do not restrain their movements».
- Ritraduzione in italiano con TranslateGemma di primo soccorso, SOS e report (ar, uk, fr, es; 620 testi): nessuna istruzione di sicurezza rovesciata. Le differenze sospette sono state confrontate col testo originale: erano errori del modello, tranne «Orari» dei farmaci in arabo, ora «أوقات الجرعات» (orari delle dosi) invece di «المواعيد» (anche «appuntamenti»).
- PDF: in arabo colonne e titolo partono da destra; le note in arabo dentro gli altri report usano il font arabo come base (come ripiego le lettere uscivano staccate); in inglese la data ha il mese in lettere (`4 Dec 2026`), perché 12/4/2026 è ambiguo.

## 12. Nuovo aspetto: «Tre domande, poi riposa» (2026-12-24)

- Direzione A scelta dal proprietario, con le figure della B come risposte per il corpo. Critica e tavole in `.impeccable/critique/`.
- Un tocco registra l'orario e l'app dice subito che è già salvato. Seguono poche domande essenziali (crisi: sensi, corpo, coscienza, durata; aura: tipo, durata, confusione), poi la pausa «Per ora basta così». Il resto è facoltativo e si riprende dal Diario.
- «Basta così» è in ogni domanda. L'ora si corregge con 5/15/30 minuti fa, un'ora fa o giorno e ora.
- **Durata della crisi**: quattro fasce (`SeizureDuration`), mostrate in riepilogo, racconto, report e PDF. Il cronometro del testimone prevale sulla stima. La durata non entra nel classificatore ILAE. L'aura aveva già le sue fasce.
- La proposta ILAE compare solo dopo le domande facoltative o riaprendo dal Diario; testo e disclaimer invariati.
- Figure vettoriali nel codice (`lib/ui/widgets/pictogram.dart`), con i colori del tema. MedGemma, senza testo accanto, non ne riconosce alcune (scatto, irrigidito poi scosse, sensi, dosi): la figura non sostituisce mai il testo.
- SOS è nella barra in alto. I pulsanti usano il Noto Sans incluso, non più Roboto dalla rete.
- Verifiche: `flutter analyze` pulito, 272 test (anche 360×640 con testo a 1,8 in sei lingue), foto dal browser in chiaro, scuro, testo al 160% e arabo. Non ancora provato su un telefono Android.

## 13. Episodi e dosi sullo stesso grafico (2026-12-24)

- `lib/engine/therapy_timeline.dart` unisce episodi e dosi per giorno (per settimana oltre 45 giorni). La linea conta le dosi non prese o in ritardo. **Non è mai una probabilità di crisi**: una linea bassa potrebbe rassicurare a torto, una alta spaventare o spingere a recuperare una dose senza chiedere al medico.
- Una dose prevista ma non segnata è «non indicata»: resta in grigio, non alza la linea e la interrompe.
- Il grafico compare dal primo episodio, in Andamento, Report e PDF; gli altri grafici da tre.
- Orari dei farmaci nel tempo (`Medication.periods`): lo storico parte dal giorno in cui si aggiunge il farmaco e un cambio di orari vale da quel giorno in poi. Per i farmaci già salvati l'inizio si ricava dall'id.
- Gli interruttori dei promemoria sono anche in Farmaci e in fondo al check-in. Il testo delle notifiche è ancora solo in italiano.
- Arabo e ucraino ritradotti con TranslateGemma: «Dosi nelle 24 ore prima» suonava come un'istruzione («dosi da prendere»), ora è «dosi registrate nelle 24 ore che hanno preceduto». Nel PDF arabo le date del grafico erano invertite: visto solo guardando la pagina, i test non se ne accorgono.
- Da fare: dose diversa per ogni orario (mattina e sera).
