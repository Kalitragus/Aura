// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get shellTabToday => 'Today';

  @override
  String get shellTabTodayTooltip =>
      'Today: record an event, check-in and medication';

  @override
  String get shellTabDiary => 'Diary';

  @override
  String get shellTabDiaryTooltip => 'Diary: all events in the calendar';

  @override
  String get shellTabPatterns => 'Patterns';

  @override
  String get shellTabPatternsTooltip => 'Patterns: summary of your data';

  @override
  String get shellTabMore => 'More';

  @override
  String get shellTabMoreTooltip =>
      'More: medication, contacts, settings, report';

  @override
  String get sosButtonLabel => 'SOS';

  @override
  String get sosButtonTooltip => 'SOS: call for help or call your contacts';

  @override
  String get firstAidPersonalTitle => 'Personal instructions';

  @override
  String get firstAidDoTitle => 'What to do';

  @override
  String get firstAidDo1 => 'Stay with the person and check the time.';

  @override
  String get firstAidDo2 => 'Protect their head with something soft.';

  @override
  String get firstAidDo3 =>
      'Move hard or sharp objects away. Loosen anything tight around the neck.';

  @override
  String get firstAidDo4 =>
      'While the jerking lasts, do not move the person, unless they are in danger (road, water, fire, stairs).';

  @override
  String get firstAidDo5 =>
      'Only when the jerking has stopped: turn them onto their side (recovery position).';

  @override
  String get firstAidDo6 =>
      'Stay until they are fully awake and oriented again. Talk to them calmly and check whether they are injured.';

  @override
  String get firstAidDontTitle => 'What not to do';

  @override
  String get firstAidDont1 => 'Do not hold back their movements.';

  @override
  String get firstAidDont2 =>
      'Do not put anything in their mouth: no fingers, no objects, no water or food. The only exception: the emergency medication prescribed by the doctor, if it is written in the personal instructions and you know how to give it.';

  @override
  String get firstAidDont3 =>
      'Do not give them anything to drink or eat until they are fully awake.';

  @override
  String get firstAidCall112Title => 'When to call 112';

  @override
  String get firstAidCall1 => 'The seizure lasts more than 5 minutes.';

  @override
  String get firstAidCall2 =>
      'One seizure follows another without the person recovering in between.';

  @override
  String get firstAidCall3 =>
      'They have difficulty breathing or do not wake up after the seizure.';

  @override
  String get firstAidCall4 =>
      'They are injured, the seizure happened in water, or the person is pregnant.';

  @override
  String get firstAidRescuerFallback =>
      'This person has epilepsy. If they have a seizure: protect their head, do not hold them down, do not put anything in their mouth; when the jerking stops, turn them onto their side. Call 112 if the seizure lasts more than 5 minutes.';

  @override
  String get sosTitle => 'SOS';

  @override
  String get sosIntro => 'Nothing happens on its own: you choose who to call.';

  @override
  String get sosCall112 => 'Call 112';

  @override
  String get sosCall112Failed =>
      'I can\'t open the phone. Call 112 from another phone.';

  @override
  String get sosRescuerHeading => 'For the person helping you';

  @override
  String get sosRescuerIntro =>
      'You can show this page to whoever is with you.';

  @override
  String get sosNoContactsTitle => 'No emergency contacts';

  @override
  String get sosNoContactsBody => 'Add someone to call or alert with one tap.';

  @override
  String get sosAddContact => 'Add a contact';

  @override
  String get sosContactsTitle => 'Your contacts';

  @override
  String sosContactNameRelation(String name, String relation) {
    return '$name · $relation';
  }

  @override
  String get sosCallContact => 'Call';

  @override
  String sosCallContactSemantic(String name) {
    return 'Call $name';
  }

  @override
  String sosCallContactFailed(String name) {
    return 'I can\'t open the phone for $name.';
  }

  @override
  String get sosSms => 'SMS';

  @override
  String sosSmsSemantic(String name) {
    return 'Write an SMS to $name: you send it yourself';
  }

  @override
  String sosSmsFailed(String name) {
    return 'I can\'t open messages for $name.';
  }

  @override
  String get sosSmsBody =>
      'I need help. Can you call me or come to me? (message from Aura)';

  @override
  String get sosGeneralInstructionsTitle => 'General instructions';

  @override
  String get sosPersonalInstructionsTitle => 'Personal instructions';

  @override
  String get sosWriteInstructions => 'Write your instructions';

  @override
  String checkinTitle(String step) {
    return 'Check-in · $step';
  }

  @override
  String checkinProgress(int n, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'Question $n of $total',
      one: 'Question $n of 1',
    );
    return '$_temp0';
  }

  @override
  String get checkinStepSleep => 'Sleep';

  @override
  String get checkinQuestionSleep => 'How did you sleep last night?';

  @override
  String get checkinStepHours => 'Hours of sleep';

  @override
  String get checkinQuestionHours => 'Roughly how many hours did you sleep?';

  @override
  String get checkinStepCircumstances => 'Circumstances';

  @override
  String get checkinQuestionCircumstances =>
      'Is there anything to note for today or last night?';

  @override
  String get checkinStepNote => 'Note';

  @override
  String get checkinQuestionNote => 'Would you like to add a note?';

  @override
  String get checkinCircumstancesHelper =>
      'These are circumstances to tell the doctor about, not necessarily causes. You can also skip.';

  @override
  String get checkinSkipHelper => 'You can also skip.';

  @override
  String get checkinSave => 'Save check-in';

  @override
  String get checkinNext => 'Next';

  @override
  String get checkinBack => 'Back';

  @override
  String get checkinSkip => 'Don\'t know / skip';

  @override
  String get checkinSkipAndSave => 'Skip and save';

  @override
  String get checkinSaved => 'Check-in saved.';

  @override
  String get checkinQualityTerrible => 'Terrible';

  @override
  String get checkinQualityPoor => 'Poor';

  @override
  String get checkinQualitySoSo => 'So-so';

  @override
  String get checkinQualityGood => 'Good';

  @override
  String get checkinQualityExcellent => 'Excellent';

  @override
  String get checkinHoursFourOrLess => '4 or less';

  @override
  String get checkinHoursTenOrMore => '10 or more';

  @override
  String get checkinNoteLabel => 'Note (optional)';

  @override
  String get checkinDictateHelper =>
      'You can dictate with the keyboard microphone.';

  @override
  String get homeTitle => 'Aura · Today';

  @override
  String get homeSeizureButton => 'I had a seizure';

  @override
  String get homeAuraButton => 'I had an aura';

  @override
  String get homeCaptureHint =>
      'One tap records the time. You can add the details later.';

  @override
  String get homeCaptureSemanticHint =>
      'Records the time right away and opens the questions';

  @override
  String get homeWitnessButton => 'I am witnessing a seizure';

  @override
  String get homeUnreadableData =>
      'Some saved data could not be read and has been kept aside.';

  @override
  String get homeUnreadableDismiss => 'Got it';

  @override
  String homeDraftsTitle(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n entries to complete',
      one: '1 entry to complete',
    );
    return '$_temp0';
  }

  @override
  String get homeDraftsBody =>
      'Whenever you feel up to it. Even just the time is already useful.';

  @override
  String get homeCheckinTodo => 'Today\'s check-in: to do';

  @override
  String get homeCheckinDone => 'Today\'s check-in: done';

  @override
  String get homeCheckinPrompt =>
      'How was the night? One minute, and you can skip what you don\'t know.';

  @override
  String get homeCheckinStart => 'Do the check-in';

  @override
  String get homeCheckinEdit => 'Edit the check-in';

  @override
  String homeCheckinSleep(String quality) {
    return 'Sleep: $quality';
  }

  @override
  String homeCheckinHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Hours of sleep: about $hours',
      one: 'Hours of sleep: about 1',
    );
    return '$_temp0';
  }

  @override
  String homeCheckinFactors(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n circumstances noted',
      one: '1 circumstance noted',
    );
    return '$_temp0';
  }

  @override
  String get homeCheckinRecorded => 'Recorded.';

  @override
  String get homeDosesTitle => 'Today\'s medication';

  @override
  String get homeDosesNone =>
      'No doses scheduled today. If you like, you can enter your treatment and its times.';

  @override
  String get homeSetTherapy => 'Set up treatment';

  @override
  String get homeDoseSkippedNote =>
      'Noting it helps the doctor adjust the treatment. To make up for a dose, ask your doctor or pharmacist.';

  @override
  String homeDoseNameWithDose(String medication, String dose) {
    return '$medication · $dose';
  }

  @override
  String homeDoseTimeAndName(String time, String medication) {
    return '$time  $medication';
  }

  @override
  String get homeDoseChange => 'Change';

  @override
  String homeDoseChangeSemantic(String medication, String time) {
    return 'Change the status of $medication at $time';
  }

  @override
  String get homeRecentTitle => 'Recent events';

  @override
  String get homeRecentEmpty => 'No completed events.';

  @override
  String get homeOpenDiary => 'See everything in the Diary';

  @override
  String homeEventSeizure(String date) {
    return 'Seizure · $date';
  }

  @override
  String homeEventSeizureWitness(String date) {
    return 'Seizure (recorded by a witness) · $date';
  }

  @override
  String homeEventAura(String date) {
    return 'Aura · $date';
  }

  @override
  String homeEventAuraWitness(String date) {
    return 'Aura (recorded by a witness) · $date';
  }

  @override
  String get homeEventDraft => 'Draft: tap to complete';

  @override
  String homeEventDetails(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n details recorded',
      one: '1 detail recorded',
    );
    return '$_temp0';
  }

  @override
  String get captureStepFreeTextTitle => 'In your own words';

  @override
  String get captureStepFreeTextQuestion =>
      'Describe in your own words what you remember';

  @override
  String get captureStepFreeTextWitnessQuestion =>
      'Describe in your own words what you saw';

  @override
  String get captureStepMoodTitle => 'Mood';

  @override
  String get captureStepMoodQuestion => 'How were you feeling before?';

  @override
  String get captureStepMoodWitnessQuestion => 'How was the person before?';

  @override
  String get captureStepMedsTitle => 'Medication';

  @override
  String get captureStepMedsQuestion =>
      'In the last few days, was any dose taken late or not taken?';

  @override
  String get captureStepMedsWitnessQuestion =>
      'Do you know if, in the last few days, any dose was taken late or not taken?';

  @override
  String get captureStepMissedDosesTitle => 'Doses not taken';

  @override
  String get captureStepMissedDosesQuestion =>
      'Roughly how many doses were not taken or taken late?';

  @override
  String get captureStepMissedDosesWitnessQuestion =>
      'Do you know roughly how many doses were not taken or taken late?';

  @override
  String get captureStepContextTitle => 'What was going on before';

  @override
  String get captureStepContextQuestion => 'What was going on before?';

  @override
  String get captureStepContextWitnessQuestion =>
      'What was going on before, as far as you know?';

  @override
  String get captureStepSensesTitle => 'Before';

  @override
  String get captureStepSensesQuestion =>
      'Did you feel anything shortly before?';

  @override
  String get captureStepSensesWitnessQuestion =>
      'Did the person say they felt anything shortly before?';

  @override
  String get captureStepAuraTypeTitle => 'Type of aura';

  @override
  String get captureStepAuraTypeQuestion =>
      'What type of aura did you experience?';

  @override
  String get captureStepAuraTypeWitnessQuestion =>
      'What did they say they experienced?';

  @override
  String get captureStepBodyTitle => 'The body';

  @override
  String get captureStepBodyQuestion => 'What did the body do?';

  @override
  String get captureStepAwarenessTitle => 'Being present';

  @override
  String get captureStepAwarenessQuestion =>
      'Were you present? Were you aware of what was happening?';

  @override
  String get captureStepAwarenessWitnessQuestion =>
      'Was the person present? Were they responding?';

  @override
  String get captureStepAfterTitle => 'After';

  @override
  String get captureStepAfterQuestion => 'What happened right after?';

  @override
  String get captureStepAuraDurationTitle => 'Duration';

  @override
  String get captureStepAuraDurationQuestion => 'About how long did it last?';

  @override
  String get captureStepConfusionTitle => 'Confusion';

  @override
  String get captureStepConfusionQuestion =>
      'Did you feel confused or not fully present?';

  @override
  String get captureStepConfusionWitnessQuestion =>
      'Was the person confused or not fully present?';

  @override
  String captureProgress(int n, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'Question $n of $total',
      one: 'Question $n of 1',
    );
    return '$_temp0';
  }

  @override
  String get captureFinalSummarySemantic => 'Final summary';

  @override
  String get captureReviewTitle => 'Suggestion';

  @override
  String get captureAuraReviewTitle => 'Summary';

  @override
  String get captureSeeProposal => 'See suggestion';

  @override
  String get captureSeeSummary => 'See summary';

  @override
  String get captureNext => 'Next';

  @override
  String get captureBack => 'Back';

  @override
  String get captureSkip => 'I don\'t remember / skip';

  @override
  String get captureNoteLabel => 'What you remember';

  @override
  String get captureWitnessNoteLabel => 'What you saw';

  @override
  String get captureNoteHint =>
      'E.g. \"I noticed a strange smell, then I don\'t remember\"';

  @override
  String get captureWitnessNoteHint =>
      'E.g. \"fell down, went stiff, then jerking in the arms\"';

  @override
  String get captureDictateHelper =>
      'You can dictate with the keyboard microphone.';

  @override
  String get captureSuggestionsTitle => 'Do you recognize any of these?';

  @override
  String get captureSuggestionsBody =>
      'Suggestions from the text: tap to add them. They are not selected automatically.';

  @override
  String captureSuggestedBy(String words) {
    return 'Suggested by the words \"$words\"';
  }

  @override
  String captureContextSuggestedBy(String words) {
    return 'Circumstance suggested by the words \"$words\"';
  }

  @override
  String get captureNarrativeCopied => 'Account copied into your own words.';

  @override
  String get captureNotEnoughDetails =>
      'There are not enough details to suggest a category. You can still save the event and complete it later.';

  @override
  String get captureProposedCategory => 'Suggested category (to be confirmed)';

  @override
  String captureConfidence(String level) {
    return 'Confidence: $level';
  }

  @override
  String get captureToClarify => 'To be clarified with the doctor';

  @override
  String get captureAlternatives => 'Other possible interpretations';

  @override
  String get captureSaveEvent => 'Save event';

  @override
  String get captureDeleteSeizure => 'Delete this seizure';

  @override
  String get captureAuraBanner =>
      'Aura recorded as a standalone episode. Talk to your doctor if it happens again or changes.';

  @override
  String get captureAuraSummaryTitle => 'Aura summary';

  @override
  String get captureAuraMood => 'Mood';

  @override
  String get captureAuraMeds => 'Medication';

  @override
  String get captureAuraMissedDoses => 'Doses not taken';

  @override
  String get captureAuraType => 'Type of aura';

  @override
  String get captureAuraDuration => 'Duration';

  @override
  String get captureAuraConfusion => 'Confusion';

  @override
  String get captureAuraNoDetails =>
      'You haven\'t selected any details. You can save it anyway and complete it later.';

  @override
  String get captureSaveAura => 'Save aura';

  @override
  String get captureDeleteAura => 'Delete this aura';

  @override
  String get captureNarrativeTitle => 'The account';

  @override
  String get captureNarrativeBody =>
      'Composed from the answers given, without interpreting them.';

  @override
  String get captureNarrativeCopy => 'Copy into your own words to correct it';

  @override
  String get captureNarrativeAlreadyCopied =>
      'Already copied into your own words';

  @override
  String get captureRecordedByWitness => 'Recorded by a witness';

  @override
  String captureTimedDuration(String duration) {
    return 'Timed duration: $duration';
  }

  @override
  String get captureSeenTitle => 'What was seen';

  @override
  String get captureDescribedTitle => 'What you described';

  @override
  String get captureNothingSelected => 'Nothing selected.';

  @override
  String get captureWitnessWords => 'Witness\'s words';

  @override
  String get captureYourWords => 'Your words';

  @override
  String get captureContextTitle =>
      'Circumstances before (not necessarily causes)';

  @override
  String get captureBackToEdit => 'Go back and edit';

  @override
  String get captureHelperFreeText =>
      'Write or dictate what you remember, even in fragments. If you don\'t remember, you can ask whoever was with you, or skip: I\'ll guide you with some questions.';

  @override
  String get captureHelperFreeTextWitness =>
      'Write or dictate what you saw, in the order it happened. If you prefer, skip: I\'ll guide you with some questions.';

  @override
  String get captureHelperContext =>
      'These are circumstances to tell the doctor about, not necessarily causes.';

  @override
  String get captureHelperMeds =>
      'This serves as context for the doctor, not as proof of the cause.';

  @override
  String get captureHelperMissedDoses =>
      'Do not make up doses without instructions from the doctor or pharmacist.';

  @override
  String get captureHelperWitnessHearsay =>
      'Only if the person told you or you noticed it. Otherwise skip: they can add it themselves later.';

  @override
  String get captureHelperWitness =>
      'Tap what you saw. If you don\'t know, skip.';

  @override
  String get captureHelperSelf =>
      'Tap everything you recognize. You can also skip.';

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
  String get witnessTitle => 'I am witnessing a seizure';

  @override
  String get witnessOverThreshold =>
      'More than 5 minutes have passed. Call 112 now.';

  @override
  String get witnessStartedEarlier => 'It started earlier: +30 seconds';

  @override
  String get witnessStop => 'The seizure is over: stop';

  @override
  String get witnessExitTitle => 'Do you want to leave?';

  @override
  String get witnessExitBody =>
      'The timer is still running. You can stop it and record the seizure, or leave without recording anything.';

  @override
  String get witnessExitContinue => 'Continue';

  @override
  String get witnessExitDiscard => 'Leave without recording';

  @override
  String get witnessExitStop => 'Stop and record';

  @override
  String get witnessDuration => 'Duration';

  @override
  String witnessDurationSemantic(String duration) {
    return 'Duration: $duration';
  }

  @override
  String get witnessOverFiveMinutes => 'Over 5 minutes';

  @override
  String get witnessTimerStarted =>
      'The timer started when you opened this page.';

  @override
  String get witnessCall112 => 'Call 112';

  @override
  String get witnessCall112Failed =>
      'I can\'t open the phone. Call 112 from another phone.';

  @override
  String witnessCallContact(String name) {
    return 'Call $name';
  }

  @override
  String witnessCallContactRelation(String name, String relation) {
    return 'Call $name ($relation)';
  }

  @override
  String witnessCallContactFailed(String name) {
    return 'I can\'t open the phone for $name. Call from another phone.';
  }

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonDelete => 'Delete';

  @override
  String get commonSave => 'Save';

  @override
  String get commonOk => 'OK';

  @override
  String commonMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months months',
      one: '1 month',
    );
    return '$_temp0';
  }

  @override
  String get commonDeleteEventTitle => 'Delete this event?';

  @override
  String get commonDeleteEventMessage =>
      'The event will be removed from the diary and from the report. This action cannot be undone.';

  @override
  String get commonMachineTranslationWarning =>
      'Automatic translation, not yet reviewed by a native speaker. In case of doubt, the Italian version prevails.';

  @override
  String get calendarTitle => 'Diary';

  @override
  String get calendarGoToday => 'Go to today';

  @override
  String get calendarOpenReport => 'PDF list and report for the doctor';

  @override
  String get calendarMonthFormat => 'Month';

  @override
  String get calendarNoEventsDay => 'No episode recorded on this day.';

  @override
  String get calendarLegendSeizure => 'Crisis';

  @override
  String get calendarLegendAura => 'Aura';

  @override
  String get calendarLegendCheckIn => 'Check-in effettuato';

  @override
  String calendarDayHeader(String date, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$date: $count episodes.',
      one: '$date: one episode.',
      zero: '$date: no episodes.',
    );
    return '$_temp0';
  }

  @override
  String get calendarCheckInTitle => 'Check-in del giorno';

  @override
  String get calendarCheckInNoDetails => 'Effettuato, senza dettagli.';

  @override
  String get calendarSleepQuality0 => 'Sleep: very bad.';

  @override
  String get calendarSleepQuality1 => 'Sleep: insufficient.';

  @override
  String get calendarSleepQuality2 => 'Sleep: okay.';

  @override
  String get calendarSleepQuality3 => 'Sleep: good.';

  @override
  String get calendarSleepQuality4 => 'Sleep: good.';

  @override
  String calendarSleepHours(String hours) {
    return 'Sleep hours: $hours.';
  }

  @override
  String calendarFactors(String factors) {
    return 'Factors: $factors.';
  }

  @override
  String calendarNote(String note) {
    return 'Nota: $note';
  }

  @override
  String get calendarAuraDraft => 'Aura to be completed.';

  @override
  String get calendarAuraRecorded => 'Aura recorded.';

  @override
  String calendarProposal(String label) {
    return 'Proposal to be confirmed by a physician: $label.';
  }

  @override
  String get calendarSeizureDraft => 'Crisis to be completed.';

  @override
  String get calendarRecordedBySelf => 'Registrato da te.';

  @override
  String calendarSeizureAt(String time) {
    return 'Crisis at $time';
  }

  @override
  String calendarAuraAt(String time) {
    return 'Aura at $time';
  }

  @override
  String get calendarDeleteEpisode => 'Elimina questo episodio';

  @override
  String get patternsTitle => 'Andamento';

  @override
  String get patternsPeriodLabel => 'Periodo mostrato';

  @override
  String get patternsEmptyTitle => 'Sono necessarie ulteriori registrazioni';

  @override
  String get patternsEmptyBody =>
      'To demonstrate a trend, more episodes and some morning check-ins are needed during this period. Continue using the diary when you feel the need: every piece of information helps in the consultation with the doctor.';

  @override
  String patternsSoFar(int seizures, int auras) {
    String _temp0 = intl.Intl.pluralLogic(
      seizures,
      locale: localeName,
      other: 'Crisis: $seizures.',
      one: 'Crisis: $seizures.',
    );
    String _temp1 = intl.Intl.pluralLogic(
      auras,
      locale: localeName,
      other: 'Aure: $auras.',
      one: 'Aure: $auras.',
    );
    return 'So far in the period. $_temp0 $_temp1';
  }

  @override
  String get patternsChartMonthTitle => 'Crises and seizures per month';

  @override
  String get patternsChartMonthSummary =>
      'Epileptic seizures and aura occurrences per month.';

  @override
  String get patternsChartDayPartTitle => 'Fascia oraria';

  @override
  String get patternsChartDayPartSummary => 'Episodes per hour.';

  @override
  String get patternsChartWeekdayTitle => 'Jour de la semaine';

  @override
  String get patternsChartWeekdaySummary =>
      'Number of episodes per day of the week.';

  @override
  String patternsChartItem(String label, int seizures, int auras) {
    String _temp0 = intl.Intl.pluralLogic(
      seizures,
      locale: localeName,
      other: 'Crisis: $seizures.',
      one: 'Crisis: $seizures.',
    );
    String _temp1 = intl.Intl.pluralLogic(
      auras,
      locale: localeName,
      other: 'Aure: $auras.',
      one: 'Aure: $auras.',
    );
    return '$label. $_temp0 $_temp1';
  }

  @override
  String get patternsLegendSeizures => 'Crisis (barra llena)';

  @override
  String get patternsLegendAuras => 'Aure (linea)';

  @override
  String get patternsFactorsTitle =>
      'Factors influencing check-in on days with seizures';

  @override
  String get patternsTherapyTitle => 'Therapy';

  @override
  String get patternsStatSeizures => 'Crisis';

  @override
  String patternsStatSeizuresSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Crisis during the period: $count.',
      one: 'Crisis during the period: $count.',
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
      one: 'Aure nel periodo: $count.',
    );
    return '$_temp0';
  }

  @override
  String get patternsMedianLabel =>
      'Mean time between seizures (excluding aura episodes)';

  @override
  String get patternsMedianNone =>
      'Average interval between seizures: cannot be calculated, at least two seizures are required.';

  @override
  String patternsMedianSemantics(String interval) {
    return 'Average interval between seizures, excluding aura episodes: $interval.';
  }

  @override
  String get medsTitle => 'Medications';

  @override
  String get medsAdd => 'Add medication';

  @override
  String get medsIntro =>
      'This list is intended for reminders and reporting purposes. Do not change medication dosages or schedules without consulting with your doctor.';

  @override
  String get medsTherapyHeader => 'Therapy';

  @override
  String get medsEmpty =>
      'No medication entered. Tap \"Add medication\" to begin.';

  @override
  String medsHistoryHeader(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Last $days days',
      one: 'Last $days days',
    );
    return '$_temp0';
  }

  @override
  String get medsHistoryIntro =>
      'Tap on a day to view or correct the entries. Also, marking doses not taken helps the doctor to adjust the treatment.';

  @override
  String get medsNoLogs => 'No medications recorded yet.';

  @override
  String medsDose(String dose) {
    return 'Dosis: $dose';
  }

  @override
  String get medsNoTimes => 'No time set.';

  @override
  String medsTimes(String times) {
    return 'Schedules: $times';
  }

  @override
  String get medsStatusActive => 'In therapy';

  @override
  String get medsStatusSuspended => 'Suspended';

  @override
  String medsEditTooltip(String name) {
    return 'Modifier $name';
  }

  @override
  String medsDeleteTooltip(String name) {
    return 'Supprimer $name';
  }

  @override
  String medsDeleteTitle(String name) {
    return 'Remove $name?';
  }

  @override
  String get medsDeleteMessage =>
      'The medication is removed from the therapy and reminders. The already recorded intakes remain in the history, with their name. If you only want to stop it for a period, turn off \"Active\".';

  @override
  String get medsSwitchActive => 'Active';

  @override
  String get medsActiveSubtitle =>
      'Receive reminders and compare against today\'s doses.';

  @override
  String get medsSuspendedSubtitle =>
      'Do not set reminders until you reactivate them.';

  @override
  String medsSummaryTaken(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Prescriptions: $count.',
      one: 'Prescriptions: $count.',
    );
    return '$_temp0';
  }

  @override
  String medsSummaryLate(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Delayed: $count.',
      one: 'Delayed: $count.',
    );
    return '$_temp0';
  }

  @override
  String medsSummarySkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Not taken: $count.',
      one: 'Not taken: $count.',
    );
    return '$_temp0';
  }

  @override
  String medsSummaryOpen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'To be indicated: $count.',
      one: 'To be indicated: $count.',
    );
    return '$_temp0';
  }

  @override
  String get medsToday => 'Aujourd\'hui';

  @override
  String medsDoseLine(String time, String name) {
    return '$time, $name';
  }

  @override
  String medsDoseSheetTitle(String name, String time) {
    return '$name, $time';
  }

  @override
  String get medsDoseScheduled => 'Planned';

  @override
  String get medsDoseNotIndicated => 'Not yet indicated';

  @override
  String get medsTimePickerHelp => 'Dosage time';

  @override
  String get medsNameRequired => 'Écrire le nom du médicament';

  @override
  String get medsNew => 'Nouveau médicament';

  @override
  String get medsEdit => 'Modifier médicament';

  @override
  String get medsNameLabel => 'Nom du médicament';

  @override
  String get medsDoseLabel => 'Dose (as you write it)';

  @override
  String get medsDoseHint => 'Es. 500 mg, 1 comprimido';

  @override
  String get medsTimesHeader => 'Horarios';

  @override
  String get medsNoTimesEditor =>
      'No time. Without times, reminders do not arrive.';

  @override
  String medsChangeTime(String time) {
    return 'Cambiar horario $time';
  }

  @override
  String medsRemoveTime(String time) {
    return 'Eliminar horario $time';
  }

  @override
  String get medsAddTime => 'Añadir horario';

  @override
  String get medsActiveNow => 'In therapy now';

  @override
  String get medsActiveNowSubtitle => 'Turn off to mark it as suspended.';

  @override
  String get contactsTitle => 'Contacts & SOS';

  @override
  String get contactsOpenSos => 'Open the SOS screen';

  @override
  String get contactsCallsNote =>
      'The calls and messages are only initiated when you manually trigger them: the app does not send notifications on its own.';

  @override
  String get contactsHeader => 'Emergency contacts';

  @override
  String get contactsEmpty =>
      'No contact. Add a person to call in case of need.';

  @override
  String get contactsAdd => 'Añadir contacto';

  @override
  String contactsCall(String name) {
    return 'Call $name';
  }

  @override
  String get contactsCallFailed =>
      'It was not possible to initiate the call. Check the number.';

  @override
  String contactsEditTooltip(String name) {
    return 'Modificar $name';
  }

  @override
  String contactsDeleteTooltip(String name) {
    return 'Eliminar $name';
  }

  @override
  String contactsDeleteTitle(String name) {
    return 'Eliminar $name?';
  }

  @override
  String get contactsDeleteMessage =>
      'The contact will no longer appear on the SOS screen.';

  @override
  String get contactsNew => 'Nuevo contacto';

  @override
  String get contactsEdit => 'Modificar contacto';

  @override
  String get contactsNameLabel => 'Name';

  @override
  String get contactsPhoneLabel => 'Phone number';

  @override
  String get contactsRelationLabel => 'Relationship (optional)';

  @override
  String get contactsRelationHint => 'e.g., sister, colleague, neighbor';

  @override
  String get contactsNameRequired => 'Enter a name';

  @override
  String get contactsPhoneRequired => 'Enter a phone number';

  @override
  String get contactsInstructionsHeader =>
      'Instructions for those who assist me';

  @override
  String get contactsInstructionsIntro =>
      'Appears on the SOS screen and when a witness uses the app. Write only what you have agreed with your doctor.';

  @override
  String get contactsInstructionsHint =>
      'I have an emergency treatment prescribed, and I know where it is located; who to notify; what helps me when I recover.';

  @override
  String get contactsInstructionsSaved => 'Saved instructions.';

  @override
  String get contactsInstructionsSave => 'Save instructions';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsAppearance => 'Appearance';

  @override
  String get settingsThemeSystem => 'Como el teléfono';

  @override
  String get settingsThemeLight => 'Claro';

  @override
  String get settingsThemeDark => 'Oscuro';

  @override
  String get settingsHighContrast => 'Alto contraste';

  @override
  String get settingsHighContrastSubtitle =>
      'Colores más nítidos, bordes más evidentes.';

  @override
  String settingsTextSize(String percent) {
    return 'Tamaño del texto: $percent';
  }

  @override
  String get settingsPreview => 'Vista previa';

  @override
  String get settingsPreviewQuestion => '¿Cómo te sientes ahora?';

  @override
  String get settingsPreviewSkip => 'Siempre puedes responder \"No recuerdo\".';

  @override
  String get settingsReminders => 'Recordatorios';

  @override
  String get settingsRemindersIntro =>
      'Notifications only on the phone. The text is neutral: no names of medications or the word \"seizure\" appear.';

  @override
  String get settingsNotificationsDenied =>
      'Notifications are not permitted for Aura. You can enable them from the phone\'s settings and then try again here.';

  @override
  String get settingsMorningCheckIn => 'Morning check-in';

  @override
  String get settingsMorningCheckInSubtitle =>
      'A reminder to indicate how the night went.';

  @override
  String get settingsCheckInTime => 'Check-in time';

  @override
  String get settingsMedReminders => 'Medication reminders';

  @override
  String get settingsMedRemindersSubtitle =>
      'At the times entered in the \"Medications\" section, for medications being taken.';

  @override
  String get settingsPrivacy => 'Privacy';

  @override
  String get settingsPrivacyLocal =>
      'The diary, medications, check-ins, and contacts are only stored on this phone, saved in encrypted form.';

  @override
  String get settingsPrivacyOffline =>
      'The app does not use the internet: it has no servers, accounts, or usage statistics, and it does not send your data to anyone.';

  @override
  String get settingsPrivacySos =>
      'The SOS button calls or prepares a message for your contacts only when you touch it. No automatic sending.';

  @override
  String get settingsPrivacyPdf =>
      'You, the physician, share the PDF with the patient and their caregiver as you see fit, at the time and with the person you choose. Once shared, it is no longer encrypted: the recipient can read it.';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get settingsAppLanguage => 'App language';

  @override
  String get settingsReportLanguage => 'Language for the medical report';

  @override
  String get settingsReportBengaliUnavailable =>
      'The report in Bengali is not available: choose another language for the doctor';

  @override
  String get moreTitle => 'Other';

  @override
  String get moreMeds => 'Medications';

  @override
  String get moreMedsSubtitle => 'Treatment, schedule, and medications';

  @override
  String get moreContacts => 'Contacts & SOS';

  @override
  String get moreContactsSubtitle =>
      'Who to call and instructions for those who assist you';

  @override
  String get moreReport => 'Report for the doctor';

  @override
  String get moreReportSubtitle => 'List of events and PDF to share';

  @override
  String get moreSettings => 'Settings';

  @override
  String get moreSettingsSubtitle => 'Theme, text, reminders, privacy';

  @override
  String get reportTitle => 'Report for the doctor';

  @override
  String get reportExportTooltip => 'Export PDF for the doctor';

  @override
  String get reportNothingToExport => 'Nothing to export at this time.';

  @override
  String get reportPdfFailed =>
      'It was not possible to create the PDF. Try again.';

  @override
  String get reportPeriodLabel => 'Report period';

  @override
  String get reportPeriodAll => 'All';

  @override
  String get reportPdfLanguage => 'PDF language for the doctor';

  @override
  String get reportCreatePdf => 'Create the PDF for the doctor';

  @override
  String get reportNoEvents => 'No events recorded during this period.';

  @override
  String get reportCareTitle => 'Treatment and medications';

  @override
  String get reportNoMeds =>
      'No medication entered. You can add them from Other, Medications.';

  @override
  String reportDose(String dose) {
    return 'Dosis: $dose';
  }

  @override
  String reportTimes(String times) {
    return 'Schedules: $times';
  }

  @override
  String get reportMedActive => 'In therapy.';

  @override
  String get reportMedSuspended => 'Suspended.';

  @override
  String get reportPatternsTitle => 'Status';

  @override
  String get reportPatternsNotEnough =>
      'Insufficient data yet to describe a trend during this period.';

  @override
  String get reportDraft => 'Draft to complete';

  @override
  String get reportInsufficient => 'Insufficient details';

  @override
  String get reportFieldSeparator => ':';

  @override
  String get reportFieldReporter => 'Recorded by';

  @override
  String get reportReporterWitness => 'a witness';

  @override
  String get reportReporterSelf => 'the person themselves';

  @override
  String get reportFieldContext => 'Contextual factors';

  @override
  String get reportFieldMood => 'Mood';

  @override
  String get reportFieldMeds => 'Medications';

  @override
  String get reportFieldMissedDoses => 'Dose not taken';

  @override
  String get reportFieldDuration => 'Duration';

  @override
  String get reportFieldConfusion => 'Confusion';

  @override
  String get reportFieldSymptoms => 'Symptoms';

  @override
  String get reportFieldNote => 'Note';

  @override
  String get reportDeleteEvent => 'Delete this event';

  @override
  String get reportStatEvents => 'Events in the period';

  @override
  String get reportStatThisMonth => 'This month';

  @override
  String get reportStatDrafts => 'To be completed';

  @override
  String reportStatSemantics(String label, String value) {
    return '$label: $value';
  }
}
