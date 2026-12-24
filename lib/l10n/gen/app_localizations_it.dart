// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get shellTabToday => 'Oggi';

  @override
  String get shellTabTodayTooltip =>
      'Oggi: registra un evento, check-in e farmaci';

  @override
  String get shellTabDiary => 'Diario';

  @override
  String get shellTabDiaryTooltip => 'Diario: tutti gli eventi nel calendario';

  @override
  String get shellTabPatterns => 'Andamento';

  @override
  String get shellTabPatternsTooltip => 'Andamento: riepilogo dei tuoi dati';

  @override
  String get shellTabMore => 'Altro';

  @override
  String get shellTabMoreTooltip =>
      'Altro: farmaci, contatti, impostazioni, report';

  @override
  String get sosButtonLabel => 'SOS';

  @override
  String get sosButtonTooltip => 'SOS: chiama aiuto o i tuoi contatti';

  @override
  String get firstAidPersonalTitle => 'Indicazioni personali';

  @override
  String get firstAidDoTitle => 'Cosa fare';

  @override
  String get firstAidDo1 => 'Resta con la persona e guarda l\'ora.';

  @override
  String get firstAidDo2 => 'Proteggi la testa con qualcosa di morbido.';

  @override
  String get firstAidDo3 =>
      'Allontana gli oggetti duri o taglienti. Allenta ciò che stringe al collo.';

  @override
  String get firstAidDo4 =>
      'Durante le scosse non spostarla, a meno che non sia in pericolo (strada, acqua, fuoco, scale).';

  @override
  String get firstAidDo5 =>
      'Solo quando le scosse sono finite: girala su un fianco (posizione laterale di sicurezza).';

  @override
  String get firstAidDo6 =>
      'Resta finché non è di nuovo sveglia e orientata. Parlale con calma e controlla se si è ferita.';

  @override
  String get firstAidDontTitle => 'Cosa non fare';

  @override
  String get firstAidDont1 => 'Non trattenere i movimenti.';

  @override
  String get firstAidDont2 =>
      'Non mettere nulla in bocca: né dita, né oggetti, né acqua o cibo. Unica eccezione: il farmaco di emergenza prescritto dal medico, se è scritto nelle indicazioni personali e sai come darlo.';

  @override
  String get firstAidDont3 =>
      'Non dare da bere o da mangiare finché non è del tutto sveglia.';

  @override
  String get firstAidCall112Title => 'Quando chiamare il 112';

  @override
  String get firstAidCall1 => 'La crisi dura più di 5 minuti.';

  @override
  String get firstAidCall2 =>
      'Una crisi segue l\'altra senza che la persona si riprenda in mezzo.';

  @override
  String get firstAidCall3 =>
      'Respira con difficoltà o non si risveglia dopo la crisi.';

  @override
  String get firstAidCall4 =>
      'Si è ferita, la crisi è avvenuta in acqua, o la persona è incinta.';

  @override
  String get firstAidRescuerFallback =>
      'Questa persona ha l\'epilessia. Se ha una crisi: proteggi la testa, non trattenerla, non metterle nulla in bocca; quando le scosse finiscono, girala su un fianco. Chiama il 112 se la crisi dura più di 5 minuti.';

  @override
  String get sosTitle => 'SOS';

  @override
  String get sosIntro => 'Niente parte da solo: scegli tu chi chiamare.';

  @override
  String get sosCall112 => 'Chiama il 112';

  @override
  String get sosCall112Failed =>
      'Non riesco ad aprire il telefono. Chiama il 112 da un altro telefono.';

  @override
  String get sosRescuerHeading => 'Per chi ti soccorre';

  @override
  String get sosRescuerIntro => 'Puoi mostrare questa pagina a chi è con te.';

  @override
  String get sosNoContactsTitle => 'Nessun contatto di emergenza';

  @override
  String get sosNoContactsBody =>
      'Aggiungi una persona da chiamare o avvisare con un tocco.';

  @override
  String get sosAddContact => 'Aggiungi un contatto';

  @override
  String get sosContactsTitle => 'I tuoi contatti';

  @override
  String sosContactNameRelation(String name, String relation) {
    return '$name · $relation';
  }

  @override
  String get sosCallContact => 'Chiama';

  @override
  String sosCallContactSemantic(String name) {
    return 'Chiama $name';
  }

  @override
  String sosCallContactFailed(String name) {
    return 'Non riesco ad aprire il telefono per $name.';
  }

  @override
  String get sosSms => 'SMS';

  @override
  String sosSmsSemantic(String name) {
    return 'Scrivi un SMS a $name: lo invii tu';
  }

  @override
  String sosSmsFailed(String name) {
    return 'Non riesco ad aprire i messaggi per $name.';
  }

  @override
  String get sosSmsBody =>
      'Ho bisogno di aiuto. Puoi chiamarmi o raggiungermi? (messaggio da Aura)';

  @override
  String get sosGeneralInstructionsTitle => 'Indicazioni generali';

  @override
  String get sosPersonalInstructionsTitle => 'Indicazioni personali';

  @override
  String get sosWriteInstructions => 'Scrivi le tue indicazioni';

  @override
  String checkinTitle(String step) {
    return 'Check-in · $step';
  }

  @override
  String checkinProgress(int n, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'Domanda $n di $total',
      one: 'Domanda $n di 1',
    );
    return '$_temp0';
  }

  @override
  String get checkinStepSleep => 'Sonno';

  @override
  String get checkinQuestionSleep => 'Com\'è andato il sonno stanotte?';

  @override
  String get checkinStepHours => 'Ore di sonno';

  @override
  String get checkinQuestionHours => 'Quante ore hai dormito, più o meno?';

  @override
  String get checkinStepCircumstances => 'Circostanze';

  @override
  String get checkinQuestionCircumstances =>
      'C\'è qualcosa da segnare per oggi o ieri sera?';

  @override
  String get checkinStepNote => 'Nota';

  @override
  String get checkinQuestionNote => 'Vuoi aggiungere una nota?';

  @override
  String get checkinCircumstancesHelper =>
      'Sono circostanze da riferire al medico, non per forza cause. Puoi anche saltare.';

  @override
  String get checkinSkipHelper => 'Puoi anche saltare.';

  @override
  String get checkinSave => 'Salva il check-in';

  @override
  String get checkinNext => 'Avanti';

  @override
  String get checkinBack => 'Indietro';

  @override
  String get checkinSkip => 'Non so / salta';

  @override
  String get checkinSkipAndSave => 'Salta e salva';

  @override
  String get checkinSaved => 'Check-in salvato.';

  @override
  String get checkinQualityTerrible => 'Pessimo';

  @override
  String get checkinQualityPoor => 'Scarso';

  @override
  String get checkinQualitySoSo => 'Così così';

  @override
  String get checkinQualityGood => 'Buono';

  @override
  String get checkinQualityExcellent => 'Ottimo';

  @override
  String get checkinHoursFourOrLess => '4 o meno';

  @override
  String get checkinHoursTenOrMore => '10 o più';

  @override
  String get checkinNoteLabel => 'Nota (facoltativa)';

  @override
  String get checkinDictateHelper =>
      'Puoi dettare col microfono della tastiera.';

  @override
  String get homeTitle => 'Aura · Oggi';

  @override
  String get homeSeizureButton => 'Ho avuto una crisi';

  @override
  String get homeAuraButton => 'Ho avuto un\'aura';

  @override
  String get homeCaptureHint =>
      'Un tocco registra l\'orario. I dettagli puoi aggiungerli dopo.';

  @override
  String get homeCaptureSemanticHint =>
      'Registra subito l\'orario e apre le domande';

  @override
  String get homeWitnessButton => 'Sto assistendo a una crisi';

  @override
  String get homeUnreadableData =>
      'Alcuni dati salvati non sono leggibili e sono stati conservati a parte.';

  @override
  String get homeUnreadableDismiss => 'Ho capito';

  @override
  String homeDraftsTitle(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n registrazioni da completare',
      one: '1 registrazione da completare',
    );
    return '$_temp0';
  }

  @override
  String get homeDraftsBody =>
      'Quando te la senti. Anche solo l\'orario è già utile.';

  @override
  String get homeCheckinTodo => 'Check-in di oggi: da fare';

  @override
  String get homeCheckinDone => 'Check-in di oggi: fatto';

  @override
  String get homeCheckinPrompt =>
      'Com\'è andata la notte? Un minuto, e puoi saltare quello che non sai.';

  @override
  String get homeCheckinStart => 'Fai il check-in';

  @override
  String get homeCheckinEdit => 'Modifica il check-in';

  @override
  String homeCheckinSleep(String quality) {
    return 'Sonno: $quality';
  }

  @override
  String homeCheckinHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Ore di sonno: circa $hours',
      one: 'Ore di sonno: circa 1',
    );
    return '$_temp0';
  }

  @override
  String homeCheckinFactors(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n circostanze segnate',
      one: '1 circostanza segnata',
    );
    return '$_temp0';
  }

  @override
  String get homeCheckinRecorded => 'Registrato.';

  @override
  String get homeDosesTitle => 'Farmaci di oggi';

  @override
  String get homeDosesNone =>
      'Nessuna dose prevista oggi. Se vuoi, puoi inserire la terapia e i suoi orari.';

  @override
  String get homeSetTherapy => 'Imposta la terapia';

  @override
  String get homeDoseSkippedNote =>
      'Segnarlo aiuta il medico a regolare la terapia. Per recuperare una dose chiedi al medico o al farmacista.';

  @override
  String homeDoseNameWithDose(String medication, String dose) {
    return '$medication · $dose';
  }

  @override
  String homeDoseTimeAndName(String time, String medication) {
    return '$time  $medication';
  }

  @override
  String get homeDoseChange => 'Cambia';

  @override
  String homeDoseChangeSemantic(String medication, String time) {
    return 'Cambia lo stato di $medication delle $time';
  }

  @override
  String get homeRecentTitle => 'Ultimi eventi';

  @override
  String get homeRecentEmpty => 'Nessun evento completato.';

  @override
  String get homeOpenDiary => 'Vedi tutto nel Diario';

  @override
  String homeEventSeizure(String date) {
    return 'Crisi · $date';
  }

  @override
  String homeEventSeizureWitness(String date) {
    return 'Crisi (registrata da un testimone) · $date';
  }

  @override
  String homeEventAura(String date) {
    return 'Aura · $date';
  }

  @override
  String homeEventAuraWitness(String date) {
    return 'Aura (registrata da un testimone) · $date';
  }

  @override
  String get homeEventDraft => 'Bozza: tocca per completare';

  @override
  String homeEventDetails(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n dettagli registrati',
      one: '1 dettaglio registrato',
    );
    return '$_temp0';
  }

  @override
  String get captureStepFreeTextTitle => 'A parole tue';

  @override
  String get captureStepFreeTextQuestion =>
      'Descrivi a parole tue cosa ricordi';

  @override
  String get captureStepFreeTextWitnessQuestion =>
      'Descrivi a parole tue cosa hai visto';

  @override
  String get captureStepMoodTitle => 'Stato d\'animo';

  @override
  String get captureStepMoodQuestion => 'Come ti sentivi prima?';

  @override
  String get captureStepMoodWitnessQuestion => 'Com\'era la persona prima?';

  @override
  String get captureStepMedsTitle => 'Farmaci';

  @override
  String get captureStepMedsQuestion =>
      'Negli ultimi giorni c\'è stata qualche dose presa in ritardo o non presa?';

  @override
  String get captureStepMedsWitnessQuestion =>
      'Sai se negli ultimi giorni c\'è stata qualche dose presa in ritardo o non presa?';

  @override
  String get captureStepMissedDosesTitle => 'Dosi non prese';

  @override
  String get captureStepMissedDosesQuestion =>
      'Più o meno quante dosi non prese o prese in ritardo?';

  @override
  String get captureStepMissedDosesWitnessQuestion =>
      'Sai più o meno quante dosi non prese o prese in ritardo?';

  @override
  String get captureStepContextTitle => 'Cosa c\'era prima';

  @override
  String get captureStepContextQuestion => 'Cosa c\'era prima?';

  @override
  String get captureStepContextWitnessQuestion =>
      'Cosa c\'era prima, per quanto sai?';

  @override
  String get captureStepSensesTitle => 'Prima';

  @override
  String get captureStepSensesQuestion => 'Hai sentito qualcosa poco prima?';

  @override
  String get captureStepSensesWitnessQuestion =>
      'La persona ha detto di aver sentito qualcosa poco prima?';

  @override
  String get captureStepAuraTypeTitle => 'Tipo di aura';

  @override
  String get captureStepAuraTypeQuestion => 'Che tipo di aura hai percepito?';

  @override
  String get captureStepAuraTypeWitnessQuestion =>
      'Che cosa ha detto di aver percepito?';

  @override
  String get captureStepBodyTitle => 'Il corpo';

  @override
  String get captureStepBodyQuestion => 'Cosa ha fatto il corpo?';

  @override
  String get captureStepAwarenessTitle => 'La presenza';

  @override
  String get captureStepAwarenessQuestion =>
      'Eri presente? Ti rendevi conto di cosa succedeva?';

  @override
  String get captureStepAwarenessWitnessQuestion =>
      'La persona era presente? Rispondeva?';

  @override
  String get captureStepAfterTitle => 'Dopo';

  @override
  String get captureStepAfterQuestion => 'Cosa è successo subito dopo?';

  @override
  String get captureStepAuraDurationTitle => 'Durata';

  @override
  String get captureStepAuraDurationQuestion => 'Quanto è durata circa?';

  @override
  String get captureStepConfusionTitle => 'Confusione';

  @override
  String get captureStepConfusionQuestion =>
      'Ti sentivi in confusione o poco presente?';

  @override
  String get captureStepConfusionWitnessQuestion =>
      'La persona era confusa o poco presente?';

  @override
  String captureProgress(int n, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'Domanda $n di $total',
      one: 'Domanda $n di 1',
    );
    return '$_temp0';
  }

  @override
  String get captureFinalSummarySemantic => 'Riepilogo finale';

  @override
  String get captureReviewTitle => 'Proposta';

  @override
  String get captureAuraReviewTitle => 'Riepilogo';

  @override
  String get captureSeeProposal => 'Vedi proposta';

  @override
  String get captureSeeSummary => 'Vedi riepilogo';

  @override
  String get captureNext => 'Avanti';

  @override
  String get captureBack => 'Indietro';

  @override
  String get captureSkip => 'Non ricordo / salta';

  @override
  String captureRegisteredAt(String time) {
    return 'Registrata alle $time';
  }

  @override
  String get captureAlreadySaved => 'È già salvata. Puoi chiudere quando vuoi.';

  @override
  String get captureChangeTime => 'È successo prima? Cambia ora';

  @override
  String captureAnswerQuestions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Rispondi a $count domande',
      one: 'Rispondi a 1 domanda',
    );
    return '$_temp0';
  }

  @override
  String get captureEnoughNow => 'Basta così';

  @override
  String get capturePauseTitle => 'Per ora basta così';

  @override
  String get capturePauseBody =>
      'Se ricordi altro, scrivilo ora. Se sei stanco, riposa: è tutto salvato.';

  @override
  String get captureWriteNow => 'Scrivi due parole adesso';

  @override
  String get captureMoreQuestions => 'Continua con altre domande';

  @override
  String get captureMoreAnswers => 'Altre risposte';

  @override
  String get captureWhenTitle => 'Quando è successo?';

  @override
  String captureMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minuti fa',
      one: '1 minuto fa',
    );
    return '$_temp0';
  }

  @override
  String get captureHourAgo => 'Un\'ora fa';

  @override
  String get captureChooseDateTime => 'Scegli giorno e ora';

  @override
  String get captureSavedMessage => 'Registrazione salvata';

  @override
  String get captureNoteLabel => 'Cosa ricordi';

  @override
  String get captureWitnessNoteLabel => 'Cosa hai visto';

  @override
  String get captureNoteHint =>
      'Es. \"ho sentito un odore strano, poi non ricordo\"';

  @override
  String get captureWitnessNoteHint =>
      'Es. \"è caduto, si è irrigidito, poi scosse alle braccia\"';

  @override
  String get captureDictateHelper =>
      'Puoi dettare col microfono della tastiera.';

  @override
  String get captureSuggestionsTitle => 'Riconosci qualcosa di questo?';

  @override
  String get captureSuggestionsBody =>
      'Suggerimenti dal testo: tocca per aggiungerli. Non vengono scelti da soli.';

  @override
  String captureSuggestedBy(String words) {
    return 'Suggerito dalle parole \"$words\"';
  }

  @override
  String captureContextSuggestedBy(String words) {
    return 'Circostanza suggerita dalle parole \"$words\"';
  }

  @override
  String get captureNarrativeCopied => 'Racconto copiato nelle tue parole.';

  @override
  String get captureNotEnoughDetails =>
      'Non ci sono abbastanza dettagli per proporre una categoria. Puoi comunque salvare l\'evento e completarlo più tardi.';

  @override
  String get captureProposedCategory => 'Categoria proposta (da confermare)';

  @override
  String captureConfidence(String level) {
    return 'Confidenza: $level';
  }

  @override
  String get captureToClarify => 'Da chiarire col medico';

  @override
  String get captureAlternatives => 'Altre letture possibili';

  @override
  String get captureSaveEvent => 'Salva evento';

  @override
  String get captureDeleteSeizure => 'Elimina questa crisi';

  @override
  String get captureAuraBanner =>
      'Aura registrata come episodio autonomo. Parlane col medico se si ripete o cambia.';

  @override
  String get captureAuraSummaryTitle => 'Riepilogo aura';

  @override
  String get captureAuraMood => 'Umore';

  @override
  String get captureAuraMeds => 'Farmaci';

  @override
  String get captureAuraMissedDoses => 'Dosi non prese';

  @override
  String get captureAuraType => 'Tipo di aura';

  @override
  String get captureAuraDuration => 'Durata';

  @override
  String get captureAuraConfusion => 'Confusione';

  @override
  String get captureAuraNoDetails =>
      'Non hai selezionato dettagli. Puoi salvarla comunque e completarla più tardi.';

  @override
  String get captureSaveAura => 'Salva aura';

  @override
  String get captureDeleteAura => 'Elimina questa aura';

  @override
  String get captureNarrativeTitle => 'Il racconto';

  @override
  String get captureNarrativeBody =>
      'Composto dalle risposte date, senza interpretarle.';

  @override
  String get captureNarrativeCopy => 'Copia nelle tue parole per correggerlo';

  @override
  String get captureNarrativeAlreadyCopied => 'Già copiato nelle tue parole';

  @override
  String get captureRecordedByWitness => 'Registrato da un testimone';

  @override
  String captureTimedDuration(String duration) {
    return 'Durata cronometrata: $duration';
  }

  @override
  String get captureSeenTitle => 'Cosa è stato visto';

  @override
  String get captureDescribedTitle => 'Cosa hai descritto';

  @override
  String get captureNothingSelected => 'Niente selezionato.';

  @override
  String get captureWitnessWords => 'Parole del testimone';

  @override
  String get captureYourWords => 'Le tue parole';

  @override
  String get captureContextTitle => 'Circostanze prima (non per forza cause)';

  @override
  String get captureBackToEdit => 'Torna a modificare';

  @override
  String get captureHelperFreeText =>
      'Scrivi o detta quello che ricordi, anche a frammenti. Se non ricordi, puoi chiedere a chi era con te, oppure saltare: ti guido con delle domande.';

  @override
  String get captureHelperFreeTextWitness =>
      'Scrivi o detta quello che hai visto, nell\'ordine in cui è successo. Se preferisci, salta: ti guido con delle domande.';

  @override
  String get captureHelperContext =>
      'Sono circostanze da riferire al medico, non per forza cause.';

  @override
  String get captureHelperMeds =>
      'Serve come contesto per il medico, non come prova della causa.';

  @override
  String get captureHelperMissedDoses =>
      'Non recuperare dosi senza indicazione del medico o farmacista.';

  @override
  String get captureHelperWitnessHearsay =>
      'Solo se la persona te l\'ha detto o l\'hai notato. Altrimenti salta: potrà aggiungerlo lei dopo.';

  @override
  String get captureHelperWitness =>
      'Tocca ciò che hai visto. Se non lo sai, salta.';

  @override
  String get captureHelperSelf =>
      'Tocca tutto ciò che riconosci. Puoi anche saltare.';

  @override
  String captureDurationSeconds(int s) {
    String _temp0 = intl.Intl.pluralLogic(
      s,
      locale: localeName,
      other: '$s s',
      one: '1 s',
    );
    return '$_temp0';
  }

  @override
  String captureDurationMinutesSeconds(int m, int s) {
    String _temp0 = intl.Intl.pluralLogic(
      m,
      locale: localeName,
      other: '$m min $s s',
      one: '1 min $s s',
    );
    return '$_temp0';
  }

  @override
  String get witnessTitle => 'Sto assistendo a una crisi';

  @override
  String get witnessOverThreshold =>
      'Sono passati più di 5 minuti. Chiama il 112 adesso.';

  @override
  String get witnessStartedEarlier => 'È iniziata prima: +30 secondi';

  @override
  String get witnessStop => 'La crisi è finita: ferma';

  @override
  String get witnessExitTitle => 'Vuoi uscire?';

  @override
  String get witnessExitBody =>
      'Il cronometro sta ancora andando. Puoi fermarlo e registrare la crisi, oppure uscire senza registrare nulla.';

  @override
  String get witnessExitContinue => 'Continua';

  @override
  String get witnessExitDiscard => 'Esci senza registrare';

  @override
  String get witnessExitStop => 'Ferma e registra';

  @override
  String get witnessDuration => 'Durata';

  @override
  String witnessDurationSemantic(String duration) {
    return 'Durata: $duration';
  }

  @override
  String get witnessOverFiveMinutes => 'Oltre 5 minuti';

  @override
  String get witnessTimerStarted =>
      'Il cronometro è partito quando hai aperto questa pagina.';

  @override
  String get witnessCall112 => 'Chiama il 112';

  @override
  String get witnessCall112Failed =>
      'Non riesco ad aprire il telefono. Chiama il 112 da un altro telefono.';

  @override
  String witnessCallContact(String name) {
    return 'Chiama $name';
  }

  @override
  String witnessCallContactRelation(String name, String relation) {
    return 'Chiama $name ($relation)';
  }

  @override
  String witnessCallContactFailed(String name) {
    return 'Non riesco ad aprire il telefono per $name. Chiama da un altro telefono.';
  }

  @override
  String get commonCancel => 'Annulla';

  @override
  String get commonDelete => 'Elimina';

  @override
  String get commonSave => 'Salva';

  @override
  String get commonOk => 'OK';

  @override
  String commonMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months mesi',
      one: '1 mese',
    );
    return '$_temp0';
  }

  @override
  String get commonDeleteEventTitle => 'Eliminare questo evento?';

  @override
  String get commonDeleteEventMessage =>
      'L\'evento verrà rimosso dal diario e dal report. L\'azione non è annullabile.';

  @override
  String get commonMachineTranslationWarning =>
      'Traduzione automatica, non ancora rivista da un madrelingua. In caso di dubbio fa fede la versione italiana.';

  @override
  String get calendarTitle => 'Diario';

  @override
  String get calendarGoToday => 'Vai a oggi';

  @override
  String get calendarOpenReport => 'Elenco e report PDF per il medico';

  @override
  String get calendarMonthFormat => 'Mese';

  @override
  String get calendarNoEventsDay =>
      'Nessun episodio registrato in questo giorno.';

  @override
  String get calendarLegendSeizure => 'Crisi';

  @override
  String get calendarLegendAura => 'Aura';

  @override
  String get calendarLegendCheckIn => 'Check-in fatto';

  @override
  String calendarDayHeader(String date, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$date: $count episodi.',
      one: '$date: un episodio.',
      zero: '$date: nessun episodio.',
    );
    return '$_temp0';
  }

  @override
  String get calendarCheckInTitle => 'Check-in del giorno';

  @override
  String get calendarCheckInNoDetails => 'Fatto, senza dettagli.';

  @override
  String get calendarSleepQuality0 => 'Sonno: pessimo.';

  @override
  String get calendarSleepQuality1 => 'Sonno: scarso.';

  @override
  String get calendarSleepQuality2 => 'Sonno: così così.';

  @override
  String get calendarSleepQuality3 => 'Sonno: buono.';

  @override
  String get calendarSleepQuality4 => 'Sonno: ottimo.';

  @override
  String calendarSleepHours(String hours) {
    return 'Ore di sonno: $hours.';
  }

  @override
  String calendarFactors(String factors) {
    return 'Fattori: $factors.';
  }

  @override
  String calendarNote(String note) {
    return 'Nota: $note';
  }

  @override
  String get calendarAuraDraft => 'Aura da completare.';

  @override
  String get calendarAuraRecorded => 'Aura registrata.';

  @override
  String calendarProposal(String label) {
    return 'Proposta da confermare col medico: $label.';
  }

  @override
  String get calendarSeizureDraft => 'Crisi da completare.';

  @override
  String get calendarRecordedBySelf => 'Registrato da te.';

  @override
  String calendarSeizureAt(String time) {
    return 'Crisi alle $time';
  }

  @override
  String calendarAuraAt(String time) {
    return 'Aura alle $time';
  }

  @override
  String get calendarDeleteEpisode => 'Elimina questo episodio';

  @override
  String get patternsTitle => 'Andamento';

  @override
  String get patternsPeriodLabel => 'Periodo mostrato';

  @override
  String get patternsEmptyTitle => 'Servono ancora alcune registrazioni';

  @override
  String get patternsEmptyBody =>
      'Per mostrare un andamento servono più episodi e qualche check-in mattutino in questo periodo. Continua a usare il diario quando te la senti: ogni dato aiuta il colloquio col medico.';

  @override
  String patternsSoFar(int seizures, int auras) {
    String _temp0 = intl.Intl.pluralLogic(
      seizures,
      locale: localeName,
      other: 'Crisi: $seizures.',
      one: 'Crisi: 1.',
    );
    String _temp1 = intl.Intl.pluralLogic(
      auras,
      locale: localeName,
      other: 'Aure: $auras.',
      one: 'Aure: 1.',
    );
    return 'Finora nel periodo. $_temp0 $_temp1';
  }

  @override
  String get patternsChartMonthTitle => 'Crisi e aure per mese';

  @override
  String get patternsChartMonthSummary => 'Crisi e aure per mese.';

  @override
  String get patternsChartDayPartTitle => 'Fascia oraria';

  @override
  String get patternsChartDayPartSummary => 'Episodi per fascia oraria.';

  @override
  String get patternsChartWeekdayTitle => 'Giorno della settimana';

  @override
  String get patternsChartWeekdaySummary =>
      'Episodi per giorno della settimana.';

  @override
  String patternsChartItem(String label, int seizures, int auras) {
    String _temp0 = intl.Intl.pluralLogic(
      seizures,
      locale: localeName,
      other: 'Crisi: $seizures.',
      one: 'Crisi: 1.',
    );
    String _temp1 = intl.Intl.pluralLogic(
      auras,
      locale: localeName,
      other: 'Aure: $auras.',
      one: 'Aure: 1.',
    );
    return '$label. $_temp0 $_temp1';
  }

  @override
  String get patternsLegendSeizures => 'Crisi (barra piena)';

  @override
  String get patternsLegendAuras => 'Aure (barra a righe)';

  @override
  String get patternsFactorsTitle =>
      'Fattori del check-in nei giorni con episodi';

  @override
  String get patternsTherapyTitle => 'Terapia';

  @override
  String get patternsStatSeizures => 'Crisi';

  @override
  String patternsStatSeizuresSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Crisi nel periodo: $count.',
      one: 'Crisi nel periodo: 1.',
    );
    return '$_temp0';
  }

  @override
  String get patternsStatAuras => 'Aure';

  @override
  String patternsStatAurasSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Aure nel periodo: $count.',
      one: 'Aure nel periodo: 1.',
    );
    return '$_temp0';
  }

  @override
  String get patternsMedianLabel =>
      'Intervallo mediano fra crisi (aure escluse)';

  @override
  String get patternsMedianNone =>
      'Intervallo mediano fra crisi: non calcolabile, servono almeno due crisi.';

  @override
  String patternsMedianSemantics(String interval) {
    return 'Intervallo mediano fra crisi, aure escluse: $interval.';
  }

  @override
  String get medsTitle => 'Farmaci';

  @override
  String get medsAdd => 'Aggiungi farmaco';

  @override
  String get medsIntro =>
      'Questo elenco serve per i promemoria e per il report. Non cambiare dosi o orari della terapia senza averne parlato col medico.';

  @override
  String get medsTherapyHeader => 'Terapia';

  @override
  String get medsEmpty =>
      'Nessun farmaco inserito. Tocca \"Aggiungi farmaco\" per iniziare.';

  @override
  String medsHistoryHeader(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Ultimi $days giorni',
      one: 'Ultimo giorno',
    );
    return '$_temp0';
  }

  @override
  String get medsHistoryIntro =>
      'Tocca un giorno per vedere o correggere le assunzioni. Segnare anche le dosi non prese aiuta il medico a regolare la terapia.';

  @override
  String get medsNoLogs => 'Ancora nessuna assunzione registrata.';

  @override
  String medsDose(String dose) {
    return 'Dose: $dose';
  }

  @override
  String get medsNoTimes => 'Nessun orario impostato.';

  @override
  String medsTimes(String times) {
    return 'Orari: $times';
  }

  @override
  String get medsStatusActive => 'In terapia';

  @override
  String get medsStatusSuspended => 'Sospeso';

  @override
  String medsEditTooltip(String name) {
    return 'Modifica $name';
  }

  @override
  String medsDeleteTooltip(String name) {
    return 'Elimina $name';
  }

  @override
  String medsDeleteTitle(String name) {
    return 'Eliminare $name?';
  }

  @override
  String get medsDeleteMessage =>
      'Il farmaco esce dalla terapia e dai promemoria. Le assunzioni già registrate restano nello storico, col suo nome. Se vuoi solo interromperlo per un periodo, spegni \"Attivo\".';

  @override
  String get medsSwitchActive => 'Attivo';

  @override
  String get medsActiveSubtitle =>
      'Riceve i promemoria e compare nelle dosi di oggi.';

  @override
  String get medsSuspendedSubtitle =>
      'Niente promemoria finché non lo riattivi.';

  @override
  String medsSummaryTaken(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Prese: $count.',
      one: 'Prese: 1.',
    );
    return '$_temp0';
  }

  @override
  String medsSummaryLate(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'In ritardo: $count.',
      one: 'In ritardo: 1.',
    );
    return '$_temp0';
  }

  @override
  String medsSummarySkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Non prese: $count.',
      one: 'Non prese: 1.',
    );
    return '$_temp0';
  }

  @override
  String medsSummaryOpen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Da indicare: $count.',
      one: 'Da indicare: 1.',
    );
    return '$_temp0';
  }

  @override
  String get medsToday => 'Oggi';

  @override
  String medsDoseLine(String time, String name) {
    return '$time, $name';
  }

  @override
  String medsDoseSheetTitle(String name, String time) {
    return '$name, $time';
  }

  @override
  String get medsDoseScheduled => 'In programma';

  @override
  String get medsDoseNotIndicated => 'Non ancora indicata';

  @override
  String get medsTimePickerHelp => 'Orario della dose';

  @override
  String get medsNameRequired => 'Scrivi il nome del farmaco';

  @override
  String get medsNew => 'Nuovo farmaco';

  @override
  String get medsEdit => 'Modifica farmaco';

  @override
  String get medsNameLabel => 'Nome del farmaco';

  @override
  String get medsDoseLabel => 'Dose (come la scrivi tu)';

  @override
  String get medsDoseHint => 'Es. 500 mg, 1 compressa';

  @override
  String get medsTimesHeader => 'Orari';

  @override
  String get medsNoTimesEditor =>
      'Nessun orario. Senza orari non arrivano promemoria.';

  @override
  String medsChangeTime(String time) {
    return 'Cambia orario $time';
  }

  @override
  String medsRemoveTime(String time) {
    return 'Togli orario $time';
  }

  @override
  String get medsAddTime => 'Aggiungi orario';

  @override
  String get medsActiveNow => 'In terapia ora';

  @override
  String get medsActiveNowSubtitle => 'Spegni per segnarlo come sospeso.';

  @override
  String get contactsTitle => 'Contatti & SOS';

  @override
  String get contactsOpenSos => 'Apri la schermata SOS';

  @override
  String get contactsCallsNote =>
      'Le chiamate e i messaggi partono solo quando li tocchi tu: l\'app non avvisa nessuno da sola.';

  @override
  String get contactsHeader => 'Contatti di emergenza';

  @override
  String get contactsEmpty =>
      'Nessun contatto. Aggiungi una persona da chiamare in caso di bisogno.';

  @override
  String get contactsAdd => 'Aggiungi contatto';

  @override
  String contactsCall(String name) {
    return 'Chiama $name';
  }

  @override
  String get contactsCallFailed =>
      'Non è stato possibile avviare la chiamata. Controlla il numero.';

  @override
  String contactsEditTooltip(String name) {
    return 'Modifica $name';
  }

  @override
  String contactsDeleteTooltip(String name) {
    return 'Elimina $name';
  }

  @override
  String contactsDeleteTitle(String name) {
    return 'Eliminare $name?';
  }

  @override
  String get contactsDeleteMessage =>
      'Il contatto non comparirà più nella schermata SOS.';

  @override
  String get contactsNew => 'Nuovo contatto';

  @override
  String get contactsEdit => 'Modifica contatto';

  @override
  String get contactsNameLabel => 'Nome';

  @override
  String get contactsPhoneLabel => 'Telefono';

  @override
  String get contactsRelationLabel => 'Relazione (facoltativo)';

  @override
  String get contactsRelationHint => 'Es. sorella, collega, vicino';

  @override
  String get contactsNameRequired => 'Scrivi un nome';

  @override
  String get contactsPhoneRequired => 'Scrivi un numero di telefono';

  @override
  String get contactsInstructionsHeader => 'Istruzioni per chi mi soccorre';

  @override
  String get contactsInstructionsIntro =>
      'Compaiono nella schermata SOS e quando un testimone usa l\'app. Scrivi solo ciò che hai concordato col tuo medico.';

  @override
  String get contactsInstructionsHint =>
      'Es.: ho una terapia di emergenza prescritta e dove si trova; chi avvisare; cosa mi aiuta quando mi riprendo.';

  @override
  String get contactsInstructionsSaved => 'Istruzioni salvate.';

  @override
  String get contactsInstructionsSave => 'Salva istruzioni';

  @override
  String get settingsTitle => 'Impostazioni';

  @override
  String get settingsAppearance => 'Aspetto';

  @override
  String get settingsThemeSystem => 'Come il telefono';

  @override
  String get settingsThemeLight => 'Chiaro';

  @override
  String get settingsThemeDark => 'Scuro';

  @override
  String get settingsHighContrast => 'Alto contrasto';

  @override
  String get settingsHighContrastSubtitle =>
      'Colori più netti, bordi più evidenti.';

  @override
  String settingsTextSize(String percent) {
    return 'Dimensione del testo: $percent';
  }

  @override
  String get settingsPreview => 'Anteprima';

  @override
  String get settingsPreviewQuestion => 'Come ti senti adesso?';

  @override
  String get settingsPreviewSkip => 'Puoi sempre rispondere \"Non ricordo\".';

  @override
  String get settingsReminders => 'Promemoria';

  @override
  String get settingsRemindersIntro =>
      'Notifiche solo sul telefono. Il testo è neutro: non compaiono nomi di farmaci né la parola \"crisi\".';

  @override
  String get settingsNotificationsDenied =>
      'Le notifiche non sono consentite per Aura. Puoi attivarle dalle impostazioni del telefono e poi riprovare qui.';

  @override
  String get settingsMorningCheckIn => 'Check-in del mattino';

  @override
  String get settingsMorningCheckInSubtitle =>
      'Un promemoria per dire com\'è andata la notte.';

  @override
  String get settingsCheckInTime => 'Orario del check-in';

  @override
  String get settingsMedReminders => 'Promemoria dei farmaci';

  @override
  String get settingsMedRemindersSubtitle =>
      'Agli orari inseriti in Farmaci, per i farmaci in terapia.';

  @override
  String get settingsPrivacy => 'Privacy';

  @override
  String get settingsPrivacyLocal =>
      'Il diario, i farmaci, i check-in e i contatti restano solo su questo telefono, salvati in forma cifrata.';

  @override
  String get settingsPrivacyOffline =>
      'L\'app non usa internet: non ha server, account né statistiche d\'uso, e non invia i tuoi dati a nessuno.';

  @override
  String get settingsPrivacySos =>
      'Il pulsante SOS chiama o prepara un messaggio per i tuoi contatti solo quando lo tocchi tu. Nessun invio automatico.';

  @override
  String get settingsPrivacyPdf =>
      'Il PDF per il medico lo condividi tu, quando e con chi vuoi. Una volta condiviso non è più cifrato: chi lo riceve può leggerlo.';

  @override
  String get settingsLanguage => 'Lingua';

  @override
  String get settingsAppLanguage => 'Lingua dell\'app';

  @override
  String get settingsReportLanguage => 'Lingua del report per il medico';

  @override
  String get moreTitle => 'Altro';

  @override
  String get moreMeds => 'Farmaci';

  @override
  String get moreMedsSubtitle => 'Terapia, orari e assunzioni';

  @override
  String get moreContacts => 'Contatti & SOS';

  @override
  String get moreContactsSubtitle =>
      'Chi chiamare e istruzioni per chi ti soccorre';

  @override
  String get moreReport => 'Report per il medico';

  @override
  String get moreReportSubtitle => 'Elenco degli eventi e PDF da condividere';

  @override
  String get moreSettings => 'Impostazioni';

  @override
  String get moreSettingsSubtitle => 'Tema, testo, promemoria, privacy';

  @override
  String get reportTitle => 'Report per il medico';

  @override
  String get reportExportTooltip => 'Esporta PDF per il medico';

  @override
  String get reportNothingToExport => 'Niente da esportare in questo periodo.';

  @override
  String get reportPdfFailed => 'Non è stato possibile creare il PDF. Riprova.';

  @override
  String get reportPeriodLabel => 'Periodo del report';

  @override
  String get reportPeriodAll => 'Tutto';

  @override
  String get reportPdfLanguage => 'Lingua del PDF per il medico';

  @override
  String get reportCreatePdf => 'Crea il PDF per il medico';

  @override
  String get reportNoEvents => 'Nessun evento registrato in questo periodo.';

  @override
  String get reportCareTitle => 'Terapia e assunzioni';

  @override
  String get reportNoMeds =>
      'Nessun farmaco inserito. Puoi aggiungerli da Altro, Farmaci.';

  @override
  String reportDose(String dose) {
    return 'Dose: $dose';
  }

  @override
  String reportTimes(String times) {
    return 'Orari: $times';
  }

  @override
  String get reportMedActive => 'In terapia.';

  @override
  String get reportMedSuspended => 'Sospeso.';

  @override
  String get reportPatternsTitle => 'Andamento';

  @override
  String get reportPatternsNotEnough =>
      'Dati non ancora sufficienti per descrivere un andamento in questo periodo.';

  @override
  String get reportDraft => 'Bozza da completare';

  @override
  String get reportInsufficient => 'Dettagli insufficienti';

  @override
  String get reportFieldSeparator => ': ';

  @override
  String get reportFieldReporter => 'Registrato da';

  @override
  String get reportReporterWitness => 'un testimone';

  @override
  String get reportReporterSelf => 'la persona stessa';

  @override
  String get reportFieldContext => 'Fattori di contesto';

  @override
  String get reportFieldMood => 'Stato d\'animo';

  @override
  String get reportFieldMeds => 'Farmaci';

  @override
  String get reportFieldMissedDoses => 'Dosi non prese';

  @override
  String get reportFieldDuration => 'Durata';

  @override
  String get reportFieldConfusion => 'Confusione';

  @override
  String get reportFieldSymptoms => 'Sintomi';

  @override
  String get reportFieldNote => 'Nota';

  @override
  String get reportDeleteEvent => 'Elimina questo evento';

  @override
  String get reportStatEvents => 'Eventi nel periodo';

  @override
  String get reportStatThisMonth => 'Questo mese';

  @override
  String get reportStatDrafts => 'Da completare';

  @override
  String reportStatSemantics(String label, String value) {
    return '$label: $value';
  }
}
