import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_it.dart';
import 'app_localizations_uk.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('it'),
    Locale('uk')
  ];

  /// Etichetta breve della scheda principale in basso (registrare un evento, check-in, farmaci).
  ///
  /// In it, this message translates to:
  /// **'Oggi'**
  String get shellTabToday;

  /// Suggerimento/etichetta per lo screen reader della scheda Oggi.
  ///
  /// In it, this message translates to:
  /// **'Oggi: registra un evento, check-in e farmaci'**
  String get shellTabTodayTooltip;

  /// Etichetta breve della scheda Diario (calendario degli eventi).
  ///
  /// In it, this message translates to:
  /// **'Diario'**
  String get shellTabDiary;

  /// Suggerimento/etichetta per lo screen reader della scheda Diario.
  ///
  /// In it, this message translates to:
  /// **'Diario: tutti gli eventi nel calendario'**
  String get shellTabDiaryTooltip;

  /// Etichetta breve della scheda con il riepilogo dei dati nel tempo.
  ///
  /// In it, this message translates to:
  /// **'Andamento'**
  String get shellTabPatterns;

  /// Suggerimento/etichetta per lo screen reader della scheda Andamento.
  ///
  /// In it, this message translates to:
  /// **'Andamento: riepilogo dei tuoi dati'**
  String get shellTabPatternsTooltip;

  /// Etichetta breve della scheda con le altre funzioni.
  ///
  /// In it, this message translates to:
  /// **'Altro'**
  String get shellTabMore;

  /// Suggerimento/etichetta per lo screen reader della scheda Altro.
  ///
  /// In it, this message translates to:
  /// **'Altro: farmaci, contatti, impostazioni, report'**
  String get shellTabMoreTooltip;

  /// Testo del pulsante di emergenza sempre visibile. Di solito resta 'SOS' in tutte le lingue.
  ///
  /// In it, this message translates to:
  /// **'SOS'**
  String get sosButtonLabel;

  /// Suggerimento del pulsante SOS. Apre solo la pagina SOS: nessuna chiamata parte da sola.
  ///
  /// In it, this message translates to:
  /// **'SOS: chiama aiuto o i tuoi contatti'**
  String get sosButtonTooltip;

  /// Titolo della sezione con le istruzioni di emergenza scritte dall'utente col suo medico.
  ///
  /// In it, this message translates to:
  /// **'Indicazioni personali'**
  String get firstAidPersonalTitle;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Titolo della lista di primo soccorso per chi assiste a una crisi convulsiva.
  ///
  /// In it, this message translates to:
  /// **'Cosa fare'**
  String get firstAidDoTitle;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Primo soccorso, cosa fare (1/6). Rivolto a chi assiste, non sanitario.
  ///
  /// In it, this message translates to:
  /// **'Resta con la persona e guarda l\'ora.'**
  String get firstAidDo1;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Primo soccorso, cosa fare (2/6).
  ///
  /// In it, this message translates to:
  /// **'Proteggi la testa con qualcosa di morbido.'**
  String get firstAidDo2;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Primo soccorso, cosa fare (3/6).
  ///
  /// In it, this message translates to:
  /// **'Allontana gli oggetti duri o taglienti. Allenta ciò che stringe al collo.'**
  String get firstAidDo3;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Primo soccorso, cosa fare (4/6). 'spostarla' = spostare la persona.
  ///
  /// In it, this message translates to:
  /// **'Durante le scosse non spostarla, a meno che non sia in pericolo (strada, acqua, fuoco, scale).'**
  String get firstAidDo4;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Primo soccorso, cosa fare (5/6). La posizione laterale di sicurezza va DOPO la fine delle scosse: non cambiare l'ordine.
  ///
  /// In it, this message translates to:
  /// **'Solo quando le scosse sono finite: girala su un fianco (posizione laterale di sicurezza).'**
  String get firstAidDo5;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Primo soccorso, cosa fare (6/6). Il femminile concorda con 'la persona'.
  ///
  /// In it, this message translates to:
  /// **'Resta finché non è di nuovo sveglia e orientata. Parlale con calma e controlla se si è ferita.'**
  String get firstAidDo6;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Titolo della lista di cose da non fare durante una crisi.
  ///
  /// In it, this message translates to:
  /// **'Cosa non fare'**
  String get firstAidDontTitle;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Primo soccorso, cosa non fare (1/3).
  ///
  /// In it, this message translates to:
  /// **'Non trattenere i movimenti.'**
  String get firstAidDont1;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Primo soccorso, cosa non fare (2/3). L'eccezione del farmaco di emergenza va mantenuta intera.
  ///
  /// In it, this message translates to:
  /// **'Non mettere nulla in bocca: né dita, né oggetti, né acqua o cibo. Unica eccezione: il farmaco di emergenza prescritto dal medico, se è scritto nelle indicazioni personali e sai come darlo.'**
  String get firstAidDont2;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Primo soccorso, cosa non fare (3/3).
  ///
  /// In it, this message translates to:
  /// **'Non dare da bere o da mangiare finché non è del tutto sveglia.'**
  String get firstAidDont3;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Titolo della lista dei casi in cui chiamare il numero di emergenza. 112 è il numero unico europeo: non cambiarlo.
  ///
  /// In it, this message translates to:
  /// **'Quando chiamare il 112'**
  String get firstAidCall112Title;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Quando chiamare il 112 (1/4): regola dei 5 minuti. Frase completa, non il seguito del titolo.
  ///
  /// In it, this message translates to:
  /// **'La crisi dura più di 5 minuti.'**
  String get firstAidCall1;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Quando chiamare il 112 (2/4).
  ///
  /// In it, this message translates to:
  /// **'Una crisi segue l\'altra senza che la persona si riprenda in mezzo.'**
  String get firstAidCall2;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Quando chiamare il 112 (3/4).
  ///
  /// In it, this message translates to:
  /// **'Respira con difficoltà o non si risveglia dopo la crisi.'**
  String get firstAidCall3;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Quando chiamare il 112 (4/4).
  ///
  /// In it, this message translates to:
  /// **'Si è ferita, la crisi è avvenuta in acqua, o la persona è incinta.'**
  String get firstAidCall4;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Testo breve da mostrare a chi soccorre quando l'utente non ha scritto indicazioni personali (pagina SOS).
  ///
  /// In it, this message translates to:
  /// **'Questa persona ha l\'epilessia. Se ha una crisi: proteggi la testa, non trattenerla, non metterle nulla in bocca; quando le scosse finiscono, girala su un fianco. Chiama il 112 se la crisi dura più di 5 minuti.'**
  String get firstAidRescuerFallback;

  /// Titolo della pagina di emergenza.
  ///
  /// In it, this message translates to:
  /// **'SOS'**
  String get sosTitle;

  /// Rassicura che nessuna chiamata o messaggio parte automaticamente.
  ///
  /// In it, this message translates to:
  /// **'Niente parte da solo: scegli tu chi chiamare.'**
  String get sosIntro;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Pulsante grande per chiamare il numero di emergenza 112 (non cambiare il numero).
  ///
  /// In it, this message translates to:
  /// **'Chiama il 112'**
  String get sosCall112;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Messaggio se l'app non riesce ad aprire il telefono per chiamare il 112.
  ///
  /// In it, this message translates to:
  /// **'Non riesco ad aprire il telefono. Chiama il 112 da un altro telefono.'**
  String get sosCall112Failed;

  /// Titolo della sezione da mostrare alla persona che presta soccorso.
  ///
  /// In it, this message translates to:
  /// **'Per chi ti soccorre'**
  String get sosRescuerHeading;

  /// Invito a mostrare la pagina a chi presta soccorso.
  ///
  /// In it, this message translates to:
  /// **'Puoi mostrare questa pagina a chi è con te.'**
  String get sosRescuerIntro;

  /// Titolo quando l'utente non ha ancora contatti di emergenza.
  ///
  /// In it, this message translates to:
  /// **'Nessun contatto di emergenza'**
  String get sosNoContactsTitle;

  /// Invito ad aggiungere un contatto di emergenza.
  ///
  /// In it, this message translates to:
  /// **'Aggiungi una persona da chiamare o avvisare con un tocco.'**
  String get sosNoContactsBody;

  /// Pulsante che apre la gestione dei contatti di emergenza.
  ///
  /// In it, this message translates to:
  /// **'Aggiungi un contatto'**
  String get sosAddContact;

  /// Titolo della lista dei contatti di emergenza.
  ///
  /// In it, this message translates to:
  /// **'I tuoi contatti'**
  String get sosContactsTitle;

  /// Nome del contatto seguito dalla relazione (es. 'Ada · sorella'). Adattare solo separatore e ordine.
  ///
  /// In it, this message translates to:
  /// **'{name} · {relation}'**
  String sosContactNameRelation(String name, String relation);

  /// Pulsante breve per chiamare un contatto di emergenza.
  ///
  /// In it, this message translates to:
  /// **'Chiama'**
  String get sosCallContact;

  /// Etichetta per lo screen reader del pulsante Chiama di un contatto.
  ///
  /// In it, this message translates to:
  /// **'Chiama {name}'**
  String sosCallContactSemantic(String name);

  /// Messaggio se l'app non riesce ad aprire il telefono per chiamare un contatto.
  ///
  /// In it, this message translates to:
  /// **'Non riesco ad aprire il telefono per {name}.'**
  String sosCallContactFailed(String name);

  /// Pulsante breve per scrivere un SMS a un contatto.
  ///
  /// In it, this message translates to:
  /// **'SMS'**
  String get sosSms;

  /// Etichetta per lo screen reader del pulsante SMS: l'app prepara il messaggio, l'utente lo invia.
  ///
  /// In it, this message translates to:
  /// **'Scrivi un SMS a {name}: lo invii tu'**
  String sosSmsSemantic(String name);

  /// Messaggio se l'app non riesce ad aprire l'app dei messaggi.
  ///
  /// In it, this message translates to:
  /// **'Non riesco ad aprire i messaggi per {name}.'**
  String sosSmsFailed(String name);

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Testo dell'SMS di aiuto precompilato, inviato dall'utente a un contatto di emergenza. 'Aura' è il nome dell'app: non tradurlo.
  ///
  /// In it, this message translates to:
  /// **'Ho bisogno di aiuto. Puoi chiamarmi o raggiungermi? (messaggio da Aura)'**
  String get sosSmsBody;

  /// Titolo del testo generico per chi soccorre, quando l'utente non ha scritto indicazioni personali.
  ///
  /// In it, this message translates to:
  /// **'Indicazioni generali'**
  String get sosGeneralInstructionsTitle;

  /// Titolo delle istruzioni di emergenza scritte dall'utente.
  ///
  /// In it, this message translates to:
  /// **'Indicazioni personali'**
  String get sosPersonalInstructionsTitle;

  /// Pulsante che apre le impostazioni per scrivere le indicazioni personali di emergenza.
  ///
  /// In it, this message translates to:
  /// **'Scrivi le tue indicazioni'**
  String get sosWriteInstructions;

  /// Titolo della pagina del check-in mattutino con il nome del passo corrente.
  ///
  /// In it, this message translates to:
  /// **'Check-in · {step}'**
  String checkinTitle(String step);

  /// Etichetta per lo screen reader della barra di avanzamento del check-in.
  ///
  /// In it, this message translates to:
  /// **'{total, plural, =1{Domanda {n} di 1} other{Domanda {n} di {total}}}'**
  String checkinProgress(int n, int total);

  /// Nome del passo del check-in sulla qualità del sonno.
  ///
  /// In it, this message translates to:
  /// **'Sonno'**
  String get checkinStepSleep;

  /// Domanda del check-in sulla qualità del sonno.
  ///
  /// In it, this message translates to:
  /// **'Com\'è andato il sonno stanotte?'**
  String get checkinQuestionSleep;

  /// Nome del passo del check-in sulle ore dormite.
  ///
  /// In it, this message translates to:
  /// **'Ore di sonno'**
  String get checkinStepHours;

  /// Domanda del check-in sulle ore dormite.
  ///
  /// In it, this message translates to:
  /// **'Quante ore hai dormito, più o meno?'**
  String get checkinQuestionHours;

  /// Nome del passo del check-in sulle circostanze del giorno (stress, alcol, ecc.).
  ///
  /// In it, this message translates to:
  /// **'Circostanze'**
  String get checkinStepCircumstances;

  /// Domanda del check-in sulle circostanze.
  ///
  /// In it, this message translates to:
  /// **'C\'è qualcosa da segnare per oggi o ieri sera?'**
  String get checkinQuestionCircumstances;

  /// Nome del passo del check-in con la nota libera.
  ///
  /// In it, this message translates to:
  /// **'Nota'**
  String get checkinStepNote;

  /// Domanda del check-in sulla nota libera.
  ///
  /// In it, this message translates to:
  /// **'Vuoi aggiungere una nota?'**
  String get checkinQuestionNote;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Le circostanze sono associazioni, non cause: mantenere la distinzione.
  ///
  /// In it, this message translates to:
  /// **'Sono circostanze da riferire al medico, non per forza cause. Puoi anche saltare.'**
  String get checkinCircumstancesHelper;

  /// Rassicurazione sotto le domande del check-in.
  ///
  /// In it, this message translates to:
  /// **'Puoi anche saltare.'**
  String get checkinSkipHelper;

  /// Pulsante che salva il check-in all'ultimo passo.
  ///
  /// In it, this message translates to:
  /// **'Salva il check-in'**
  String get checkinSave;

  /// Pulsante per passare alla domanda successiva del check-in.
  ///
  /// In it, this message translates to:
  /// **'Avanti'**
  String get checkinNext;

  /// Pulsante per tornare alla domanda precedente del check-in.
  ///
  /// In it, this message translates to:
  /// **'Indietro'**
  String get checkinBack;

  /// Pulsante per saltare una domanda del check-in.
  ///
  /// In it, this message translates to:
  /// **'Non so / salta'**
  String get checkinSkip;

  /// Pulsante per saltare l'ultima domanda e salvare il check-in.
  ///
  /// In it, this message translates to:
  /// **'Salta e salva'**
  String get checkinSkipAndSave;

  /// Conferma breve dopo il salvataggio del check-in.
  ///
  /// In it, this message translates to:
  /// **'Check-in salvato.'**
  String get checkinSaved;

  /// Qualità del sonno, livello 1 di 5 (il peggiore). Aggettivo riferito a 'sonno'.
  ///
  /// In it, this message translates to:
  /// **'Pessimo'**
  String get checkinQualityTerrible;

  /// Qualità del sonno, livello 2 di 5.
  ///
  /// In it, this message translates to:
  /// **'Scarso'**
  String get checkinQualityPoor;

  /// Qualità del sonno, livello 3 di 5.
  ///
  /// In it, this message translates to:
  /// **'Così così'**
  String get checkinQualitySoSo;

  /// Qualità del sonno, livello 4 di 5.
  ///
  /// In it, this message translates to:
  /// **'Buono'**
  String get checkinQualityGood;

  /// Qualità del sonno, livello 5 di 5 (il migliore).
  ///
  /// In it, this message translates to:
  /// **'Ottimo'**
  String get checkinQualityExcellent;

  /// Scelta delle ore di sonno: quattro ore o meno.
  ///
  /// In it, this message translates to:
  /// **'4 o meno'**
  String get checkinHoursFourOrLess;

  /// Scelta delle ore di sonno: dieci ore o più.
  ///
  /// In it, this message translates to:
  /// **'10 o più'**
  String get checkinHoursTenOrMore;

  /// Etichetta del campo di testo della nota del check-in.
  ///
  /// In it, this message translates to:
  /// **'Nota (facoltativa)'**
  String get checkinNoteLabel;

  /// Suggerimento: si può dettare invece di scrivere.
  ///
  /// In it, this message translates to:
  /// **'Puoi dettare col microfono della tastiera.'**
  String get checkinDictateHelper;

  /// Titolo della scheda principale. 'Aura' è il nome dell'app: non tradurlo.
  ///
  /// In it, this message translates to:
  /// **'Aura · Oggi'**
  String get homeTitle;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Pulsante principale per registrare una crisi epilettica appena avvenuta (prima persona).
  ///
  /// In it, this message translates to:
  /// **'Ho avuto una crisi'**
  String get homeSeizureButton;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Pulsante per registrare un'aura epilettica (prima persona). 'Aura' qui è il termine clinico.
  ///
  /// In it, this message translates to:
  /// **'Ho avuto un\'aura'**
  String get homeAuraButton;

  /// Spiega che un tocco salva l'orario e il resto si può fare dopo.
  ///
  /// In it, this message translates to:
  /// **'Un tocco registra l\'orario. I dettagli puoi aggiungerli dopo.'**
  String get homeCaptureHint;

  /// Suggerimento per lo screen reader dei pulsanti di registrazione.
  ///
  /// In it, this message translates to:
  /// **'Registra subito l\'orario e apre le domande'**
  String get homeCaptureSemanticHint;

  /// Pulsante per chi sta assistendo a una crisi di un'altra persona: apre cronometro e primo soccorso.
  ///
  /// In it, this message translates to:
  /// **'Sto assistendo a una crisi'**
  String get homeWitnessButton;

  /// Avviso gentile: una parte dei dati non si è potuta leggere ma non è stata cancellata.
  ///
  /// In it, this message translates to:
  /// **'Alcuni dati salvati non sono leggibili e sono stati conservati a parte.'**
  String get homeUnreadableData;

  /// Pulsante per chiudere l'avviso sui dati non leggibili.
  ///
  /// In it, this message translates to:
  /// **'Ho capito'**
  String get homeUnreadableDismiss;

  /// Titolo della scheda con le registrazioni iniziate e non finite.
  ///
  /// In it, this message translates to:
  /// **'{n, plural, =1{1 registrazione da completare} other{{n} registrazioni da completare}}'**
  String homeDraftsTitle(int n);

  /// Invito gentile a completare le bozze senza fretta.
  ///
  /// In it, this message translates to:
  /// **'Quando te la senti. Anche solo l\'orario è già utile.'**
  String get homeDraftsBody;

  /// Titolo della scheda check-in quando non è ancora stato fatto.
  ///
  /// In it, this message translates to:
  /// **'Check-in di oggi: da fare'**
  String get homeCheckinTodo;

  /// Titolo della scheda check-in quando è stato fatto.
  ///
  /// In it, this message translates to:
  /// **'Check-in di oggi: fatto'**
  String get homeCheckinDone;

  /// Invito a fare il check-in sul sonno.
  ///
  /// In it, this message translates to:
  /// **'Com\'è andata la notte? Un minuto, e puoi saltare quello che non sai.'**
  String get homeCheckinPrompt;

  /// Pulsante che apre il check-in.
  ///
  /// In it, this message translates to:
  /// **'Fai il check-in'**
  String get homeCheckinStart;

  /// Pulsante che riapre il check-in già fatto.
  ///
  /// In it, this message translates to:
  /// **'Modifica il check-in'**
  String get homeCheckinEdit;

  /// Riga del riepilogo del check-in con la qualità del sonno.
  ///
  /// In it, this message translates to:
  /// **'Sonno: {quality}'**
  String homeCheckinSleep(String quality);

  /// Riga del riepilogo del check-in con le ore dormite (numero intero, le scelte vanno da 4 a 10).
  ///
  /// In it, this message translates to:
  /// **'{hours, plural, =1{Ore di sonno: circa 1} other{Ore di sonno: circa {hours}}}'**
  String homeCheckinHours(int hours);

  /// Riga del riepilogo del check-in con il numero di circostanze segnate.
  ///
  /// In it, this message translates to:
  /// **'{n, plural, =1{1 circostanza segnata} other{{n} circostanze segnate}}'**
  String homeCheckinFactors(int n);

  /// Riepilogo del check-in quando tutte le domande sono state saltate.
  ///
  /// In it, this message translates to:
  /// **'Registrato.'**
  String get homeCheckinRecorded;

  /// Titolo della scheda con le dosi previste oggi.
  ///
  /// In it, this message translates to:
  /// **'Farmaci di oggi'**
  String get homeDosesTitle;

  /// Testo quando non ci sono dosi previste.
  ///
  /// In it, this message translates to:
  /// **'Nessuna dose prevista oggi. Se vuoi, puoi inserire la terapia e i suoi orari.'**
  String get homeDosesNone;

  /// Pulsante che apre la gestione dei farmaci.
  ///
  /// In it, this message translates to:
  /// **'Imposta la terapia'**
  String get homeSetTherapy;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Mostrato se una dose è segnata come non presa. Non invitare a recuperare la dose da soli; tono neutro, non giudicante.
  ///
  /// In it, this message translates to:
  /// **'Segnarlo aiuta il medico a regolare la terapia. Per recuperare una dose chiedi al medico o al farmacista.'**
  String get homeDoseSkippedNote;

  /// Nome del farmaco seguito dalla dose. Adattare solo separatore e ordine.
  ///
  /// In it, this message translates to:
  /// **'{medication} · {dose}'**
  String homeDoseNameWithDose(String medication, String dose);

  /// Orario della dose seguito dal farmaco (es. '08:00  Levetiracetam · 500 mg').
  ///
  /// In it, this message translates to:
  /// **'{time}  {medication}'**
  String homeDoseTimeAndName(String time, String medication);

  /// Pulsante breve per cambiare lo stato di una dose già segnata.
  ///
  /// In it, this message translates to:
  /// **'Cambia'**
  String get homeDoseChange;

  /// Etichetta per lo screen reader del pulsante Cambia.
  ///
  /// In it, this message translates to:
  /// **'Cambia lo stato di {medication} delle {time}'**
  String homeDoseChangeSemantic(String medication, String time);

  /// Titolo della lista degli eventi completati più recenti.
  ///
  /// In it, this message translates to:
  /// **'Ultimi eventi'**
  String get homeRecentTitle;

  /// Testo quando non ci sono eventi completati.
  ///
  /// In it, this message translates to:
  /// **'Nessun evento completato.'**
  String get homeRecentEmpty;

  /// Pulsante che porta alla scheda Diario.
  ///
  /// In it, this message translates to:
  /// **'Vedi tutto nel Diario'**
  String get homeOpenDiary;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Titolo di una crisi epilettica registrata, con data e ora.
  ///
  /// In it, this message translates to:
  /// **'Crisi · {date}'**
  String homeEventSeizure(String date);

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Titolo di una crisi registrata da chi l'ha vista, con data e ora.
  ///
  /// In it, this message translates to:
  /// **'Crisi (registrata da un testimone) · {date}'**
  String homeEventSeizureWitness(String date);

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Titolo di un'aura epilettica registrata, con data e ora.
  ///
  /// In it, this message translates to:
  /// **'Aura · {date}'**
  String homeEventAura(String date);

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Titolo di un'aura registrata da un testimone, con data e ora.
  ///
  /// In it, this message translates to:
  /// **'Aura (registrata da un testimone) · {date}'**
  String homeEventAuraWitness(String date);

  /// Sottotitolo di una registrazione non completata.
  ///
  /// In it, this message translates to:
  /// **'Bozza: tocca per completare'**
  String get homeEventDraft;

  /// Sottotitolo di un evento con il numero di dettagli scelti.
  ///
  /// In it, this message translates to:
  /// **'{n, plural, =1{1 dettaglio registrato} other{{n} dettagli registrati}}'**
  String homeEventDetails(int n);

  /// Titolo del primo passo: descrizione libera dell'evento.
  ///
  /// In it, this message translates to:
  /// **'A parole tue'**
  String get captureStepFreeTextTitle;

  /// Domanda per chi ha avuto l'evento (spesso confuso subito dopo).
  ///
  /// In it, this message translates to:
  /// **'Descrivi a parole tue cosa ricordi'**
  String get captureStepFreeTextQuestion;

  /// Domanda per il testimone.
  ///
  /// In it, this message translates to:
  /// **'Descrivi a parole tue cosa hai visto'**
  String get captureStepFreeTextWitnessQuestion;

  /// Titolo del passo sullo stato d'animo prima dell'evento.
  ///
  /// In it, this message translates to:
  /// **'Stato d\'animo'**
  String get captureStepMoodTitle;

  /// Domanda sullo stato d'animo, per chi ha avuto l'evento.
  ///
  /// In it, this message translates to:
  /// **'Come ti sentivi prima?'**
  String get captureStepMoodQuestion;

  /// Domanda sullo stato d'animo, per il testimone. Neutra rispetto al genere ('la persona').
  ///
  /// In it, this message translates to:
  /// **'Com\'era la persona prima?'**
  String get captureStepMoodWitnessQuestion;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Titolo del passo sulle dosi dei farmaci antiepilettici.
  ///
  /// In it, this message translates to:
  /// **'Farmaci'**
  String get captureStepMedsTitle;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Domanda sulle dosi saltate o in ritardo. Tono neutro, non giudicante.
  ///
  /// In it, this message translates to:
  /// **'Negli ultimi giorni c\'è stata qualche dose presa in ritardo o non presa?'**
  String get captureStepMedsQuestion;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Stessa domanda, per il testimone.
  ///
  /// In it, this message translates to:
  /// **'Sai se negli ultimi giorni c\'è stata qualche dose presa in ritardo o non presa?'**
  String get captureStepMedsWitnessQuestion;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Titolo del passo sul numero di dosi non prese.
  ///
  /// In it, this message translates to:
  /// **'Dosi non prese'**
  String get captureStepMissedDosesTitle;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Domanda sul numero di dosi saltate o in ritardo.
  ///
  /// In it, this message translates to:
  /// **'Più o meno quante dosi non prese o prese in ritardo?'**
  String get captureStepMissedDosesQuestion;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Stessa domanda, per il testimone.
  ///
  /// In it, this message translates to:
  /// **'Sai più o meno quante dosi non prese o prese in ritardo?'**
  String get captureStepMissedDosesWitnessQuestion;

  /// Titolo del passo sulle circostanze prima dell'evento (sonno, alcol, stress...).
  ///
  /// In it, this message translates to:
  /// **'Cosa c\'era prima'**
  String get captureStepContextTitle;

  /// Domanda sulle circostanze, per chi ha avuto l'evento.
  ///
  /// In it, this message translates to:
  /// **'Cosa c\'era prima?'**
  String get captureStepContextQuestion;

  /// Domanda sulle circostanze, per il testimone.
  ///
  /// In it, this message translates to:
  /// **'Cosa c\'era prima, per quanto sai?'**
  String get captureStepContextWitnessQuestion;

  /// Titolo breve del passo sulle sensazioni di preavviso subito prima della crisi.
  ///
  /// In it, this message translates to:
  /// **'Prima'**
  String get captureStepSensesTitle;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Domanda sui segni di preavviso (aura) prima della crisi.
  ///
  /// In it, this message translates to:
  /// **'Hai sentito qualcosa poco prima?'**
  String get captureStepSensesQuestion;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Stessa domanda, per il testimone (solo ciò che la persona ha riferito).
  ///
  /// In it, this message translates to:
  /// **'La persona ha detto di aver sentito qualcosa poco prima?'**
  String get captureStepSensesWitnessQuestion;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Titolo del passo sul tipo di aura percepita.
  ///
  /// In it, this message translates to:
  /// **'Tipo di aura'**
  String get captureStepAuraTypeTitle;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Domanda sul tipo di aura.
  ///
  /// In it, this message translates to:
  /// **'Che tipo di aura hai percepito?'**
  String get captureStepAuraTypeQuestion;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Stessa domanda, per il testimone: cosa ha riferito la persona.
  ///
  /// In it, this message translates to:
  /// **'Che cosa ha detto di aver percepito?'**
  String get captureStepAuraTypeWitnessQuestion;

  /// Titolo del passo sui movimenti del corpo durante la crisi.
  ///
  /// In it, this message translates to:
  /// **'Il corpo'**
  String get captureStepBodyTitle;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Domanda sui segni motori durante la crisi; uguale per chi l'ha avuta e per il testimone.
  ///
  /// In it, this message translates to:
  /// **'Cosa ha fatto il corpo?'**
  String get captureStepBodyQuestion;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Titolo del passo sulla coscienza durante la crisi (in parole quotidiane).
  ///
  /// In it, this message translates to:
  /// **'La presenza'**
  String get captureStepAwarenessTitle;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Domanda sulla coscienza conservata o compromessa (ILAE), in linguaggio quotidiano.
  ///
  /// In it, this message translates to:
  /// **'Eri presente? Ti rendevi conto di cosa succedeva?'**
  String get captureStepAwarenessQuestion;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Stessa domanda, per il testimone.
  ///
  /// In it, this message translates to:
  /// **'La persona era presente? Rispondeva?'**
  String get captureStepAwarenessWitnessQuestion;

  /// Titolo breve del passo su cosa è successo subito dopo la crisi.
  ///
  /// In it, this message translates to:
  /// **'Dopo'**
  String get captureStepAfterTitle;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Domanda sulla fase post-critica; uguale per chi l'ha avuta e per il testimone.
  ///
  /// In it, this message translates to:
  /// **'Cosa è successo subito dopo?'**
  String get captureStepAfterQuestion;

  /// Titolo breve del passo sulla durata dell'aura.
  ///
  /// In it, this message translates to:
  /// **'Durata'**
  String get captureStepAuraDurationTitle;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Domanda sulla durata dell'aura (soggetto sottinteso: l'aura, femminile).
  ///
  /// In it, this message translates to:
  /// **'Quanto è durata circa?'**
  String get captureStepAuraDurationQuestion;

  /// Titolo del passo sulla confusione durante o dopo l'aura.
  ///
  /// In it, this message translates to:
  /// **'Confusione'**
  String get captureStepConfusionTitle;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Domanda sulla confusione, per chi ha avuto l'aura.
  ///
  /// In it, this message translates to:
  /// **'Ti sentivi in confusione o poco presente?'**
  String get captureStepConfusionQuestion;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Stessa domanda, per il testimone.
  ///
  /// In it, this message translates to:
  /// **'La persona era confusa o poco presente?'**
  String get captureStepConfusionWitnessQuestion;

  /// Etichetta per lo screen reader della barra di avanzamento del flusso guidato.
  ///
  /// In it, this message translates to:
  /// **'{total, plural, =1{Domanda {n} di 1} other{Domanda {n} di {total}}}'**
  String captureProgress(int n, int total);

  /// Etichetta per lo screen reader della barra di avanzamento sull'ultima pagina.
  ///
  /// In it, this message translates to:
  /// **'Riepilogo finale'**
  String get captureFinalSummarySemantic;

  /// Titolo della pagina finale di una crisi, con la proposta di categoria (da confermare col medico).
  ///
  /// In it, this message translates to:
  /// **'Proposta'**
  String get captureReviewTitle;

  /// Titolo della pagina finale di un'aura.
  ///
  /// In it, this message translates to:
  /// **'Riepilogo'**
  String get captureAuraReviewTitle;

  /// Pulsante dell'ultima domanda di una crisi: porta alla proposta.
  ///
  /// In it, this message translates to:
  /// **'Vedi proposta'**
  String get captureSeeProposal;

  /// Pulsante dell'ultima domanda di un'aura: porta al riepilogo.
  ///
  /// In it, this message translates to:
  /// **'Vedi riepilogo'**
  String get captureSeeSummary;

  /// Pulsante per la domanda successiva.
  ///
  /// In it, this message translates to:
  /// **'Avanti'**
  String get captureNext;

  /// Pulsante per la domanda precedente.
  ///
  /// In it, this message translates to:
  /// **'Indietro'**
  String get captureBack;

  /// Pulsante per saltare una domanda: chi ha avuto una crisi spesso non ricorda.
  ///
  /// In it, this message translates to:
  /// **'Non ricordo / salta'**
  String get captureSkip;

  /// Conferma mostrata subito dopo il tocco: la crisi o l'aura (femminile) è registrata a quell'ora.
  ///
  /// In it, this message translates to:
  /// **'Registrata alle {time}'**
  String captureRegisteredAt(String time);

  /// Sotto la conferma: rassicura che non serve fare altro.
  ///
  /// In it, this message translates to:
  /// **'È già salvata. Puoi chiudere quando vuoi.'**
  String get captureAlreadySaved;

  /// Pulsante per correggere l'ora dell'evento se la registrazione è avvenuta dopo.
  ///
  /// In it, this message translates to:
  /// **'È successo prima? Cambia ora'**
  String get captureChangeTime;

  /// Pulsante che apre le poche domande essenziali.
  ///
  /// In it, this message translates to:
  /// **'{count, plural, =1{Rispondi a 1 domanda} other{Rispondi a {count} domande}}'**
  String captureAnswerQuestions(int count);

  /// Pulsante sempre visibile: chiude il flusso, tutto resta salvato.
  ///
  /// In it, this message translates to:
  /// **'Basta così'**
  String get captureEnoughNow;

  /// Titolo della pausa dopo le domande essenziali.
  ///
  /// In it, this message translates to:
  /// **'Per ora basta così'**
  String get capturePauseTitle;

  /// Testo della pausa dopo le domande essenziali.
  ///
  /// In it, this message translates to:
  /// **'Se ricordi altro, scrivilo ora. Se sei stanco, riposa: è tutto salvato.'**
  String get capturePauseBody;

  /// Pulsante facoltativo della pausa: apre solo il campo di testo, per fissare un ricordo prima di riposare.
  ///
  /// In it, this message translates to:
  /// **'Scrivi due parole adesso'**
  String get captureWriteNow;

  /// Pulsante per proseguire con le domande facoltative.
  ///
  /// In it, this message translates to:
  /// **'Continua con altre domande'**
  String get captureMoreQuestions;

  /// Pulsante che mostra le altre risposte possibili alla stessa domanda.
  ///
  /// In it, this message translates to:
  /// **'Altre risposte'**
  String get captureMoreAnswers;

  /// Titolo del pannello per correggere l'ora dell'evento.
  ///
  /// In it, this message translates to:
  /// **'Quando è successo?'**
  String get captureWhenTitle;

  /// Scelta rapida dell'ora: 5, 15 o 30 minuti fa.
  ///
  /// In it, this message translates to:
  /// **'{count, plural, =1{1 minuto fa} other{{count} minuti fa}}'**
  String captureMinutesAgo(int count);

  /// Scelta rapida dell'ora: un'ora fa.
  ///
  /// In it, this message translates to:
  /// **'Un\'ora fa'**
  String get captureHourAgo;

  /// Apre calendario e orologio per scegliere un momento preciso.
  ///
  /// In it, this message translates to:
  /// **'Scegli giorno e ora'**
  String get captureChooseDateTime;

  /// Messaggio breve dopo il salvataggio.
  ///
  /// In it, this message translates to:
  /// **'Registrazione salvata'**
  String get captureSavedMessage;

  /// Etichetta del campo di testo libero per chi ha avuto l'evento.
  ///
  /// In it, this message translates to:
  /// **'Cosa ricordi'**
  String get captureNoteLabel;

  /// Etichetta del campo di testo libero per il testimone.
  ///
  /// In it, this message translates to:
  /// **'Cosa hai visto'**
  String get captureWitnessNoteLabel;

  /// Esempio nel campo di testo libero, in prima persona, linguaggio quotidiano.
  ///
  /// In it, this message translates to:
  /// **'Es. \"ho sentito un odore strano, poi non ricordo\"'**
  String get captureNoteHint;

  /// Esempio nel campo di testo libero per il testimone, linguaggio quotidiano.
  ///
  /// In it, this message translates to:
  /// **'Es. \"è caduto, si è irrigidito, poi scosse alle braccia\"'**
  String get captureWitnessNoteHint;

  /// Suggerimento: si può dettare invece di scrivere.
  ///
  /// In it, this message translates to:
  /// **'Puoi dettare col microfono della tastiera.'**
  String get captureDictateHelper;

  /// Titolo dei suggerimenti trovati nel testo libero.
  ///
  /// In it, this message translates to:
  /// **'Riconosci qualcosa di questo?'**
  String get captureSuggestionsTitle;

  /// Spiega che i suggerimenti vanno confermati con un tocco.
  ///
  /// In it, this message translates to:
  /// **'Suggerimenti dal testo: tocca per aggiungerli. Non vengono scelti da soli.'**
  String get captureSuggestionsBody;

  /// Suggerimento per lo screen reader: quali parole del testo hanno fatto proporre questo dettaglio.
  ///
  /// In it, this message translates to:
  /// **'Suggerito dalle parole \"{words}\"'**
  String captureSuggestedBy(String words);

  /// Suggerimento per lo screen reader: quali parole hanno fatto proporre questa circostanza.
  ///
  /// In it, this message translates to:
  /// **'Circostanza suggerita dalle parole \"{words}\"'**
  String captureContextSuggestedBy(String words);

  /// Conferma: il racconto composto dall'app è stato copiato nel testo libero.
  ///
  /// In it, this message translates to:
  /// **'Racconto copiato nelle tue parole.'**
  String get captureNarrativeCopied;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Mostrato quando i dati non bastano per proporre una categoria ILAE.
  ///
  /// In it, this message translates to:
  /// **'Non ci sono abbastanza dettagli per proporre una categoria. Puoi comunque salvare l\'evento e completarlo più tardi.'**
  String get captureNotEnoughDetails;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Etichetta sopra la categoria ILAE proposta. Mai presentarla come diagnosi.
  ///
  /// In it, this message translates to:
  /// **'Categoria proposta (da confermare)'**
  String get captureProposedCategory;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Livello di confidenza della proposta (bassa/media/alta).
  ///
  /// In it, this message translates to:
  /// **'Confidenza: {level}'**
  String captureConfidence(String level);

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Titolo delle contraddizioni trovate nelle risposte.
  ///
  /// In it, this message translates to:
  /// **'Da chiarire col medico'**
  String get captureToClarify;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Titolo delle categorie ILAE alternative.
  ///
  /// In it, this message translates to:
  /// **'Altre letture possibili'**
  String get captureAlternatives;

  /// Pulsante che salva la crisi come completata.
  ///
  /// In it, this message translates to:
  /// **'Salva evento'**
  String get captureSaveEvent;

  /// Pulsante per eliminare la crisi (chiede conferma).
  ///
  /// In it, this message translates to:
  /// **'Elimina questa crisi'**
  String get captureDeleteSeizure;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Avviso nel riepilogo di un'aura.
  ///
  /// In it, this message translates to:
  /// **'Aura registrata come episodio autonomo. Parlane col medico se si ripete o cambia.'**
  String get captureAuraBanner;

  /// Titolo del riepilogo di un'aura.
  ///
  /// In it, this message translates to:
  /// **'Riepilogo aura'**
  String get captureAuraSummaryTitle;

  /// Etichetta della riga dello stato d'animo nel riepilogo dell'aura.
  ///
  /// In it, this message translates to:
  /// **'Umore'**
  String get captureAuraMood;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Etichetta della riga sulle dosi nel riepilogo dell'aura.
  ///
  /// In it, this message translates to:
  /// **'Farmaci'**
  String get captureAuraMeds;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Etichetta della riga sul numero di dosi non prese.
  ///
  /// In it, this message translates to:
  /// **'Dosi non prese'**
  String get captureAuraMissedDoses;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Etichetta della riga sul tipo di aura.
  ///
  /// In it, this message translates to:
  /// **'Tipo di aura'**
  String get captureAuraType;

  /// Etichetta della riga sulla durata dell'aura.
  ///
  /// In it, this message translates to:
  /// **'Durata'**
  String get captureAuraDuration;

  /// Etichetta della riga sulla confusione.
  ///
  /// In it, this message translates to:
  /// **'Confusione'**
  String get captureAuraConfusion;

  /// Testo quando l'aura non ha dettagli ('salvarla' = l'aura).
  ///
  /// In it, this message translates to:
  /// **'Non hai selezionato dettagli. Puoi salvarla comunque e completarla più tardi.'**
  String get captureAuraNoDetails;

  /// Pulsante che salva l'aura come completata.
  ///
  /// In it, this message translates to:
  /// **'Salva aura'**
  String get captureSaveAura;

  /// Pulsante per eliminare l'aura (chiede conferma).
  ///
  /// In it, this message translates to:
  /// **'Elimina questa aura'**
  String get captureDeleteAura;

  /// Titolo del breve racconto composto dalle risposte.
  ///
  /// In it, this message translates to:
  /// **'Il racconto'**
  String get captureNarrativeTitle;

  /// Spiega che il racconto ripete le risposte senza interpretazioni.
  ///
  /// In it, this message translates to:
  /// **'Composto dalle risposte date, senza interpretarle.'**
  String get captureNarrativeBody;

  /// Pulsante che copia il racconto nel testo libero, dove si può correggere.
  ///
  /// In it, this message translates to:
  /// **'Copia nelle tue parole per correggerlo'**
  String get captureNarrativeCopy;

  /// Pulsante disattivato: il racconto è già nel testo libero.
  ///
  /// In it, this message translates to:
  /// **'Già copiato nelle tue parole'**
  String get captureNarrativeAlreadyCopied;

  /// L'evento è stato registrato da chi l'ha visto, non da chi l'ha avuto.
  ///
  /// In it, this message translates to:
  /// **'Registrato da un testimone'**
  String get captureRecordedByWitness;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Durata misurata col cronometro del testimone.
  ///
  /// In it, this message translates to:
  /// **'Durata cronometrata: {duration}'**
  String captureTimedDuration(String duration);

  /// Titolo dei dettagli scelti dal testimone.
  ///
  /// In it, this message translates to:
  /// **'Cosa è stato visto'**
  String get captureSeenTitle;

  /// Titolo dei dettagli scelti da chi ha avuto l'evento.
  ///
  /// In it, this message translates to:
  /// **'Cosa hai descritto'**
  String get captureDescribedTitle;

  /// Testo quando non è stato scelto nessun dettaglio.
  ///
  /// In it, this message translates to:
  /// **'Niente selezionato.'**
  String get captureNothingSelected;

  /// Titolo del testo libero scritto dal testimone.
  ///
  /// In it, this message translates to:
  /// **'Parole del testimone'**
  String get captureWitnessWords;

  /// Titolo del testo libero scritto da chi ha avuto l'evento.
  ///
  /// In it, this message translates to:
  /// **'Le tue parole'**
  String get captureYourWords;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Le circostanze sono associazioni, non cause: mantenere la distinzione.
  ///
  /// In it, this message translates to:
  /// **'Circostanze prima (non per forza cause)'**
  String get captureContextTitle;

  /// Pulsante per tornare alle domande dalla pagina finale.
  ///
  /// In it, this message translates to:
  /// **'Torna a modificare'**
  String get captureBackToEdit;

  /// Aiuto sotto la domanda del testo libero, per chi ha avuto l'evento.
  ///
  /// In it, this message translates to:
  /// **'Scrivi o detta quello che ricordi, anche a frammenti. Se non ricordi, puoi chiedere a chi era con te, oppure saltare: ti guido con delle domande.'**
  String get captureHelperFreeText;

  /// Aiuto sotto la domanda del testo libero, per il testimone.
  ///
  /// In it, this message translates to:
  /// **'Scrivi o detta quello che hai visto, nell\'ordine in cui è successo. Se preferisci, salta: ti guido con delle domande.'**
  String get captureHelperFreeTextWitness;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Le circostanze sono associazioni, non cause.
  ///
  /// In it, this message translates to:
  /// **'Sono circostanze da riferire al medico, non per forza cause.'**
  String get captureHelperContext;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Aiuto sotto la domanda sulle dosi: tono neutro, non colpevolizzante.
  ///
  /// In it, this message translates to:
  /// **'Serve come contesto per il medico, non come prova della causa.'**
  String get captureHelperMeds;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Avvertenza di sicurezza sui farmaci: non prendere dosi in più da soli.
  ///
  /// In it, this message translates to:
  /// **'Non recuperare dosi senza indicazione del medico o farmacista.'**
  String get captureHelperMissedDoses;

  /// Aiuto per il testimone sulle domande che riguardano sensazioni e stato d'animo della persona.
  ///
  /// In it, this message translates to:
  /// **'Solo se la persona te l\'ha detto o l\'hai notato. Altrimenti salta: potrà aggiungerlo lei dopo.'**
  String get captureHelperWitnessHearsay;

  /// Aiuto per il testimone sotto le scelte.
  ///
  /// In it, this message translates to:
  /// **'Tocca ciò che hai visto. Se non lo sai, salta.'**
  String get captureHelperWitness;

  /// Aiuto sotto le scelte per chi ha avuto l'evento.
  ///
  /// In it, this message translates to:
  /// **'Tocca tutto ciò che riconosci. Puoi anche saltare.'**
  String get captureHelperSelf;

  /// Durata breve in secondi (abbreviazione dei secondi).
  ///
  /// In it, this message translates to:
  /// **'{s, plural, =1{1 s} other{{s} s}}'**
  String captureDurationSeconds(int s);

  /// Durata in minuti e secondi (abbreviazioni). Il plurale è sui minuti; i secondi restano un numero.
  ///
  /// In it, this message translates to:
  /// **'{m, plural, =1{1 min {s} s} other{{m} min {s} s}}'**
  String captureDurationMinutesSeconds(int m, int s);

  /// Titolo della pagina per chi assiste a una crisi: cronometro e primo soccorso.
  ///
  /// In it, this message translates to:
  /// **'Sto assistendo a una crisi'**
  String get witnessTitle;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Avviso urgente (regola dei 5 minuti), mostrato e letto dallo screen reader. Non cambiare numero né soglia.
  ///
  /// In it, this message translates to:
  /// **'Sono passati più di 5 minuti. Chiama il 112 adesso.'**
  String get witnessOverThreshold;

  /// Pulsante: la crisi era iniziata prima di aprire la pagina, sposta l'inizio indietro di 30 secondi.
  ///
  /// In it, this message translates to:
  /// **'È iniziata prima: +30 secondi'**
  String get witnessStartedEarlier;

  /// Pulsante che ferma il cronometro quando la crisi finisce.
  ///
  /// In it, this message translates to:
  /// **'La crisi è finita: ferma'**
  String get witnessStop;

  /// Titolo del dialogo quando si prova a uscire col cronometro acceso.
  ///
  /// In it, this message translates to:
  /// **'Vuoi uscire?'**
  String get witnessExitTitle;

  /// Testo del dialogo di uscita.
  ///
  /// In it, this message translates to:
  /// **'Il cronometro sta ancora andando. Puoi fermarlo e registrare la crisi, oppure uscire senza registrare nulla.'**
  String get witnessExitBody;

  /// Resta nella pagina, il cronometro continua.
  ///
  /// In it, this message translates to:
  /// **'Continua'**
  String get witnessExitContinue;

  /// Esce e scarta la registrazione.
  ///
  /// In it, this message translates to:
  /// **'Esci senza registrare'**
  String get witnessExitDiscard;

  /// Ferma il cronometro e passa alle domande.
  ///
  /// In it, this message translates to:
  /// **'Ferma e registra'**
  String get witnessExitStop;

  /// Etichetta sopra il cronometro.
  ///
  /// In it, this message translates to:
  /// **'Durata'**
  String get witnessDuration;

  /// Etichetta per lo screen reader del cronometro.
  ///
  /// In it, this message translates to:
  /// **'Durata: {duration}'**
  String witnessDurationSemantic(String duration);

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Sotto il cronometro quando la crisi supera i 5 minuti.
  ///
  /// In it, this message translates to:
  /// **'Oltre 5 minuti'**
  String get witnessOverFiveMinutes;

  /// Spiega quando è partito il cronometro.
  ///
  /// In it, this message translates to:
  /// **'Il cronometro è partito quando hai aperto questa pagina.'**
  String get witnessTimerStarted;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Pulsante per chiamare il numero di emergenza 112 (non cambiare il numero).
  ///
  /// In it, this message translates to:
  /// **'Chiama il 112'**
  String get witnessCall112;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Messaggio se il telefono non si apre per chiamare il 112.
  ///
  /// In it, this message translates to:
  /// **'Non riesco ad aprire il telefono. Chiama il 112 da un altro telefono.'**
  String get witnessCall112Failed;

  /// Pulsante per chiamare un contatto di emergenza.
  ///
  /// In it, this message translates to:
  /// **'Chiama {name}'**
  String witnessCallContact(String name);

  /// Pulsante per chiamare un contatto di emergenza, con la relazione.
  ///
  /// In it, this message translates to:
  /// **'Chiama {name} ({relation})'**
  String witnessCallContactRelation(String name, String relation);

  /// Messaggio se il telefono non si apre per chiamare un contatto.
  ///
  /// In it, this message translates to:
  /// **'Non riesco ad aprire il telefono per {name}. Chiama da un altro telefono.'**
  String witnessCallContactFailed(String name);

  /// Pulsante per annullare un dialogo.
  ///
  /// In it, this message translates to:
  /// **'Annulla'**
  String get commonCancel;

  /// Pulsante che conferma un'eliminazione.
  ///
  /// In it, this message translates to:
  /// **'Elimina'**
  String get commonDelete;

  /// Pulsante per salvare.
  ///
  /// In it, this message translates to:
  /// **'Salva'**
  String get commonSave;

  /// Pulsante di conferma nei selettori di ora.
  ///
  /// In it, this message translates to:
  /// **'OK'**
  String get commonOk;

  /// Durata di un periodo in mesi, nei selettori del periodo (3, 6, 12).
  ///
  /// In it, this message translates to:
  /// **'{months, plural, =1{1 mese} other{{months} mesi}}'**
  String commonMonths(int months);

  /// Titolo del dialogo di conferma per eliminare una crisi o un'aura dal diario.
  ///
  /// In it, this message translates to:
  /// **'Eliminare questo evento?'**
  String get commonDeleteEventTitle;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Avviso: l'eliminazione di un evento sanitario è definitiva.
  ///
  /// In it, this message translates to:
  /// **'L\'evento verrà rimosso dal diario e dal report. L\'azione non è annullabile.'**
  String get commonDeleteEventMessage;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Avviso mostrato quando la lingua dell'app non è l'italiano: la traduzione è automatica e la versione italiana fa fede.
  ///
  /// In it, this message translates to:
  /// **'Traduzione automatica, non ancora rivista da un madrelingua. In caso di dubbio fa fede la versione italiana.'**
  String get commonMachineTranslationWarning;

  /// Titolo della scheda Diario (calendario degli episodi).
  ///
  /// In it, this message translates to:
  /// **'Diario'**
  String get calendarTitle;

  /// Tooltip del pulsante che riporta il calendario a oggi.
  ///
  /// In it, this message translates to:
  /// **'Vai a oggi'**
  String get calendarGoToday;

  /// Tooltip del pulsante che apre l'elenco degli eventi e il report PDF.
  ///
  /// In it, this message translates to:
  /// **'Elenco e report PDF per il medico'**
  String get calendarOpenReport;

  /// Nome del formato 'mese' del calendario (non mostrato quasi mai).
  ///
  /// In it, this message translates to:
  /// **'Mese'**
  String get calendarMonthFormat;

  /// Testo quando il giorno selezionato non ha episodi.
  ///
  /// In it, this message translates to:
  /// **'Nessun episodio registrato in questo giorno.'**
  String get calendarNoEventsDay;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Legenda del calendario e etichetta semantica: simbolo della crisi epilettica.
  ///
  /// In it, this message translates to:
  /// **'Crisi'**
  String get calendarLegendSeizure;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Legenda del calendario e etichetta semantica: simbolo dell'aura epilettica.
  ///
  /// In it, this message translates to:
  /// **'Aura'**
  String get calendarLegendAura;

  /// Legenda del calendario: giorno con check-in mattutino compilato.
  ///
  /// In it, this message translates to:
  /// **'Check-in fatto'**
  String get calendarLegendCheckIn;

  /// Titolo del giorno selezionato con il numero di episodi. {date} è la data per esteso (es. 'martedì 22 dicembre'). Plurale ICU: in arabo e ucraino aggiungere le forme (zero/one/two/few/many) richieste dalla lingua.
  ///
  /// In it, this message translates to:
  /// **'{count, plural, =0{{date}: nessun episodio.} =1{{date}: un episodio.} other{{date}: {count} episodi.}}'**
  String calendarDayHeader(String date, int count);

  /// Titolo della scheda del check-in mattutino del giorno.
  ///
  /// In it, this message translates to:
  /// **'Check-in del giorno'**
  String get calendarCheckInTitle;

  /// Check-in compilato senza alcun dettaglio.
  ///
  /// In it, this message translates to:
  /// **'Fatto, senza dettagli.'**
  String get calendarCheckInNoDetails;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Qualità del sonno indicata nel check-in, livello 0 di 4.
  ///
  /// In it, this message translates to:
  /// **'Sonno: pessimo.'**
  String get calendarSleepQuality0;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Qualità del sonno indicata nel check-in, livello 1 di 4.
  ///
  /// In it, this message translates to:
  /// **'Sonno: scarso.'**
  String get calendarSleepQuality1;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Qualità del sonno indicata nel check-in, livello 2 di 4.
  ///
  /// In it, this message translates to:
  /// **'Sonno: così così.'**
  String get calendarSleepQuality2;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Qualità del sonno indicata nel check-in, livello 3 di 4.
  ///
  /// In it, this message translates to:
  /// **'Sonno: buono.'**
  String get calendarSleepQuality3;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Qualità del sonno indicata nel check-in, livello 4 di 4.
  ///
  /// In it, this message translates to:
  /// **'Sonno: ottimo.'**
  String get calendarSleepQuality4;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Ore di sonno della notte; {hours} è un numero già formattato (es. '6,5').
  ///
  /// In it, this message translates to:
  /// **'Ore di sonno: {hours}.'**
  String calendarSleepHours(String hours);

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Fattori di contesto del check-in; {factors} è un elenco già unito.
  ///
  /// In it, this message translates to:
  /// **'Fattori: {factors}.'**
  String calendarFactors(String factors);

  /// Nota libera scritta dall'utente nel check-in.
  ///
  /// In it, this message translates to:
  /// **'Nota: {note}'**
  String calendarNote(String note);

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Stato di un'aura registrata solo in parte.
  ///
  /// In it, this message translates to:
  /// **'Aura da completare.'**
  String get calendarAuraDraft;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Stato di un'aura registrata completamente.
  ///
  /// In it, this message translates to:
  /// **'Aura registrata.'**
  String get calendarAuraRecorded;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Categoria ILAE proposta in automatico. Non è mai una diagnosi: deve restare 'proposta da confermare col medico'. {label} è l'etichetta clinica già tradotta.
  ///
  /// In it, this message translates to:
  /// **'Proposta da confermare col medico: {label}.'**
  String calendarProposal(String label);

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Stato di una crisi registrata solo in parte.
  ///
  /// In it, this message translates to:
  /// **'Crisi da completare.'**
  String get calendarSeizureDraft;

  /// L'episodio è stato registrato dalla persona stessa (non da un testimone).
  ///
  /// In it, this message translates to:
  /// **'Registrato da te.'**
  String get calendarRecordedBySelf;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Titolo di una crisi nell'elenco del giorno; {time} è l'ora (es. '14:30').
  ///
  /// In it, this message translates to:
  /// **'Crisi alle {time}'**
  String calendarSeizureAt(String time);

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Titolo di un'aura nell'elenco del giorno; {time} è l'ora (es. '14:30').
  ///
  /// In it, this message translates to:
  /// **'Aura alle {time}'**
  String calendarAuraAt(String time);

  /// Tooltip del cestino accanto a un episodio.
  ///
  /// In it, this message translates to:
  /// **'Elimina questo episodio'**
  String get calendarDeleteEpisode;

  /// Titolo della scheda con le statistiche descrittive.
  ///
  /// In it, this message translates to:
  /// **'Andamento'**
  String get patternsTitle;

  /// Etichetta semantica del selettore del periodo.
  ///
  /// In it, this message translates to:
  /// **'Periodo mostrato'**
  String get patternsPeriodLabel;

  /// Titolo dello stato vuoto: dati insufficienti per l'andamento.
  ///
  /// In it, this message translates to:
  /// **'Servono ancora alcune registrazioni'**
  String get patternsEmptyTitle;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Spiegazione dello stato vuoto, tono gentile e senza pressione.
  ///
  /// In it, this message translates to:
  /// **'Per mostrare un andamento servono più episodi e qualche check-in mattutino in questo periodo. Continua a usare il diario quando te la senti: ogni dato aiuta il colloquio col medico.'**
  String get patternsEmptyBody;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Conteggio di crisi e aure nel periodo quando i dati non bastano per l'andamento. Plurale ICU: in arabo e ucraino aggiungere le forme (zero/one/two/few/many) richieste dalla lingua.
  ///
  /// In it, this message translates to:
  /// **'Finora nel periodo. {seizures, plural, =1{Crisi: 1.} other{Crisi: {seizures}.}} {auras, plural, =1{Aure: 1.} other{Aure: {auras}.}}'**
  String patternsSoFar(int seizures, int auras);

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Titolo del grafico mensile.
  ///
  /// In it, this message translates to:
  /// **'Crisi e aure per mese'**
  String get patternsChartMonthTitle;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Prima frase del riassunto del grafico mensile per lo screen reader.
  ///
  /// In it, this message translates to:
  /// **'Crisi e aure per mese.'**
  String get patternsChartMonthSummary;

  /// Titolo del grafico per fascia oraria.
  ///
  /// In it, this message translates to:
  /// **'Fascia oraria'**
  String get patternsChartDayPartTitle;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Prima frase del riassunto del grafico per fascia oraria (screen reader).
  ///
  /// In it, this message translates to:
  /// **'Episodi per fascia oraria.'**
  String get patternsChartDayPartSummary;

  /// Titolo del grafico per giorno della settimana.
  ///
  /// In it, this message translates to:
  /// **'Giorno della settimana'**
  String get patternsChartWeekdayTitle;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Prima frase del riassunto del grafico per giorno (screen reader).
  ///
  /// In it, this message translates to:
  /// **'Episodi per giorno della settimana.'**
  String get patternsChartWeekdaySummary;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Una voce del riassunto di un grafico per lo screen reader; {label} è un mese, una fascia oraria o un giorno. Plurale ICU: in arabo e ucraino aggiungere le forme (zero/one/two/few/many) richieste dalla lingua.
  ///
  /// In it, this message translates to:
  /// **'{label}. {seizures, plural, =1{Crisi: 1.} other{Crisi: {seizures}.}} {auras, plural, =1{Aure: 1.} other{Aure: {auras}.}}'**
  String patternsChartItem(String label, int seizures, int auras);

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Legenda del grafico: le crisi sono barre piene.
  ///
  /// In it, this message translates to:
  /// **'Crisi (barra piena)'**
  String get patternsLegendSeizures;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Legenda del grafico: le aure sono barre a righe.
  ///
  /// In it, this message translates to:
  /// **'Aure (barra a righe)'**
  String get patternsLegendAuras;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Titolo della sezione con le associazioni descrittive (non cause).
  ///
  /// In it, this message translates to:
  /// **'Fattori del check-in nei giorni con episodi'**
  String get patternsFactorsTitle;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Titolo della sezione sulle dosi non prese prima degli episodi.
  ///
  /// In it, this message translates to:
  /// **'Terapia'**
  String get patternsTherapyTitle;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Etichetta del riquadro con il numero di crisi.
  ///
  /// In it, this message translates to:
  /// **'Crisi'**
  String get patternsStatSeizures;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Riquadro numero di crisi letto dallo screen reader. Plurale ICU: in arabo e ucraino aggiungere le forme (zero/one/two/few/many) richieste dalla lingua.
  ///
  /// In it, this message translates to:
  /// **'{count, plural, =1{Crisi nel periodo: 1.} other{Crisi nel periodo: {count}.}}'**
  String patternsStatSeizuresSemantics(int count);

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Etichetta del riquadro con il numero di aure.
  ///
  /// In it, this message translates to:
  /// **'Aure'**
  String get patternsStatAuras;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Riquadro numero di aure letto dallo screen reader. Plurale ICU: in arabo e ucraino aggiungere le forme (zero/one/two/few/many) richieste dalla lingua.
  ///
  /// In it, this message translates to:
  /// **'{count, plural, =1{Aure nel periodo: 1.} other{Aure nel periodo: {count}.}}'**
  String patternsStatAurasSemantics(int count);

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Etichetta del riquadro con l'intervallo mediano fra due crisi consecutive; le aure non contano.
  ///
  /// In it, this message translates to:
  /// **'Intervallo mediano fra crisi (aure escluse)'**
  String get patternsMedianLabel;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Screen reader: intervallo mediano non calcolabile.
  ///
  /// In it, this message translates to:
  /// **'Intervallo mediano fra crisi: non calcolabile, servono almeno due crisi.'**
  String get patternsMedianNone;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Screen reader: intervallo mediano; {interval} è già tradotto (es. '12 giorni').
  ///
  /// In it, this message translates to:
  /// **'Intervallo mediano fra crisi, aure escluse: {interval}.'**
  String patternsMedianSemantics(String interval);

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Titolo della schermata Farmaci.
  ///
  /// In it, this message translates to:
  /// **'Farmaci'**
  String get medsTitle;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Pulsante per aggiungere un farmaco alla terapia.
  ///
  /// In it, this message translates to:
  /// **'Aggiungi farmaco'**
  String get medsAdd;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Avvertenza in cima alla schermata Farmaci.
  ///
  /// In it, this message translates to:
  /// **'Questo elenco serve per i promemoria e per il report. Non cambiare dosi o orari della terapia senza averne parlato col medico.'**
  String get medsIntro;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Intestazione dell'elenco dei farmaci in terapia.
  ///
  /// In it, this message translates to:
  /// **'Terapia'**
  String get medsTherapyHeader;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Stato vuoto della terapia; cita il pulsante medsAdd.
  ///
  /// In it, this message translates to:
  /// **'Nessun farmaco inserito. Tocca \"Aggiungi farmaco\" per iniziare.'**
  String get medsEmpty;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Intestazione dello storico delle assunzioni; {days} è il numero di giorni mostrati (oggi 14). Plurale ICU: in arabo e ucraino aggiungere le forme (zero/one/two/few/many) richieste dalla lingua.
  ///
  /// In it, this message translates to:
  /// **'{days, plural, =1{Ultimo giorno} other{Ultimi {days} giorni}}'**
  String medsHistoryHeader(int days);

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Spiegazione dello storico delle assunzioni. Tono neutro, non colpevolizzante.
  ///
  /// In it, this message translates to:
  /// **'Tocca un giorno per vedere o correggere le assunzioni. Segnare anche le dosi non prese aiuta il medico a regolare la terapia.'**
  String get medsHistoryIntro;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Storico delle assunzioni vuoto.
  ///
  /// In it, this message translates to:
  /// **'Ancora nessuna assunzione registrata.'**
  String get medsNoLogs;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Dose del farmaco come scritta dall'utente.
  ///
  /// In it, this message translates to:
  /// **'Dose: {dose}'**
  String medsDose(String dose);

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Il farmaco non ha orari di assunzione.
  ///
  /// In it, this message translates to:
  /// **'Nessun orario impostato.'**
  String get medsNoTimes;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Orari di assunzione; {times} è un elenco di ore già unito.
  ///
  /// In it, this message translates to:
  /// **'Orari: {times}'**
  String medsTimes(String times);

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Stato del farmaco: assunto attualmente.
  ///
  /// In it, this message translates to:
  /// **'In terapia'**
  String get medsStatusActive;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Stato del farmaco: sospeso (non assunto ora). Anche titolo dell'interruttore.
  ///
  /// In it, this message translates to:
  /// **'Sospeso'**
  String get medsStatusSuspended;

  /// Tooltip del pulsante di modifica di un farmaco.
  ///
  /// In it, this message translates to:
  /// **'Modifica {name}'**
  String medsEditTooltip(String name);

  /// Tooltip del cestino di un farmaco.
  ///
  /// In it, this message translates to:
  /// **'Elimina {name}'**
  String medsDeleteTooltip(String name);

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Titolo del dialogo di conferma per eliminare un farmaco.
  ///
  /// In it, this message translates to:
  /// **'Eliminare {name}?'**
  String medsDeleteTitle(String name);

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Spiegazione nel dialogo di eliminazione di un farmaco; cita l'interruttore medsSwitchActive.
  ///
  /// In it, this message translates to:
  /// **'Il farmaco esce dalla terapia e dai promemoria. Le assunzioni già registrate restano nello storico, col suo nome. Se vuoi solo interromperlo per un periodo, spegni \"Attivo\".'**
  String get medsDeleteMessage;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Titolo dell'interruttore quando il farmaco è in terapia.
  ///
  /// In it, this message translates to:
  /// **'Attivo'**
  String get medsSwitchActive;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Spiegazione dell'interruttore con il farmaco attivo.
  ///
  /// In it, this message translates to:
  /// **'Riceve i promemoria e compare nelle dosi di oggi.'**
  String get medsActiveSubtitle;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Spiegazione dell'interruttore con il farmaco sospeso.
  ///
  /// In it, this message translates to:
  /// **'Niente promemoria finché non lo riattivi.'**
  String get medsSuspendedSubtitle;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Riassunto di un giorno: numero di dosi prese. Plurale ICU: in arabo e ucraino aggiungere le forme (zero/one/two/few/many) richieste dalla lingua.
  ///
  /// In it, this message translates to:
  /// **'{count, plural, =1{Prese: 1.} other{Prese: {count}.}}'**
  String medsSummaryTaken(int count);

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Riassunto di un giorno: numero di dosi prese in ritardo. Tono neutro. Plurale ICU: in arabo e ucraino aggiungere le forme (zero/one/two/few/many) richieste dalla lingua.
  ///
  /// In it, this message translates to:
  /// **'{count, plural, =1{In ritardo: 1.} other{In ritardo: {count}.}}'**
  String medsSummaryLate(int count);

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Riassunto di un giorno: numero di dosi non prese. Tono neutro, mai colpevolizzante. Plurale ICU: in arabo e ucraino aggiungere le forme (zero/one/two/few/many) richieste dalla lingua.
  ///
  /// In it, this message translates to:
  /// **'{count, plural, =1{Non prese: 1.} other{Non prese: {count}.}}'**
  String medsSummarySkipped(int count);

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Riassunto di un giorno: dosi di cui non si è ancora indicato l'esito. Plurale ICU: in arabo e ucraino aggiungere le forme (zero/one/two/few/many) richieste dalla lingua.
  ///
  /// In it, this message translates to:
  /// **'{count, plural, =1{Da indicare: 1.} other{Da indicare: {count}.}}'**
  String medsSummaryOpen(int count);

  /// Il giorno di oggi nello storico delle assunzioni.
  ///
  /// In it, this message translates to:
  /// **'Oggi'**
  String get medsToday;

  /// Una dose nello storico: ora e nome del farmaco.
  ///
  /// In it, this message translates to:
  /// **'{time}, {name}'**
  String medsDoseLine(String time, String name);

  /// Titolo del pannello per indicare l'esito di una dose: nome del farmaco e ora.
  ///
  /// In it, this message translates to:
  /// **'{name}, {time}'**
  String medsDoseSheetTitle(String name, String time);

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Dose futura, non ancora dovuta.
  ///
  /// In it, this message translates to:
  /// **'In programma'**
  String get medsDoseScheduled;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Dose passata di cui l'utente non ha ancora indicato l'esito.
  ///
  /// In it, this message translates to:
  /// **'Non ancora indicata'**
  String get medsDoseNotIndicated;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Titolo del selettore dell'ora di una dose.
  ///
  /// In it, this message translates to:
  /// **'Orario della dose'**
  String get medsTimePickerHelp;

  /// Errore: manca il nome del farmaco.
  ///
  /// In it, this message translates to:
  /// **'Scrivi il nome del farmaco'**
  String get medsNameRequired;

  /// Titolo dell'editor per un farmaco nuovo.
  ///
  /// In it, this message translates to:
  /// **'Nuovo farmaco'**
  String get medsNew;

  /// Titolo dell'editor di un farmaco esistente.
  ///
  /// In it, this message translates to:
  /// **'Modifica farmaco'**
  String get medsEdit;

  /// Etichetta del campo nome del farmaco.
  ///
  /// In it, this message translates to:
  /// **'Nome del farmaco'**
  String get medsNameLabel;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Etichetta del campo dose, testo libero.
  ///
  /// In it, this message translates to:
  /// **'Dose (come la scrivi tu)'**
  String get medsDoseLabel;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Esempio nel campo dose. Mantenere le unità di misura.
  ///
  /// In it, this message translates to:
  /// **'Es. 500 mg, 1 compressa'**
  String get medsDoseHint;

  /// Intestazione degli orari di assunzione nell'editor.
  ///
  /// In it, this message translates to:
  /// **'Orari'**
  String get medsTimesHeader;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Nell'editor: il farmaco non ha orari, quindi niente promemoria.
  ///
  /// In it, this message translates to:
  /// **'Nessun orario. Senza orari non arrivano promemoria.'**
  String get medsNoTimesEditor;

  /// Tooltip per cambiare un orario di assunzione.
  ///
  /// In it, this message translates to:
  /// **'Cambia orario {time}'**
  String medsChangeTime(String time);

  /// Tooltip per togliere un orario di assunzione.
  ///
  /// In it, this message translates to:
  /// **'Togli orario {time}'**
  String medsRemoveTime(String time);

  /// Pulsante per aggiungere un orario di assunzione.
  ///
  /// In it, this message translates to:
  /// **'Aggiungi orario'**
  String get medsAddTime;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Interruttore nell'editor: il farmaco è assunto attualmente.
  ///
  /// In it, this message translates to:
  /// **'In terapia ora'**
  String get medsActiveNow;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Spiegazione dell'interruttore 'In terapia ora'.
  ///
  /// In it, this message translates to:
  /// **'Spegni per segnarlo come sospeso.'**
  String get medsActiveNowSubtitle;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Titolo della schermata contatti di emergenza e SOS.
  ///
  /// In it, this message translates to:
  /// **'Contatti & SOS'**
  String get contactsTitle;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Pulsante che apre la schermata SOS.
  ///
  /// In it, this message translates to:
  /// **'Apri la schermata SOS'**
  String get contactsOpenSos;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Rassicurazione: nessuna chiamata o messaggio automatico.
  ///
  /// In it, this message translates to:
  /// **'Le chiamate e i messaggi partono solo quando li tocchi tu: l\'app non avvisa nessuno da sola.'**
  String get contactsCallsNote;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Intestazione dell'elenco dei contatti di emergenza.
  ///
  /// In it, this message translates to:
  /// **'Contatti di emergenza'**
  String get contactsHeader;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Elenco dei contatti di emergenza vuoto.
  ///
  /// In it, this message translates to:
  /// **'Nessun contatto. Aggiungi una persona da chiamare in caso di bisogno.'**
  String get contactsEmpty;

  /// Pulsante per aggiungere un contatto di emergenza.
  ///
  /// In it, this message translates to:
  /// **'Aggiungi contatto'**
  String get contactsAdd;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Tooltip del pulsante che chiama un contatto.
  ///
  /// In it, this message translates to:
  /// **'Chiama {name}'**
  String contactsCall(String name);

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Errore: la chiamata non è partita.
  ///
  /// In it, this message translates to:
  /// **'Non è stato possibile avviare la chiamata. Controlla il numero.'**
  String get contactsCallFailed;

  /// Tooltip del pulsante di modifica di un contatto.
  ///
  /// In it, this message translates to:
  /// **'Modifica {name}'**
  String contactsEditTooltip(String name);

  /// Tooltip del cestino di un contatto.
  ///
  /// In it, this message translates to:
  /// **'Elimina {name}'**
  String contactsDeleteTooltip(String name);

  /// Titolo del dialogo di conferma per eliminare un contatto.
  ///
  /// In it, this message translates to:
  /// **'Eliminare {name}?'**
  String contactsDeleteTitle(String name);

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Spiegazione nel dialogo di eliminazione di un contatto.
  ///
  /// In it, this message translates to:
  /// **'Il contatto non comparirà più nella schermata SOS.'**
  String get contactsDeleteMessage;

  /// Titolo del dialogo per un contatto nuovo.
  ///
  /// In it, this message translates to:
  /// **'Nuovo contatto'**
  String get contactsNew;

  /// Titolo del dialogo per modificare un contatto.
  ///
  /// In it, this message translates to:
  /// **'Modifica contatto'**
  String get contactsEdit;

  /// Etichetta del campo nome del contatto.
  ///
  /// In it, this message translates to:
  /// **'Nome'**
  String get contactsNameLabel;

  /// Etichetta del campo numero di telefono.
  ///
  /// In it, this message translates to:
  /// **'Telefono'**
  String get contactsPhoneLabel;

  /// Etichetta del campo relazione con la persona (facoltativo).
  ///
  /// In it, this message translates to:
  /// **'Relazione (facoltativo)'**
  String get contactsRelationLabel;

  /// Esempi di relazione con il contatto.
  ///
  /// In it, this message translates to:
  /// **'Es. sorella, collega, vicino'**
  String get contactsRelationHint;

  /// Errore: manca il nome del contatto.
  ///
  /// In it, this message translates to:
  /// **'Scrivi un nome'**
  String get contactsNameRequired;

  /// Errore: manca o è troppo corto il numero di telefono.
  ///
  /// In it, this message translates to:
  /// **'Scrivi un numero di telefono'**
  String get contactsPhoneRequired;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Intestazione del campo con le istruzioni per chi presta soccorso.
  ///
  /// In it, this message translates to:
  /// **'Istruzioni per chi mi soccorre'**
  String get contactsInstructionsHeader;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Spiegazione del campo istruzioni di soccorso.
  ///
  /// In it, this message translates to:
  /// **'Compaiono nella schermata SOS e quando un testimone usa l\'app. Scrivi solo ciò che hai concordato col tuo medico.'**
  String get contactsInstructionsIntro;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Esempio nel campo istruzioni di soccorso.
  ///
  /// In it, this message translates to:
  /// **'Es.: ho una terapia di emergenza prescritta e dove si trova; chi avvisare; cosa mi aiuta quando mi riprendo.'**
  String get contactsInstructionsHint;

  /// Conferma: istruzioni di soccorso salvate.
  ///
  /// In it, this message translates to:
  /// **'Istruzioni salvate.'**
  String get contactsInstructionsSaved;

  /// Pulsante per salvare le istruzioni di soccorso.
  ///
  /// In it, this message translates to:
  /// **'Salva istruzioni'**
  String get contactsInstructionsSave;

  /// Titolo della schermata Impostazioni.
  ///
  /// In it, this message translates to:
  /// **'Impostazioni'**
  String get settingsTitle;

  /// Intestazione della sezione aspetto.
  ///
  /// In it, this message translates to:
  /// **'Aspetto'**
  String get settingsAppearance;

  /// Tema: segue il tema del telefono.
  ///
  /// In it, this message translates to:
  /// **'Come il telefono'**
  String get settingsThemeSystem;

  /// Tema chiaro.
  ///
  /// In it, this message translates to:
  /// **'Chiaro'**
  String get settingsThemeLight;

  /// Tema scuro.
  ///
  /// In it, this message translates to:
  /// **'Scuro'**
  String get settingsThemeDark;

  /// Interruttore alto contrasto.
  ///
  /// In it, this message translates to:
  /// **'Alto contrasto'**
  String get settingsHighContrast;

  /// Spiegazione dell'alto contrasto.
  ///
  /// In it, this message translates to:
  /// **'Colori più netti, bordi più evidenti.'**
  String get settingsHighContrastSubtitle;

  /// Dimensione del testo; {percent} è una percentuale già formattata (es. '115%').
  ///
  /// In it, this message translates to:
  /// **'Dimensione del testo: {percent}'**
  String settingsTextSize(String percent);

  /// Titolo dell'anteprima della dimensione del testo.
  ///
  /// In it, this message translates to:
  /// **'Anteprima'**
  String get settingsPreview;

  /// Esempio di domanda nell'anteprima del testo.
  ///
  /// In it, this message translates to:
  /// **'Come ti senti adesso?'**
  String get settingsPreviewQuestion;

  /// Esempio di testo nell'anteprima; 'Non ricordo' è l'opzione per saltare una domanda.
  ///
  /// In it, this message translates to:
  /// **'Puoi sempre rispondere \"Non ricordo\".'**
  String get settingsPreviewSkip;

  /// Intestazione della sezione promemoria.
  ///
  /// In it, this message translates to:
  /// **'Promemoria'**
  String get settingsReminders;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Spiegazione della discrezione delle notifiche.
  ///
  /// In it, this message translates to:
  /// **'Notifiche solo sul telefono. Il testo è neutro: non compaiono nomi di farmaci né la parola \"crisi\".'**
  String get settingsRemindersIntro;

  /// Avviso gentile quando il permesso delle notifiche è negato.
  ///
  /// In it, this message translates to:
  /// **'Le notifiche non sono consentite per Aura. Puoi attivarle dalle impostazioni del telefono e poi riprovare qui.'**
  String get settingsNotificationsDenied;

  /// Interruttore del promemoria del check-in mattutino.
  ///
  /// In it, this message translates to:
  /// **'Check-in del mattino'**
  String get settingsMorningCheckIn;

  /// Spiegazione del promemoria del check-in.
  ///
  /// In it, this message translates to:
  /// **'Un promemoria per dire com\'è andata la notte.'**
  String get settingsMorningCheckInSubtitle;

  /// Voce e titolo del selettore dell'ora del check-in.
  ///
  /// In it, this message translates to:
  /// **'Orario del check-in'**
  String get settingsCheckInTime;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Interruttore dei promemoria dei farmaci.
  ///
  /// In it, this message translates to:
  /// **'Promemoria dei farmaci'**
  String get settingsMedReminders;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Spiegazione dei promemoria dei farmaci.
  ///
  /// In it, this message translates to:
  /// **'Agli orari inseriti in Farmaci, per i farmaci in terapia.'**
  String get settingsMedRemindersSubtitle;

  /// Intestazione della sezione privacy.
  ///
  /// In it, this message translates to:
  /// **'Privacy'**
  String get settingsPrivacy;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Privacy: dati solo sul telefono e cifrati.
  ///
  /// In it, this message translates to:
  /// **'Il diario, i farmaci, i check-in e i contatti restano solo su questo telefono, salvati in forma cifrata.'**
  String get settingsPrivacyLocal;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Privacy: nessuna connessione a internet.
  ///
  /// In it, this message translates to:
  /// **'L\'app non usa internet: non ha server, account né statistiche d\'uso, e non invia i tuoi dati a nessuno.'**
  String get settingsPrivacyOffline;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Privacy: il pulsante SOS non invia nulla da solo.
  ///
  /// In it, this message translates to:
  /// **'Il pulsante SOS chiama o prepara un messaggio per i tuoi contatti solo quando lo tocchi tu. Nessun invio automatico.'**
  String get settingsPrivacySos;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Privacy: il PDF condiviso non è cifrato.
  ///
  /// In it, this message translates to:
  /// **'Il PDF per il medico lo condividi tu, quando e con chi vuoi. Una volta condiviso non è più cifrato: chi lo riceve può leggerlo.'**
  String get settingsPrivacyPdf;

  /// Intestazione della sezione lingua.
  ///
  /// In it, this message translates to:
  /// **'Lingua'**
  String get settingsLanguage;

  /// Etichetta del selettore della lingua dell'app. I nomi delle lingue sono scritti ciascuno nella propria lingua e non si traducono.
  ///
  /// In it, this message translates to:
  /// **'Lingua dell\'app'**
  String get settingsAppLanguage;

  /// Etichetta del selettore della lingua del PDF per il medico, indipendente dalla lingua dell'app.
  ///
  /// In it, this message translates to:
  /// **'Lingua del report per il medico'**
  String get settingsReportLanguage;

  /// Titolo della scheda Altro.
  ///
  /// In it, this message translates to:
  /// **'Altro'**
  String get moreTitle;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Voce che apre la schermata Farmaci.
  ///
  /// In it, this message translates to:
  /// **'Farmaci'**
  String get moreMeds;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Descrizione della voce Farmaci.
  ///
  /// In it, this message translates to:
  /// **'Terapia, orari e assunzioni'**
  String get moreMedsSubtitle;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Voce che apre contatti di emergenza e SOS.
  ///
  /// In it, this message translates to:
  /// **'Contatti & SOS'**
  String get moreContacts;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Descrizione della voce Contatti & SOS.
  ///
  /// In it, this message translates to:
  /// **'Chi chiamare e istruzioni per chi ti soccorre'**
  String get moreContactsSubtitle;

  /// Voce che apre il report per il medico.
  ///
  /// In it, this message translates to:
  /// **'Report per il medico'**
  String get moreReport;

  /// Descrizione della voce Report.
  ///
  /// In it, this message translates to:
  /// **'Elenco degli eventi e PDF da condividere'**
  String get moreReportSubtitle;

  /// Voce che apre le impostazioni.
  ///
  /// In it, this message translates to:
  /// **'Impostazioni'**
  String get moreSettings;

  /// Descrizione della voce Impostazioni.
  ///
  /// In it, this message translates to:
  /// **'Tema, testo, promemoria, privacy'**
  String get moreSettingsSubtitle;

  /// Titolo della schermata report.
  ///
  /// In it, this message translates to:
  /// **'Report per il medico'**
  String get reportTitle;

  /// Tooltip del pulsante di esportazione del PDF.
  ///
  /// In it, this message translates to:
  /// **'Esporta PDF per il medico'**
  String get reportExportTooltip;

  /// Avviso: nessun dato da esportare nel periodo scelto.
  ///
  /// In it, this message translates to:
  /// **'Niente da esportare in questo periodo.'**
  String get reportNothingToExport;

  /// Errore nella creazione del PDF.
  ///
  /// In it, this message translates to:
  /// **'Non è stato possibile creare il PDF. Riprova.'**
  String get reportPdfFailed;

  /// Etichetta semantica del selettore del periodo.
  ///
  /// In it, this message translates to:
  /// **'Periodo del report'**
  String get reportPeriodLabel;

  /// Periodo: tutto il diario.
  ///
  /// In it, this message translates to:
  /// **'Tutto'**
  String get reportPeriodAll;

  /// Etichetta del selettore della lingua del PDF.
  ///
  /// In it, this message translates to:
  /// **'Lingua del PDF per il medico'**
  String get reportPdfLanguage;

  /// Pulsante principale che crea e condivide il PDF.
  ///
  /// In it, this message translates to:
  /// **'Crea il PDF per il medico'**
  String get reportCreatePdf;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Elenco eventi vuoto nel periodo.
  ///
  /// In it, this message translates to:
  /// **'Nessun evento registrato in questo periodo.'**
  String get reportNoEvents;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Titolo della sezione terapia e assunzioni.
  ///
  /// In it, this message translates to:
  /// **'Terapia e assunzioni'**
  String get reportCareTitle;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Nessun farmaco; 'Altro, Farmaci' indica il percorso nel menu (moreTitle, moreMeds).
  ///
  /// In it, this message translates to:
  /// **'Nessun farmaco inserito. Puoi aggiungerli da Altro, Farmaci.'**
  String get reportNoMeds;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Dose del farmaco come scritta dall'utente.
  ///
  /// In it, this message translates to:
  /// **'Dose: {dose}'**
  String reportDose(String dose);

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Orari di assunzione; {times} è un elenco di ore già unito.
  ///
  /// In it, this message translates to:
  /// **'Orari: {times}'**
  String reportTimes(String times);

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Stato del farmaco: assunto attualmente.
  ///
  /// In it, this message translates to:
  /// **'In terapia.'**
  String get reportMedActive;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Stato del farmaco: sospeso.
  ///
  /// In it, this message translates to:
  /// **'Sospeso.'**
  String get reportMedSuspended;

  /// Titolo della sezione andamento nel report.
  ///
  /// In it, this message translates to:
  /// **'Andamento'**
  String get reportPatternsTitle;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Andamento non descrivibile: pochi dati.
  ///
  /// In it, this message translates to:
  /// **'Dati non ancora sufficienti per descrivere un andamento in questo periodo.'**
  String get reportPatternsNotEnough;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Crisi registrata solo in parte: nessuna categoria proposta.
  ///
  /// In it, this message translates to:
  /// **'Bozza da completare'**
  String get reportDraft;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Crisi senza abbastanza dettagli per proporre una categoria ILAE.
  ///
  /// In it, this message translates to:
  /// **'Dettagli insufficienti'**
  String get reportInsufficient;

  /// Separatore fra etichetta e valore di un campo (es. 'Durata: 2 min'). Adattare alla punteggiatura della lingua.
  ///
  /// In it, this message translates to:
  /// **': '**
  String get reportFieldSeparator;

  /// Campo: chi ha registrato l'evento.
  ///
  /// In it, this message translates to:
  /// **'Registrato da'**
  String get reportFieldReporter;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Valore del campo 'Registrato da': un testimone.
  ///
  /// In it, this message translates to:
  /// **'un testimone'**
  String get reportReporterWitness;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Valore del campo 'Registrato da': la persona che ha avuto l'evento.
  ///
  /// In it, this message translates to:
  /// **'la persona stessa'**
  String get reportReporterSelf;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Campo: fattori di contesto prima dell'evento.
  ///
  /// In it, this message translates to:
  /// **'Fattori di contesto'**
  String get reportFieldContext;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Campo: stato d'animo prima dell'evento.
  ///
  /// In it, this message translates to:
  /// **'Stato d\'animo'**
  String get reportFieldMood;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Campo: farmaci (dose presa o no).
  ///
  /// In it, this message translates to:
  /// **'Farmaci'**
  String get reportFieldMeds;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Campo: numero di dosi non prese. Tono neutro.
  ///
  /// In it, this message translates to:
  /// **'Dosi non prese'**
  String get reportFieldMissedDoses;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Campo: durata dell'evento.
  ///
  /// In it, this message translates to:
  /// **'Durata'**
  String get reportFieldDuration;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Campo: confusione dopo l'evento.
  ///
  /// In it, this message translates to:
  /// **'Confusione'**
  String get reportFieldConfusion;

  /// TESTO CLINICO: tradurre letteralmente, non semplificare. Campo: sintomi descritti.
  ///
  /// In it, this message translates to:
  /// **'Sintomi'**
  String get reportFieldSymptoms;

  /// Campo: nota libera.
  ///
  /// In it, this message translates to:
  /// **'Nota'**
  String get reportFieldNote;

  /// Tooltip del cestino accanto a un evento.
  ///
  /// In it, this message translates to:
  /// **'Elimina questo evento'**
  String get reportDeleteEvent;

  /// Riquadro: numero di eventi nel periodo.
  ///
  /// In it, this message translates to:
  /// **'Eventi nel periodo'**
  String get reportStatEvents;

  /// Riquadro: numero di eventi nel mese corrente.
  ///
  /// In it, this message translates to:
  /// **'Questo mese'**
  String get reportStatThisMonth;

  /// Riquadro: numero di eventi da completare.
  ///
  /// In it, this message translates to:
  /// **'Da completare'**
  String get reportStatDrafts;

  /// Screen reader per un riquadro numerico: etichetta e numero.
  ///
  /// In it, this message translates to:
  /// **'{label}: {value}'**
  String reportStatSemantics(String label, String value);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
        'ar',
        'en',
        'es',
        'fr',
        'it',
        'uk'
      ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'it':
      return AppLocalizationsIt();
    case 'uk':
      return AppLocalizationsUk();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
