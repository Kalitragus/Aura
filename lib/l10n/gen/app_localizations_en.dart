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
  String get firstAidDont1 => 'Do not restrain their movements.';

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
  String captureRegisteredAt(String time) {
    return 'Recorded at $time';
  }

  @override
  String get captureAlreadySaved =>
      'It is already saved. You can close whenever you want.';

  @override
  String get captureChangeTime => 'Did it happen earlier? Change the time';

  @override
  String captureAnswerQuestions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Answer $count questions',
      one: 'Answer 1 question',
    );
    return '$_temp0';
  }

  @override
  String get captureEnoughNow => 'That\'s enough';

  @override
  String get capturePauseTitle => 'That\'s enough for now';

  @override
  String get capturePauseBody =>
      'If you remember anything else, write it now. If you are tired, rest: everything is saved.';

  @override
  String get captureWriteNow => 'Write a few words now';

  @override
  String get captureMoreQuestions => 'Continue with more questions';

  @override
  String get captureMoreAnswers => 'More answers';

  @override
  String get captureWhenTitle => 'When did it happen?';

  @override
  String captureMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutes ago',
      one: '1 minute ago',
    );
    return '$_temp0';
  }

  @override
  String get captureHourAgo => 'An hour ago';

  @override
  String get captureChooseDateTime => 'Choose day and time';

  @override
  String get captureSavedMessage => 'Record saved';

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
  String get captureNarrativeCopied => 'Account copied to \"Your words\".';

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
  String get captureNarrativeCopy => 'Copy to \"Your words\" to correct it';

  @override
  String get captureNarrativeAlreadyCopied =>
      'Already copied to \"Your words\"';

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
  String get calendarOpenReport => 'List and PDF report for the doctor';

  @override
  String get calendarMonthFormat => 'Month';

  @override
  String get calendarNoEventsDay => 'No episodes recorded on this day.';

  @override
  String get calendarLegendSeizure => 'Seizure';

  @override
  String get calendarLegendAura => 'Aura';

  @override
  String get calendarLegendCheckIn => 'Check-in done';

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
  String get calendarCheckInTitle => 'Check-in for the day';

  @override
  String get calendarCheckInNoDetails => 'Done, with no details.';

  @override
  String get calendarSleepQuality0 => 'Sleep: terrible.';

  @override
  String get calendarSleepQuality1 => 'Sleep: poor.';

  @override
  String get calendarSleepQuality2 => 'Sleep: so-so.';

  @override
  String get calendarSleepQuality3 => 'Sleep: good.';

  @override
  String get calendarSleepQuality4 => 'Sleep: excellent.';

  @override
  String calendarSleepHours(String hours) {
    return 'Hours of sleep: $hours.';
  }

  @override
  String calendarFactors(String factors) {
    return 'Factors: $factors.';
  }

  @override
  String calendarNote(String note) {
    return 'Note: $note';
  }

  @override
  String get calendarAuraDraft => 'Aura to be completed.';

  @override
  String get calendarAuraRecorded => 'Aura recorded.';

  @override
  String calendarProposal(String label) {
    return 'Suggestion to be confirmed by a physician: $label.';
  }

  @override
  String get calendarSeizureDraft => 'Seizure to be completed.';

  @override
  String get calendarRecordedBySelf => 'Recorded by you.';

  @override
  String calendarSeizureAt(String time) {
    return 'Seizure at $time';
  }

  @override
  String calendarAuraAt(String time) {
    return 'Aura at $time';
  }

  @override
  String get calendarDeleteEpisode => 'Delete this episode';

  @override
  String get patternsTitle => 'Patterns';

  @override
  String get patternsPeriodLabel => 'Period shown';

  @override
  String get patternsEmptyTitle => 'A few more entries are needed';

  @override
  String get patternsEmptyBody =>
      'To show a pattern, more episodes and a few morning check-ins are needed in this period. Keep using the diary whenever you feel up to it: every piece of information helps when you talk to your doctor.';

  @override
  String patternsSoFar(int seizures, int auras) {
    return 'So far in this period. Seizures: $seizures. Auras: $auras.';
  }

  @override
  String get patternsChartMonthTitle => 'Seizures and auras by month';

  @override
  String get patternsChartMonthSummary => 'Seizures and auras by month.';

  @override
  String get patternsChartDayPartTitle => 'Time of day';

  @override
  String get patternsChartDayPartSummary => 'Episodes by time of day.';

  @override
  String get patternsChartWeekdayTitle => 'Day of the week';

  @override
  String get patternsChartWeekdaySummary => 'Episodes by day of the week.';

  @override
  String patternsChartItem(String label, int seizures, int auras) {
    return '$label. Seizures: $seizures. Auras: $auras.';
  }

  @override
  String get patternsLegendSeizures => 'Seizures (solid bar)';

  @override
  String get patternsLegendAuras => 'Auras (striped bar)';

  @override
  String get patternsFactorsTitle => 'Check-in factors on days with episodes';

  @override
  String get patternsTherapyTitle => 'Treatment';

  @override
  String get patternsStatSeizures => 'Seizures';

  @override
  String patternsStatSeizuresSemantics(int count) {
    return 'Seizures in the period: $count.';
  }

  @override
  String get patternsStatAuras => 'Auras';

  @override
  String patternsStatAurasSemantics(int count) {
    return 'Auras in the period: $count.';
  }

  @override
  String get patternsMedianLabel =>
      'Median interval between seizures (auras excluded)';

  @override
  String get patternsMedianNone =>
      'Median interval between seizures: cannot be calculated, at least two seizures are needed.';

  @override
  String patternsMedianSemantics(String interval) {
    return 'Median interval between seizures, auras excluded: $interval.';
  }

  @override
  String get medsTitle => 'Medication';

  @override
  String get medsAdd => 'Add medication';

  @override
  String get medsIntro =>
      'This list is used for the reminders and for the report. Do not change the doses or times of your treatment without talking to your doctor.';

  @override
  String get medsTherapyHeader => 'Treatment';

  @override
  String get medsEmpty =>
      'No medication entered. Tap \"Add medication\" to begin.';

  @override
  String medsHistoryHeader(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Last $days days',
      one: 'Last day',
    );
    return '$_temp0';
  }

  @override
  String get medsHistoryIntro =>
      'Tap a day to view or correct the doses. Marking the doses not taken also helps the doctor adjust the treatment.';

  @override
  String get medsNoLogs => 'No doses recorded yet.';

  @override
  String medsDose(String dose) {
    return 'Dose: $dose';
  }

  @override
  String get medsNoTimes => 'No times set.';

  @override
  String medsTimes(String times) {
    return 'Times: $times';
  }

  @override
  String get medsStatusActive => 'Current';

  @override
  String get medsStatusSuspended => 'Suspended';

  @override
  String medsEditTooltip(String name) {
    return 'Edit $name';
  }

  @override
  String medsDeleteTooltip(String name) {
    return 'Delete $name';
  }

  @override
  String medsDeleteTitle(String name) {
    return 'Delete $name?';
  }

  @override
  String get medsDeleteMessage =>
      'The medication is removed from the treatment and from the reminders. Doses already recorded stay in the history, under its name. If you only want to pause it for a while, turn off \"Active\".';

  @override
  String get medsSwitchActive => 'Active';

  @override
  String get medsActiveSubtitle =>
      'Gets reminders and appears in today\'s doses.';

  @override
  String get medsSuspendedSubtitle => 'No reminders until you turn it back on.';

  @override
  String medsSummaryTaken(int count) {
    return 'Taken: $count.';
  }

  @override
  String medsSummaryLate(int count) {
    return 'Late: $count.';
  }

  @override
  String medsSummarySkipped(int count) {
    return 'Not taken: $count.';
  }

  @override
  String medsSummaryOpen(int count) {
    return 'To be marked: $count.';
  }

  @override
  String get medsToday => 'Today';

  @override
  String medsDoseLine(String time, String name) {
    return '$time, $name';
  }

  @override
  String medsDoseSheetTitle(String name, String time) {
    return '$name, $time';
  }

  @override
  String get medsDoseScheduled => 'Scheduled';

  @override
  String get medsDoseNotIndicated => 'Not marked yet';

  @override
  String get medsTimePickerHelp => 'Dose time';

  @override
  String get medsNameRequired => 'Enter the name of the medication';

  @override
  String get medsNew => 'New medication';

  @override
  String get medsEdit => 'Edit medication';

  @override
  String get medsNameLabel => 'Name of the medication';

  @override
  String get medsDoseLabel => 'Dose (the way you write it)';

  @override
  String get medsDoseHint => 'E.g. 500 mg, 1 tablet';

  @override
  String get medsTimesHeader => 'Times';

  @override
  String get medsNoTimesEditor =>
      'No times. Without times, no reminders are sent.';

  @override
  String medsChangeTime(String time) {
    return 'Change time $time';
  }

  @override
  String medsRemoveTime(String time) {
    return 'Remove time $time';
  }

  @override
  String get medsAddTime => 'Add time';

  @override
  String get medsActiveNow => 'Currently taking';

  @override
  String get medsActiveNowSubtitle => 'Turn off to mark it as suspended.';

  @override
  String get contactsTitle => 'Contacts & SOS';

  @override
  String get contactsOpenSos => 'Open the SOS screen';

  @override
  String get contactsCallsNote =>
      'Calls and messages start only when you tap them: the app does not alert anyone on its own.';

  @override
  String get contactsHeader => 'Emergency contacts';

  @override
  String get contactsEmpty => 'No contacts. Add someone to call if needed.';

  @override
  String get contactsAdd => 'Add contact';

  @override
  String contactsCall(String name) {
    return 'Call $name';
  }

  @override
  String get contactsCallFailed =>
      'The call could not be started. Check the number.';

  @override
  String contactsEditTooltip(String name) {
    return 'Edit $name';
  }

  @override
  String contactsDeleteTooltip(String name) {
    return 'Delete $name';
  }

  @override
  String contactsDeleteTitle(String name) {
    return 'Delete $name?';
  }

  @override
  String get contactsDeleteMessage =>
      'The contact will no longer appear on the SOS screen.';

  @override
  String get contactsNew => 'New contact';

  @override
  String get contactsEdit => 'Edit contact';

  @override
  String get contactsNameLabel => 'Name';

  @override
  String get contactsPhoneLabel => 'Phone';

  @override
  String get contactsRelationLabel => 'Relationship (optional)';

  @override
  String get contactsRelationHint => 'E.g. sister, colleague, neighbor';

  @override
  String get contactsNameRequired => 'Enter a name';

  @override
  String get contactsPhoneRequired => 'Enter a phone number';

  @override
  String get contactsInstructionsHeader =>
      'Instructions for the person helping me';

  @override
  String get contactsInstructionsIntro =>
      'They appear on the SOS screen and when a witness uses the app. Write only what you have agreed with your doctor.';

  @override
  String get contactsInstructionsHint =>
      'E.g.: I have a prescribed emergency medication and where it is kept; who to notify; what helps me while I recover.';

  @override
  String get contactsInstructionsSaved => 'Instructions saved.';

  @override
  String get contactsInstructionsSave => 'Save instructions';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsAppearance => 'Appearance';

  @override
  String get settingsThemeSystem => 'Same as phone';

  @override
  String get settingsThemeLight => 'Light';

  @override
  String get settingsThemeDark => 'Dark';

  @override
  String get settingsHighContrast => 'High contrast';

  @override
  String get settingsHighContrastSubtitle =>
      'Sharper colors, more visible borders.';

  @override
  String settingsTextSize(String percent) {
    return 'Text size: $percent';
  }

  @override
  String get settingsPreview => 'Preview';

  @override
  String get settingsPreviewQuestion => 'How do you feel right now?';

  @override
  String get settingsPreviewSkip =>
      'You can always answer \"I don\'t remember\".';

  @override
  String get settingsReminders => 'Reminders';

  @override
  String get settingsRemindersIntro =>
      'Notifications on the phone only. The text is neutral: no medication names and no mention of the word \"seizure\".';

  @override
  String get settingsNotificationsDenied =>
      'Notifications are not allowed for Aura. You can turn them on in the phone\'s settings and then try again here.';

  @override
  String get settingsMorningCheckIn => 'Morning check-in';

  @override
  String get settingsMorningCheckInSubtitle =>
      'A reminder to note how the night went.';

  @override
  String get settingsCheckInTime => 'Check-in time';

  @override
  String get settingsMedReminders => 'Medication reminders';

  @override
  String get settingsMedRemindersSubtitle =>
      'At the times entered in Medication, for the medication you are currently taking.';

  @override
  String get settingsPrivacy => 'Privacy';

  @override
  String get settingsPrivacyLocal =>
      'The diary, medication, check-ins and contacts stay on this phone only, saved in encrypted form.';

  @override
  String get settingsPrivacyOffline =>
      'The app does not use the internet: it has no servers, accounts or usage statistics, and it does not send your data to anyone.';

  @override
  String get settingsPrivacySos =>
      'The SOS button calls your contacts or prepares a message for them only when you tap it. Nothing is sent automatically.';

  @override
  String get settingsPrivacyPdf =>
      'You are the one who shares the PDF for the doctor, when and with whom you want. Once shared, it is no longer encrypted: whoever receives it can read it.';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get settingsAppLanguage => 'App language';

  @override
  String get settingsReportLanguage => 'Language of the report for the doctor';

  @override
  String get moreTitle => 'More';

  @override
  String get moreMeds => 'Medication';

  @override
  String get moreMedsSubtitle => 'Treatment, times and doses taken';

  @override
  String get moreContacts => 'Contacts & SOS';

  @override
  String get moreContactsSubtitle =>
      'Who to call and instructions for the person helping you';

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
  String get reportNothingToExport => 'Nothing to export in this period.';

  @override
  String get reportPdfFailed => 'The PDF could not be created. Try again.';

  @override
  String get reportPeriodLabel => 'Report period';

  @override
  String get reportPeriodAll => 'All';

  @override
  String get reportPdfLanguage => 'Language of the PDF for the doctor';

  @override
  String get reportCreatePdf => 'Create the PDF for the doctor';

  @override
  String get reportNoEvents => 'No events recorded in this period.';

  @override
  String get reportCareTitle => 'Treatment and doses';

  @override
  String get reportNoMeds =>
      'No medication entered. You can add it from More, Medication.';

  @override
  String reportDose(String dose) {
    return 'Dose: $dose';
  }

  @override
  String reportTimes(String times) {
    return 'Times: $times';
  }

  @override
  String get reportMedActive => 'Current.';

  @override
  String get reportMedSuspended => 'Suspended.';

  @override
  String get reportPatternsTitle => 'Patterns';

  @override
  String get reportPatternsNotEnough =>
      'Not enough data yet to describe a pattern in this period.';

  @override
  String get reportDraft => 'Draft to complete';

  @override
  String get reportInsufficient => 'Not enough details';

  @override
  String get reportFieldSeparator => ': ';

  @override
  String get reportFieldReporter => 'Recorded by';

  @override
  String get reportReporterWitness => 'a witness';

  @override
  String get reportReporterSelf => 'the person themselves';

  @override
  String get reportFieldContext => 'Context factors';

  @override
  String get reportFieldMood => 'Mood';

  @override
  String get reportFieldMeds => 'Medication';

  @override
  String get reportFieldMissedDoses => 'Doses not taken';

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
