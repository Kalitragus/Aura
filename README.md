<div align="center">
  <img src="assets/icon/logo.png" width="120" alt="Aura logo" />
  <h1>Aura</h1>
  <p><em>Diario locale per crisi epilettiche e aure, pensato per registrare subito ciò che si ricorda e trasformarlo in un report utile al medico.</em></p>
</div>

---

## Perché esiste (le motivazioni)

Aura nasce da un'insoddisfazione concreta con le app di diario per l'epilessia esistenti
(es. *Epilepsy Journal*). Sono ottimi archivi e generano bei report, ma falliscono
proprio nel momento più delicato — e più clinicamente prezioso: **i minuti dopo una
crisi**, quando la persona è confusa, stanca, a volte amnesica.

Due difetti, in particolare, hanno spinto a costruire un'interfaccia diversa:

1. **La registrazione presuppone una persona lucida.** Ti mettono davanti un *form da
   compilare*, con pulsanti da premere e campi da riempire. Ma chi ha appena avuto una
   crisi non è nelle condizioni di farlo con precisione. Serviva l'opposto: una
   registrazione **assistita, contestuale e rimandabile** — cattura *dove, come, cosa
   stava succedendo* con il minimo sforzo, e permetti di completare i dettagli dopo.

2. **La tassonomia delle crisi è troppo medica.** Le app chiedono di scegliere fra
   termini clinici ("crisi focale con compromissione della coscienza", "assenza",
   "mioclonica"…) difficili da mappare su ciò che si è realmente vissuto. Serviva far
   descrivere in **linguaggio naturale** ("mi sono irrigidito", "fissavo il vuoto",
   "scatti al braccio", "morso alla lingua") e lasciare che sia il **sistema a tradurre**
   verso la categoria clinica per il medico.

> **ILAE 2017** = *International League Against Epilepsy*, edizione 2017: la
> classificazione ufficiale e più diffusa dei tipi di crisi epilettiche. Organizza ogni
> crisi per **esordio** (focale / generalizzato / non determinato), **coscienza**
> (conservata / compromessa) e **componente motoria o meno**. È il "linguaggio" che il
> neurologo riconosce, ed è la mappa verso cui Aura traduce le descrizioni in parole comuni.

Da qui i **due principi non negoziabili** dell'interfaccia:

> **1. Registrazione post-crisi assistita** — non un modulo, ma un flusso guidato: una
> domanda per schermata, pulsanti grandi, "Non ricordo / salta" ovunque (l'amnesia è un
> dato valido, non va forzato), tutto completabile in un secondo momento. Cattura in un
> tocco: l'evento esiste già, con data e ora, senza compilare nulla.
>
> **2. Tassonomia in linguaggio naturale** — l'utente parla umano, il medico legge
> clinico. La traduzione verso la classificazione **ILAE 2017** è sempre presentata come
> *proposta da confermare col medico*, **mai come diagnosi**.

## Il cuore: un traduttore linguaggio → clinica

Il pezzo centrale non è la UI, è un **motore di traduzione** deterministico (Dart puro,
nessuna rete, nessun LLM a runtime). Ogni descrizione in linguaggio naturale porta delle
*spinte pesate* verso le dimensioni ILAE (esordio, coscienza, componente motoria) e verso
un sottotipo; il motore le aggrega e propone una categoria con una **confidenza**, il
**razionale** (quali descrizioni l'hanno guidata) e le **alternative** plausibili.

La filosofia è ereditata dal progetto gemello **Wordsound**: **probabilistico, non
dogmatico**. Il sistema *propone*, non impone; quando il dato è povero degrada in modo
pulito (confidenza bassa, nessun sottotipo forzato); le alternative sono sempre esposte.
Lo stato d'animo resta un dato importante di contesto/trigger e viene riportato
nel diario per il medico; non viene però usato da solo per decidere il tipo ILAE
della crisi.

## Funzionalità

**Subito dopo la crisi**

- **Un tocco** dalla home salva data e ora. L'app dice subito che è già salvato; l'ora si può
  correggere.
- **Poche domande essenziali**, una per schermata: per la crisi sensazioni, corpo (con figure),
  coscienza e durata; per l'aura tipo, durata e confusione. «Non ricordo / salta» e «Basta
  così» sono in ogni domanda.
- **Pausa**: si può riposare, oppure fissare due parole prima che il ricordo svanisca. Il resto
  è facoltativo e si completa anche ore dopo.
- **SOS** sempre in alto, con le indicazioni di primo soccorso e i contatti.
- **Modalità testimone** per chi assiste, con cronometro.

**Nel tempo**

- **Proposta ILAE 2017** con livello di confidenza, alternative e contraddizioni da chiarire
  col medico. Non è mai una diagnosi.
- **Diario** con calendario, check-in quotidiano, **farmaci** e promemoria locali, che si accendono
  e si spengono dall'app.
- **Andamento**: episodi e dosi dei farmaci sullo stesso grafico, con le dosi delle 24 ore prima
  di ogni episodio. È un'osservazione per il medico: non spiega le crisi e non le prevede.
- **Report** leggibile ed **export PDF** per il medico, con la durata delle crisi e lo
  stesso grafico di episodi e dosi.

**Per tutti**

- Sei lingue: italiano, inglese, arabo, ucraino, francese, spagnolo. Le traduzioni **non sono
  ancora state riviste da un sanitario madrelingua**.
- Testo ingrandibile, tema chiaro e scuro, alto contrasto, pulsanti grandi.

## Installare l'app su Android

Scarica l'APK dall'ultima [release](https://github.com/Kalitragus/Aura/releases) e aprilo sul
telefono. Può servire autorizzare l'installazione da fonti esterne. È una versione
sperimentale. Se hai già Aura, installa la nuova versione **sopra** quella vecchia, senza
disinstallarla: disinstallando si perde il diario.

## Struttura del repository

```
lib/
  main.dart     # avvio, tema, lingue
  model/        # eventi, descrittori, tipi ILAE, farmaci
  data/         # catalogo dei descrittori e archivi (cifrati)
  engine/       # classificatore, racconto, andamento, ricerca nel testo (Dart puro)
  services/     # cifratura, PDF, promemoria, chiamate di emergenza
  ui/           # schermate, tema, figure
  l10n/         # testi delle schermate, sei lingue
  i18n/         # testi di motore, racconto e report, sei lingue
test/           # motore, archivi, schermate, traduzioni
docs/           # architettura e note di progetto
```

Il **catalogo dei descrittori** si estende in `data/descriptor_catalog.dart`, non altrove
(è l'equivalente del dizionario di Wordsound). Il motore (`engine/`) è puro e testabile in
isolamento, separato dalla UI.

## Come si lancia

```sh
# prerequisito: Flutter (include il Dart SDK)
flutter pub get

# tutti i test (nessun device)
flutter test

# eseguire l'app in sviluppo nel browser
flutter run -d chrome

# preview dal telefono sulla stessa Wi-Fi
flutter run -d web-server --web-hostname 0.0.0.0 --web-port 8080
#   poi dal telefono: http://<IP-del-Mac>:8080

# generare l'APK Android installabile
flutter build apk --release
#   output: build/app/outputs/flutter-apk/app-release.apk

# rigenerare icona app + favicon dopo aver cambiato il logo
dart run flutter_launcher_icons
```

## Privacy

Tutti i dati restano **sul dispositivo**: nessun server, nessuna rete, nessun account. Il
diario viene salvato localmente come payload cifrato con AES-GCM; la chiave è custodita
nel secure storage della piattaforma (Android Keystore su Android). Se l'app trova dati
di una versione precedente salvati in chiaro, li migra automaticamente al nuovo formato
cifrato.

## Stato e prossimi passi

La versione attuale è una **pre-release sperimentale**, non validata da un neurologo.

- [ ] Revisione dei testi medici e delle traduzioni da parte di sanitari madrelingua
- [ ] Prove con persone che convivono con l'epilessia e con chi le assiste
- [ ] Prove su telefoni Android diversi
- [ ] Valutare l'aggiornamento 2025 della classificazione ILAE

## Licenza

Rilasciato sotto **GNU Affero General Public License v3.0** — vedi [LICENSE](LICENSE).

Puoi usarlo, studiarlo, modificarlo e ridistribuirlo. La AGPL aggiunge una condizione
precisa: **chi distribuisce il programma o lo offre come servizio di rete deve rendere
disponibile il codice sorgente completo**, comprese le proprie modifiche, sotto la stessa
licenza. La scelta è deliberata — se qualcuno migliora Aura, quel miglioramento deve poter
tornare alle persone con epilessia, non diventare un'app chiusa a pagamento.

Distribuito **SENZA ALCUNA GARANZIA**, senza nemmeno la garanzia implicita di
commerciabilità o idoneità a un fine particolare.

I font Noto Sans inclusi hanno la loro licenza, la SIL Open Font License
([assets/fonts/OFL.txt](assets/fonts/OFL.txt)).

## Per chi contribuisce

Lo scopo del progetto è che ne nasca uno strumento migliore per chi convive con
l'epilessia. Fork e pull request sono benvenuti — vedi [CONTRIBUTING.md](CONTRIBUTING.md)
per i vincoli non negoziabili (nessuna rete, nessuna telemetria, nessun dato in chiaro,
mai una diagnosi) e [docs/ARCHITETTURA.md](docs/ARCHITETTURA.md) per l'architettura in dettaglio.

Una regola sopra le altre: **non aprire issue o pull request contenenti dati clinici
reali**, tuoi o di altri. Per segnalare un bug usa dati inventati.

## Disclaimer

Aura **non è un dispositivo medico** e **non fornisce diagnosi**. Le categorie cliniche
sono derivate automaticamente dalle descrizioni dell'utente come supporto al colloquio con
il medico. Ogni decisione clinica spetta al neurologo.
