// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get shellTabToday => 'Aujourd\'hui';

  @override
  String get shellTabTodayTooltip =>
      'Aujourd\'hui : enregistrer un événement, bilan du matin et médicaments';

  @override
  String get shellTabDiary => 'Journal';

  @override
  String get shellTabDiaryTooltip =>
      'Journal : tous les événements dans le calendrier';

  @override
  String get shellTabPatterns => 'Évolution';

  @override
  String get shellTabPatternsTooltip => 'Évolution : résumé de vos données';

  @override
  String get shellTabMore => 'Plus';

  @override
  String get shellTabMoreTooltip =>
      'Plus : médicaments, contacts, réglages, rapport';

  @override
  String get sosButtonLabel => 'SOS';

  @override
  String get sosButtonTooltip =>
      'SOS : appeler à l\'aide ou joindre vos contacts';

  @override
  String get firstAidPersonalTitle => 'Consignes personnelles';

  @override
  String get firstAidDoTitle => 'Ce qu\'il faut faire';

  @override
  String get firstAidDo1 => 'Restez avec la personne et regardez l\'heure.';

  @override
  String get firstAidDo2 => 'Protégez la tête avec quelque chose de mou.';

  @override
  String get firstAidDo3 =>
      'Éloignez les objets durs ou tranchants. Desserrez ce qui serre le cou.';

  @override
  String get firstAidDo4 =>
      'Pendant les secousses, ne déplacez pas la personne, sauf si elle est en danger (route, eau, feu, escaliers).';

  @override
  String get firstAidDo5 =>
      'Seulement quand les secousses sont terminées : tournez la personne sur le côté (position latérale de sécurité).';

  @override
  String get firstAidDo6 =>
      'Restez jusqu\'à ce que la personne soit de nouveau réveillée et orientée. Parlez-lui calmement et vérifiez si elle s\'est blessée.';

  @override
  String get firstAidDontTitle => 'Ce qu\'il ne faut pas faire';

  @override
  String get firstAidDont1 => 'Ne retenez pas les mouvements.';

  @override
  String get firstAidDont2 =>
      'Ne mettez rien dans la bouche : ni doigts, ni objets, ni eau, ni nourriture. Seule exception : le médicament d\'urgence prescrit par le médecin, s\'il est indiqué dans les consignes personnelles et si vous savez comment le donner.';

  @override
  String get firstAidDont3 =>
      'Ne donnez ni à boire ni à manger tant que la personne n\'est pas complètement réveillée.';

  @override
  String get firstAidCall112Title => 'Quand appeler le 112';

  @override
  String get firstAidCall1 => 'La crise dure plus de 5 minutes.';

  @override
  String get firstAidCall2 =>
      'Une crise en suit une autre sans que la personne récupère entre les deux.';

  @override
  String get firstAidCall3 =>
      'La personne respire difficilement ou ne se réveille pas après la crise.';

  @override
  String get firstAidCall4 =>
      'La personne s\'est blessée, la crise a eu lieu dans l\'eau, ou la personne est enceinte.';

  @override
  String get firstAidRescuerFallback =>
      'Cette personne est atteinte d\'épilepsie. Si elle fait une crise : protégez sa tête, ne la retenez pas, ne lui mettez rien dans la bouche ; quand les secousses s\'arrêtent, tournez-la sur le côté. Appelez le 112 si la crise dure plus de 5 minutes.';

  @override
  String get sosTitle => 'SOS';

  @override
  String get sosIntro =>
      'Rien ne part tout seul : c\'est vous qui choisissez qui appeler.';

  @override
  String get sosCall112 => 'Appelez le 112';

  @override
  String get sosCall112Failed =>
      'Impossible d\'ouvrir le téléphone. Appelez le 112 depuis un autre téléphone.';

  @override
  String get sosRescuerHeading => 'Pour la personne qui vous porte secours';

  @override
  String get sosRescuerIntro =>
      'Vous pouvez montrer cette page à la personne qui est avec vous.';

  @override
  String get sosNoContactsTitle => 'Aucun contact d\'urgence';

  @override
  String get sosNoContactsBody =>
      'Ajoutez une personne à appeler ou à prévenir d\'une simple pression.';

  @override
  String get sosAddContact => 'Ajouter un contact';

  @override
  String get sosContactsTitle => 'Vos contacts';

  @override
  String sosContactNameRelation(String name, String relation) {
    return '$name · $relation';
  }

  @override
  String get sosCallContact => 'Appeler';

  @override
  String sosCallContactSemantic(String name) {
    return 'Appeler $name';
  }

  @override
  String sosCallContactFailed(String name) {
    return 'Impossible d\'ouvrir le téléphone pour $name.';
  }

  @override
  String get sosSms => 'SMS';

  @override
  String sosSmsSemantic(String name) {
    return 'Écrire un SMS à $name : c\'est vous qui l\'envoyez';
  }

  @override
  String sosSmsFailed(String name) {
    return 'Impossible d\'ouvrir les messages pour $name.';
  }

  @override
  String get sosSmsBody =>
      'J\'ai besoin d\'aide. Pouvez-vous m\'appeler ou me rejoindre ? (message d\'Aura)';

  @override
  String get sosGeneralInstructionsTitle => 'Consignes générales';

  @override
  String get sosPersonalInstructionsTitle => 'Consignes personnelles';

  @override
  String get sosWriteInstructions => 'Écrire vos consignes';

  @override
  String checkinTitle(String step) {
    return 'Bilan du matin · $step';
  }

  @override
  String checkinProgress(int n, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'Question $n sur $total',
      one: 'Question $n sur $total',
    );
    return '$_temp0';
  }

  @override
  String get checkinStepSleep => 'Sommeil';

  @override
  String get checkinQuestionSleep => 'Comment avez-vous dormi cette nuit ?';

  @override
  String get checkinStepHours => 'Heures de sommeil';

  @override
  String get checkinQuestionHours =>
      'Combien d\'heures avez-vous dormi, à peu près ?';

  @override
  String get checkinStepCircumstances => 'Circonstances';

  @override
  String get checkinQuestionCircumstances =>
      'Y a-t-il quelque chose à noter pour aujourd\'hui ou hier soir ?';

  @override
  String get checkinStepNote => 'Note';

  @override
  String get checkinQuestionNote => 'Voulez-vous ajouter une note ?';

  @override
  String get checkinCircumstancesHelper =>
      'Ce sont des circonstances à signaler au médecin, pas forcément des causes. Vous pouvez aussi passer.';

  @override
  String get checkinSkipHelper => 'Vous pouvez aussi passer.';

  @override
  String get checkinSave => 'Enregistrer le bilan';

  @override
  String get checkinNext => 'Suivant';

  @override
  String get checkinBack => 'Retour';

  @override
  String get checkinSkip => 'Je ne sais pas / passer';

  @override
  String get checkinSkipAndSave => 'Passer et enregistrer';

  @override
  String get checkinSaved => 'Bilan enregistré.';

  @override
  String get checkinQualityTerrible => 'Très mauvais';

  @override
  String get checkinQualityPoor => 'Mauvais';

  @override
  String get checkinQualitySoSo => 'Moyen';

  @override
  String get checkinQualityGood => 'Bon';

  @override
  String get checkinQualityExcellent => 'Excellent';

  @override
  String get checkinHoursFourOrLess => '4 ou moins';

  @override
  String get checkinHoursTenOrMore => '10 ou plus';

  @override
  String get checkinNoteLabel => 'Note (facultative)';

  @override
  String get checkinDictateHelper =>
      'Vous pouvez dicter avec le micro du clavier.';

  @override
  String get homeTitle => 'Aura · Aujourd\'hui';

  @override
  String get homeSeizureButton => 'J\'ai eu une crise';

  @override
  String get homeAuraButton => 'J\'ai eu une aura';

  @override
  String get homeCaptureHint =>
      'Une pression enregistre l\'heure. Vous pourrez ajouter les détails plus tard.';

  @override
  String get homeCaptureSemanticHint =>
      'Enregistre tout de suite l\'heure et ouvre les questions';

  @override
  String get homeWitnessButton => 'J\'assiste à une crise';

  @override
  String get homeUnreadableData =>
      'Certaines données enregistrées ne sont pas lisibles et ont été conservées à part.';

  @override
  String get homeUnreadableDismiss => 'J\'ai compris';

  @override
  String homeDraftsTitle(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n enregistrements à compléter',
      one: '$n enregistrement à compléter',
    );
    return '$_temp0';
  }

  @override
  String get homeDraftsBody =>
      'Quand vous vous en sentirez capable. Même l\'heure seule est déjà utile.';

  @override
  String get homeCheckinTodo => 'Bilan d\'aujourd\'hui : à faire';

  @override
  String get homeCheckinDone => 'Bilan d\'aujourd\'hui : fait';

  @override
  String get homeCheckinPrompt =>
      'Comment s\'est passée la nuit ? Une minute suffit, et vous pouvez passer ce que vous ne savez pas.';

  @override
  String get homeCheckinStart => 'Faire le bilan';

  @override
  String get homeCheckinEdit => 'Modifier le bilan';

  @override
  String homeCheckinSleep(String quality) {
    return 'Sommeil : $quality';
  }

  @override
  String homeCheckinHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Heures de sommeil : environ $hours',
      one: 'Heures de sommeil : environ $hours',
    );
    return '$_temp0';
  }

  @override
  String homeCheckinFactors(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n circonstances notées',
      one: '$n circonstance notée',
    );
    return '$_temp0';
  }

  @override
  String get homeCheckinRecorded => 'Enregistré.';

  @override
  String get homeDosesTitle => 'Médicaments d\'aujourd\'hui';

  @override
  String get homeDosesNone =>
      'Aucune dose prévue aujourd\'hui. Si vous le souhaitez, vous pouvez saisir votre traitement et ses horaires.';

  @override
  String get homeSetTherapy => 'Saisir le traitement';

  @override
  String get homeDoseSkippedNote =>
      'Le noter aide le médecin à ajuster le traitement. Pour rattraper une dose, demandez au médecin ou au pharmacien.';

  @override
  String homeDoseNameWithDose(String medication, String dose) {
    return '$medication · $dose';
  }

  @override
  String homeDoseTimeAndName(String time, String medication) {
    return '$time  $medication';
  }

  @override
  String get homeDoseChange => 'Modifier';

  @override
  String homeDoseChangeSemantic(String medication, String time) {
    return 'Modifier le statut de $medication de $time';
  }

  @override
  String get homeRecentTitle => 'Derniers événements';

  @override
  String get homeRecentEmpty => 'Aucun événement complété.';

  @override
  String get homeOpenDiary => 'Tout voir dans le Journal';

  @override
  String homeEventSeizure(String date) {
    return 'Crise · $date';
  }

  @override
  String homeEventSeizureWitness(String date) {
    return 'Crise (enregistrée par un témoin) · $date';
  }

  @override
  String homeEventAura(String date) {
    return 'Aura · $date';
  }

  @override
  String homeEventAuraWitness(String date) {
    return 'Aura (enregistrée par un témoin) · $date';
  }

  @override
  String get homeEventDraft => 'Brouillon : touchez pour compléter';

  @override
  String homeEventDetails(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n détails enregistrés',
      one: '$n détail enregistré',
    );
    return '$_temp0';
  }

  @override
  String get captureStepFreeTextTitle => 'Avec vos mots';

  @override
  String get captureStepFreeTextQuestion =>
      'Décrivez avec vos mots ce dont vous vous souvenez';

  @override
  String get captureStepFreeTextWitnessQuestion =>
      'Décrivez avec vos mots ce que vous avez vu';

  @override
  String get captureStepMoodTitle => 'Humeur';

  @override
  String get captureStepMoodQuestion => 'Comment vous sentiez-vous avant ?';

  @override
  String get captureStepMoodWitnessQuestion =>
      'Comment était la personne avant ?';

  @override
  String get captureStepMedsTitle => 'Médicaments';

  @override
  String get captureStepMedsQuestion =>
      'Ces derniers jours, y a-t-il eu une dose prise en retard ou non prise ?';

  @override
  String get captureStepMedsWitnessQuestion =>
      'Savez-vous si, ces derniers jours, il y a eu une dose prise en retard ou non prise ?';

  @override
  String get captureStepMissedDosesTitle => 'Doses non prises';

  @override
  String get captureStepMissedDosesQuestion =>
      'Combien de doses non prises ou prises en retard, à peu près ?';

  @override
  String get captureStepMissedDosesWitnessQuestion =>
      'Savez-vous à peu près combien de doses n\'ont pas été prises ou l\'ont été en retard ?';

  @override
  String get captureStepContextTitle => 'Ce qu\'il y avait avant';

  @override
  String get captureStepContextQuestion => 'Qu\'y avait-il avant ?';

  @override
  String get captureStepContextWitnessQuestion =>
      'Qu\'y avait-il avant, à votre connaissance ?';

  @override
  String get captureStepSensesTitle => 'Avant';

  @override
  String get captureStepSensesQuestion =>
      'Avez-vous ressenti quelque chose peu avant ?';

  @override
  String get captureStepSensesWitnessQuestion =>
      'La personne a-t-elle dit avoir ressenti quelque chose peu avant ?';

  @override
  String get captureStepAuraTypeTitle => 'Type d\'aura';

  @override
  String get captureStepAuraTypeQuestion =>
      'Quel type d\'aura avez-vous ressenti ?';

  @override
  String get captureStepAuraTypeWitnessQuestion =>
      'Qu\'est-ce que la personne a dit avoir ressenti ?';

  @override
  String get captureStepBodyTitle => 'Le corps';

  @override
  String get captureStepBodyQuestion => 'Qu\'a fait le corps ?';

  @override
  String get captureStepAwarenessTitle => 'La présence';

  @override
  String get captureStepAwarenessQuestion =>
      'Étiez-vous présent(e) ? Vous rendiez-vous compte de ce qui se passait ?';

  @override
  String get captureStepAwarenessWitnessQuestion =>
      'La personne était-elle présente ? Répondait-elle ?';

  @override
  String get captureStepAfterTitle => 'Après';

  @override
  String get captureStepAfterQuestion => 'Que s\'est-il passé juste après ?';

  @override
  String get captureStepAuraDurationTitle => 'Durée';

  @override
  String get captureStepAuraDurationQuestion =>
      'Combien de temps cela a-t-il duré, environ ?';

  @override
  String get captureStepConfusionTitle => 'Confusion';

  @override
  String get captureStepConfusionQuestion =>
      'Vous sentiez-vous en confusion ou peu présent(e) ?';

  @override
  String get captureStepConfusionWitnessQuestion =>
      'La personne était-elle confuse ou peu présente ?';

  @override
  String captureProgress(int n, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'Question $n sur $total',
      one: 'Question $n sur $total',
    );
    return '$_temp0';
  }

  @override
  String get captureFinalSummarySemantic => 'Résumé final';

  @override
  String get captureReviewTitle => 'Proposition';

  @override
  String get captureAuraReviewTitle => 'Résumé';

  @override
  String get captureSeeProposal => 'Voir la proposition';

  @override
  String get captureSeeSummary => 'Voir le résumé';

  @override
  String get captureNext => 'Suivant';

  @override
  String get captureBack => 'Retour';

  @override
  String get captureSkip => 'Je ne me souviens pas / passer';

  @override
  String captureRegisteredAt(String time) {
    return 'Enregistrée à $time';
  }

  @override
  String get captureAlreadySaved =>
      'C\'est déjà enregistré. Vous pouvez fermer quand vous voulez.';

  @override
  String get captureChangeTime => 'C\'était plus tôt ? Changer l\'heure';

  @override
  String captureAnswerQuestions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Répondre à $count questions',
      one: 'Répondre à $count question',
    );
    return '$_temp0';
  }

  @override
  String get captureEnoughNow => 'Ça suffit';

  @override
  String get capturePauseTitle => 'Cela suffit pour le moment';

  @override
  String get capturePauseBody =>
      'Si vous vous souvenez d\'autre chose, écrivez-le maintenant. Si vous êtes fatigué(e), reposez-vous : tout est enregistré.';

  @override
  String get captureWriteNow => 'Écrire quelques mots maintenant';

  @override
  String get captureMoreQuestions => 'Continuer avec d\'autres questions';

  @override
  String get captureMoreAnswers => 'Autres réponses';

  @override
  String get captureWhenTitle => 'Quand est-ce arrivé ?';

  @override
  String captureMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Il y a $count minutes',
      one: 'Il y a $count minute',
    );
    return '$_temp0';
  }

  @override
  String get captureHourAgo => 'Il y a une heure';

  @override
  String get captureChooseDateTime => 'Choisir le jour et l\'heure';

  @override
  String get captureSavedMessage => 'Enregistrement sauvegardé';

  @override
  String get captureNoteLabel => 'Ce dont vous vous souvenez';

  @override
  String get captureWitnessNoteLabel => 'Ce que vous avez vu';

  @override
  String get captureNoteHint =>
      'Ex. « j\'ai senti une odeur étrange, puis je ne me souviens plus »';

  @override
  String get captureWitnessNoteHint =>
      'Ex. « il est tombé, il s\'est raidi, puis des secousses dans les bras »';

  @override
  String get captureDictateHelper =>
      'Vous pouvez dicter avec le micro du clavier.';

  @override
  String get captureSuggestionsTitle =>
      'Reconnaissez-vous quelque chose parmi ceci ?';

  @override
  String get captureSuggestionsBody =>
      'Suggestions tirées du texte : touchez pour les ajouter. Elles ne sont pas sélectionnées toutes seules.';

  @override
  String captureSuggestedBy(String words) {
    return 'Suggéré par les mots « $words »';
  }

  @override
  String captureContextSuggestedBy(String words) {
    return 'Circonstance suggérée par les mots « $words »';
  }

  @override
  String get captureNarrativeCopied => 'Récit copié dans vos mots.';

  @override
  String get captureNotEnoughDetails =>
      'Il n\'y a pas assez de détails pour proposer une catégorie. Vous pouvez quand même enregistrer l\'événement et le compléter plus tard.';

  @override
  String get captureProposedCategory => 'Catégorie proposée (à confirmer)';

  @override
  String captureConfidence(String level) {
    return 'Niveau de confiance : $level';
  }

  @override
  String get captureToClarify => 'À clarifier avec le médecin';

  @override
  String get captureAlternatives => 'Autres lectures possibles';

  @override
  String get captureSaveEvent => 'Enregistrer l\'événement';

  @override
  String get captureDeleteSeizure => 'Supprimer cette crise';

  @override
  String get captureAuraBanner =>
      'Aura enregistrée comme épisode à part entière. Parlez-en avec le médecin si elle se répète ou change.';

  @override
  String get captureAuraSummaryTitle => 'Résumé de l\'aura';

  @override
  String get captureAuraMood => 'Humeur';

  @override
  String get captureAuraMeds => 'Médicaments';

  @override
  String get captureAuraMissedDoses => 'Doses non prises';

  @override
  String get captureAuraType => 'Type d\'aura';

  @override
  String get captureAuraDuration => 'Durée';

  @override
  String get captureAuraConfusion => 'Confusion';

  @override
  String get captureAuraNoDetails =>
      'Vous n\'avez sélectionné aucun détail. Vous pouvez quand même l\'enregistrer et la compléter plus tard.';

  @override
  String get captureSaveAura => 'Enregistrer l\'aura';

  @override
  String get captureDeleteAura => 'Supprimer cette aura';

  @override
  String get captureNarrativeTitle => 'Le récit';

  @override
  String get captureNarrativeBody =>
      'Composé à partir des réponses données, sans les interpréter.';

  @override
  String get captureNarrativeCopy => 'Copier dans vos mots pour le corriger';

  @override
  String get captureNarrativeAlreadyCopied => 'Déjà copié dans vos mots';

  @override
  String get captureRecordedByWitness => 'Enregistré par un témoin';

  @override
  String captureTimedDuration(String duration) {
    return 'Durée chronométrée : $duration';
  }

  @override
  String get captureSeenTitle => 'Ce qui a été vu';

  @override
  String get captureDescribedTitle => 'Ce que vous avez décrit';

  @override
  String get captureNothingSelected => 'Rien de sélectionné.';

  @override
  String get captureWitnessWords => 'Mots du témoin';

  @override
  String get captureYourWords => 'Vos mots';

  @override
  String get captureContextTitle =>
      'Circonstances avant (pas forcément des causes)';

  @override
  String get captureBackToEdit => 'Revenir modifier';

  @override
  String get captureHelperFreeText =>
      'Écrivez ou dictez ce dont vous vous souvenez, même par fragments. Si vous ne vous souvenez pas, vous pouvez demander à la personne qui était avec vous, ou passer : je vous guiderai avec des questions.';

  @override
  String get captureHelperFreeTextWitness =>
      'Écrivez ou dictez ce que vous avez vu, dans l\'ordre où cela s\'est passé. Si vous préférez, passez : je vous guiderai avec des questions.';

  @override
  String get captureHelperContext =>
      'Ce sont des circonstances à signaler au médecin, pas forcément des causes.';

  @override
  String get captureHelperMeds =>
      'Cela sert de contexte pour le médecin, pas de preuve de la cause.';

  @override
  String get captureHelperMissedDoses =>
      'Ne rattrapez pas de doses sans l\'avis du médecin ou du pharmacien.';

  @override
  String get captureHelperWitnessHearsay =>
      'Seulement si la personne vous l\'a dit ou si vous l\'avez remarqué. Sinon, passez : elle pourra l\'ajouter elle-même plus tard.';

  @override
  String get captureHelperWitness =>
      'Touchez ce que vous avez vu. Si vous ne savez pas, passez.';

  @override
  String get captureHelperSelf =>
      'Touchez tout ce que vous reconnaissez. Vous pouvez aussi passer.';

  @override
  String captureDurationSeconds(int s) {
    String _temp0 = intl.Intl.pluralLogic(
      s,
      locale: localeName,
      other: '$s s',
      one: '$s s',
    );
    return '$_temp0';
  }

  @override
  String captureDurationMinutesSeconds(int m, int s) {
    String _temp0 = intl.Intl.pluralLogic(
      m,
      locale: localeName,
      other: '$m min $s s',
      one: '$m min $s s',
    );
    return '$_temp0';
  }

  @override
  String get witnessTitle => 'J\'assiste à une crise';

  @override
  String get witnessOverThreshold =>
      'Plus de 5 minutes se sont écoulées. Appelez le 112 maintenant.';

  @override
  String get witnessStartedEarlier => 'Elle a commencé avant : +30 secondes';

  @override
  String get witnessStop => 'La crise est finie : arrêter';

  @override
  String get witnessExitTitle => 'Voulez-vous quitter ?';

  @override
  String get witnessExitBody =>
      'Le chronomètre tourne encore. Vous pouvez l\'arrêter et enregistrer la crise, ou quitter sans rien enregistrer.';

  @override
  String get witnessExitContinue => 'Continuer';

  @override
  String get witnessExitDiscard => 'Quitter sans enregistrer';

  @override
  String get witnessExitStop => 'Arrêter et enregistrer';

  @override
  String get witnessDuration => 'Durée';

  @override
  String witnessDurationSemantic(String duration) {
    return 'Durée : $duration';
  }

  @override
  String get witnessOverFiveMinutes => 'Plus de 5 minutes';

  @override
  String get witnessTimerStarted =>
      'Le chronomètre a démarré quand vous avez ouvert cette page.';

  @override
  String get witnessCall112 => 'Appelez le 112';

  @override
  String get witnessCall112Failed =>
      'Impossible d\'ouvrir le téléphone. Appelez le 112 depuis un autre téléphone.';

  @override
  String witnessCallContact(String name) {
    return 'Appeler $name';
  }

  @override
  String witnessCallContactRelation(String name, String relation) {
    return 'Appeler $name ($relation)';
  }

  @override
  String witnessCallContactFailed(String name) {
    return 'Impossible d\'ouvrir le téléphone pour $name. Appelez depuis un autre téléphone.';
  }

  @override
  String get commonCancel => 'Annuler';

  @override
  String get commonDelete => 'Supprimer';

  @override
  String get commonSave => 'Enregistrer';

  @override
  String get commonOk => 'OK';

  @override
  String commonMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months mois',
      one: '$months mois',
    );
    return '$_temp0';
  }

  @override
  String get commonDeleteEventTitle => 'Supprimer cet événement ?';

  @override
  String get commonDeleteEventMessage =>
      'L\'événement sera retiré du journal et du rapport. Cette action est irréversible.';

  @override
  String get commonMachineTranslationWarning =>
      'Traduction automatique, pas encore relue par une personne de langue maternelle. En cas de doute, la version italienne fait foi.';

  @override
  String get calendarTitle => 'Journal';

  @override
  String get calendarGoToday => 'Aller à aujourd\'hui';

  @override
  String get calendarOpenReport => 'Liste et rapport PDF pour le médecin';

  @override
  String get calendarMonthFormat => 'Mois';

  @override
  String get calendarNoEventsDay => 'Aucun épisode enregistré ce jour-là.';

  @override
  String get calendarLegendSeizure => 'Crise';

  @override
  String get calendarLegendAura => 'Aura';

  @override
  String get calendarLegendCheckIn => 'Bilan fait';

  @override
  String calendarDayHeader(String date, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$date : $count épisodes.',
      one: '$date : un épisode.',
      zero: '$date : aucun épisode.',
    );
    return '$_temp0';
  }

  @override
  String get calendarCheckInTitle => 'Bilan du jour';

  @override
  String get calendarCheckInNoDetails => 'Fait, sans détails.';

  @override
  String get calendarSleepQuality0 => 'Sommeil : très mauvais.';

  @override
  String get calendarSleepQuality1 => 'Sommeil : mauvais.';

  @override
  String get calendarSleepQuality2 => 'Sommeil : moyen.';

  @override
  String get calendarSleepQuality3 => 'Sommeil : bon.';

  @override
  String get calendarSleepQuality4 => 'Sommeil : excellent.';

  @override
  String calendarSleepHours(String hours) {
    return 'Heures de sommeil : $hours.';
  }

  @override
  String calendarFactors(String factors) {
    return 'Facteurs : $factors.';
  }

  @override
  String calendarNote(String note) {
    return 'Note : $note';
  }

  @override
  String get calendarAuraDraft => 'Aura à compléter.';

  @override
  String get calendarAuraRecorded => 'Aura enregistrée.';

  @override
  String calendarProposal(String label) {
    return 'Proposition à confirmer avec le médecin : $label.';
  }

  @override
  String get calendarSeizureDraft => 'Crise à compléter.';

  @override
  String get calendarRecordedBySelf => 'Enregistré par vous.';

  @override
  String calendarSeizureAt(String time) {
    return 'Crise à $time';
  }

  @override
  String calendarAuraAt(String time) {
    return 'Aura à $time';
  }

  @override
  String get calendarDeleteEpisode => 'Supprimer cet épisode';

  @override
  String get patternsTitle => 'Évolution';

  @override
  String get patternsPeriodLabel => 'Période affichée';

  @override
  String get patternsEmptyTitle => 'Il faut encore quelques enregistrements';

  @override
  String get patternsEmptyBody =>
      'Pour montrer une évolution, il faut plus d\'épisodes et quelques bilans du matin sur cette période. Continuez à utiliser le journal quand vous vous en sentez capable : chaque donnée aide l\'échange avec le médecin.';

  @override
  String patternsSoFar(int seizures, int auras) {
    String _temp0 = intl.Intl.pluralLogic(
      seizures,
      locale: localeName,
      other: 'Crises : $seizures.',
      one: 'Crises : $seizures.',
    );
    String _temp1 = intl.Intl.pluralLogic(
      auras,
      locale: localeName,
      other: 'Auras : $auras.',
      one: 'Auras : $auras.',
    );
    return 'Jusqu\'ici sur la période. $_temp0 $_temp1';
  }

  @override
  String get patternsChartMonthTitle => 'Crises et auras par mois';

  @override
  String get patternsChartMonthSummary => 'Crises et auras par mois.';

  @override
  String get patternsChartDayPartTitle => 'Tranche horaire';

  @override
  String get patternsChartDayPartSummary => 'Épisodes par tranche horaire.';

  @override
  String get patternsChartWeekdayTitle => 'Jour de la semaine';

  @override
  String get patternsChartWeekdaySummary => 'Épisodes par jour de la semaine.';

  @override
  String patternsChartItem(String label, int seizures, int auras) {
    String _temp0 = intl.Intl.pluralLogic(
      seizures,
      locale: localeName,
      other: 'Crises : $seizures.',
      one: 'Crises : $seizures.',
    );
    String _temp1 = intl.Intl.pluralLogic(
      auras,
      locale: localeName,
      other: 'Auras : $auras.',
      one: 'Auras : $auras.',
    );
    return '$label. $_temp0 $_temp1';
  }

  @override
  String get patternsLegendSeizures => 'Crises (barre pleine)';

  @override
  String get patternsLegendAuras => 'Auras (barre rayée)';

  @override
  String get patternsFactorsTitle =>
      'Facteurs du bilan du matin les jours avec épisodes';

  @override
  String get patternsTherapyTitle => 'Traitement';

  @override
  String get patternsStatSeizures => 'Crises';

  @override
  String patternsStatSeizuresSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Crises sur la période : $count.',
      one: 'Crises sur la période : $count.',
    );
    return '$_temp0';
  }

  @override
  String get patternsStatAuras => 'Auras';

  @override
  String patternsStatAurasSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Auras sur la période : $count.',
      one: 'Auras sur la période : $count.',
    );
    return '$_temp0';
  }

  @override
  String get patternsMedianLabel =>
      'Intervalle médian entre crises (auras exclues)';

  @override
  String get patternsMedianNone =>
      'Intervalle médian entre crises : non calculable, il faut au moins deux crises.';

  @override
  String patternsMedianSemantics(String interval) {
    return 'Intervalle médian entre crises, auras exclues : $interval.';
  }

  @override
  String get medsTitle => 'Médicaments';

  @override
  String get medsAdd => 'Ajouter un médicament';

  @override
  String get medsIntro =>
      'Cette liste sert pour les rappels et pour le rapport. Ne changez pas les doses ni les horaires du traitement sans en avoir parlé avec le médecin.';

  @override
  String get medsTherapyHeader => 'Traitement';

  @override
  String get medsEmpty =>
      'Aucun médicament saisi. Touchez « Ajouter un médicament » pour commencer.';

  @override
  String medsHistoryHeader(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days derniers jours',
      one: 'Dernier jour',
    );
    return '$_temp0';
  }

  @override
  String get medsHistoryIntro =>
      'Touchez un jour pour voir ou corriger les prises. Noter aussi les doses non prises aide le médecin à ajuster le traitement.';

  @override
  String get medsNoLogs => 'Aucune prise enregistrée pour l\'instant.';

  @override
  String medsDose(String dose) {
    return 'Dose : $dose';
  }

  @override
  String get medsNoTimes => 'Aucun horaire défini.';

  @override
  String medsTimes(String times) {
    return 'Horaires : $times';
  }

  @override
  String get medsStatusActive => 'En cours';

  @override
  String get medsStatusSuspended => 'Suspendu';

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
    return 'Supprimer $name ?';
  }

  @override
  String get medsDeleteMessage =>
      'Le médicament sort du traitement et des rappels. Les prises déjà enregistrées restent dans l\'historique, avec son nom. Si vous voulez seulement l\'interrompre pendant un temps, désactivez « Actif ».';

  @override
  String get medsSwitchActive => 'Actif';

  @override
  String get medsActiveSubtitle =>
      'Il reçoit les rappels et apparaît dans les doses d\'aujourd\'hui.';

  @override
  String get medsSuspendedSubtitle =>
      'Pas de rappels tant que vous ne le réactivez pas.';

  @override
  String medsSummaryTaken(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Prises : $count.',
      one: 'Prises : $count.',
    );
    return '$_temp0';
  }

  @override
  String medsSummaryLate(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'En retard : $count.',
      one: 'En retard : $count.',
    );
    return '$_temp0';
  }

  @override
  String medsSummarySkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Non prises : $count.',
      one: 'Non prises : $count.',
    );
    return '$_temp0';
  }

  @override
  String medsSummaryOpen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'À indiquer : $count.',
      one: 'À indiquer : $count.',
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
  String get medsDoseScheduled => 'Prévue';

  @override
  String get medsDoseNotIndicated => 'Pas encore indiquée';

  @override
  String get medsTimePickerHelp => 'Heure de la dose';

  @override
  String get medsNameRequired => 'Écrivez le nom du médicament';

  @override
  String get medsNew => 'Nouveau médicament';

  @override
  String get medsEdit => 'Modifier le médicament';

  @override
  String get medsNameLabel => 'Nom du médicament';

  @override
  String get medsDoseLabel => 'Dose (comme vous l\'écrivez)';

  @override
  String get medsDoseHint => 'Ex. 500 mg, 1 comprimé';

  @override
  String get medsTimesHeader => 'Horaires';

  @override
  String get medsNoTimesEditor =>
      'Aucun horaire. Sans horaires, il n\'y a pas de rappels.';

  @override
  String medsChangeTime(String time) {
    return 'Modifier l\'horaire $time';
  }

  @override
  String medsRemoveTime(String time) {
    return 'Retirer l\'horaire $time';
  }

  @override
  String get medsAddTime => 'Ajouter un horaire';

  @override
  String get medsActiveNow => 'En cours actuellement';

  @override
  String get medsActiveNowSubtitle =>
      'Désactivez pour le marquer comme suspendu.';

  @override
  String get contactsTitle => 'Contacts et SOS';

  @override
  String get contactsOpenSos => 'Ouvrir l\'écran SOS';

  @override
  String get contactsCallsNote =>
      'Les appels et les messages ne partent que lorsque vous les touchez : l\'application ne prévient personne toute seule.';

  @override
  String get contactsHeader => 'Contacts d\'urgence';

  @override
  String get contactsEmpty =>
      'Aucun contact. Ajoutez une personne à appeler en cas de besoin.';

  @override
  String get contactsAdd => 'Ajouter un contact';

  @override
  String contactsCall(String name) {
    return 'Appeler $name';
  }

  @override
  String get contactsCallFailed =>
      'Impossible de lancer l\'appel. Vérifiez le numéro.';

  @override
  String contactsEditTooltip(String name) {
    return 'Modifier $name';
  }

  @override
  String contactsDeleteTooltip(String name) {
    return 'Supprimer $name';
  }

  @override
  String contactsDeleteTitle(String name) {
    return 'Supprimer $name ?';
  }

  @override
  String get contactsDeleteMessage =>
      'Le contact n\'apparaîtra plus dans l\'écran SOS.';

  @override
  String get contactsNew => 'Nouveau contact';

  @override
  String get contactsEdit => 'Modifier le contact';

  @override
  String get contactsNameLabel => 'Nom';

  @override
  String get contactsPhoneLabel => 'Téléphone';

  @override
  String get contactsRelationLabel => 'Relation (facultatif)';

  @override
  String get contactsRelationHint => 'Ex. sœur, collègue, voisin';

  @override
  String get contactsNameRequired => 'Écrivez un nom';

  @override
  String get contactsPhoneRequired => 'Écrivez un numéro de téléphone';

  @override
  String get contactsInstructionsHeader =>
      'Consignes pour la personne qui me porte secours';

  @override
  String get contactsInstructionsIntro =>
      'Elles apparaissent dans l\'écran SOS et quand un témoin utilise l\'application. N\'écrivez que ce que vous avez convenu avec votre médecin.';

  @override
  String get contactsInstructionsHint =>
      'Ex. : j\'ai un traitement d\'urgence prescrit et où il se trouve ; qui prévenir ; ce qui m\'aide quand je récupère.';

  @override
  String get contactsInstructionsSaved => 'Consignes enregistrées.';

  @override
  String get contactsInstructionsSave => 'Enregistrer les consignes';

  @override
  String get settingsTitle => 'Réglages';

  @override
  String get settingsAppearance => 'Apparence';

  @override
  String get settingsThemeSystem => 'Comme le téléphone';

  @override
  String get settingsThemeLight => 'Clair';

  @override
  String get settingsThemeDark => 'Sombre';

  @override
  String get settingsHighContrast => 'Contraste élevé';

  @override
  String get settingsHighContrastSubtitle =>
      'Couleurs plus nettes, bordures plus visibles.';

  @override
  String settingsTextSize(String percent) {
    return 'Taille du texte : $percent';
  }

  @override
  String get settingsPreview => 'Aperçu';

  @override
  String get settingsPreviewQuestion => 'Comment vous sentez-vous maintenant ?';

  @override
  String get settingsPreviewSkip =>
      'Vous pouvez toujours répondre « Je ne me souviens pas ».';

  @override
  String get settingsReminders => 'Rappels';

  @override
  String get settingsRemindersIntro =>
      'Notifications sur le téléphone uniquement. Le texte est neutre : ni noms de médicaments, ni le mot « crise ».';

  @override
  String get settingsNotificationsDenied =>
      'Les notifications ne sont pas autorisées pour Aura. Vous pouvez les activer dans les réglages du téléphone, puis réessayer ici.';

  @override
  String get settingsMorningCheckIn => 'Bilan du matin';

  @override
  String get settingsMorningCheckInSubtitle =>
      'Un rappel pour dire comment s\'est passée la nuit.';

  @override
  String get settingsCheckInTime => 'Heure du bilan';

  @override
  String get settingsMedReminders => 'Rappels des médicaments';

  @override
  String get settingsMedRemindersSubtitle =>
      'Aux horaires saisis dans Médicaments, pour les médicaments en cours.';

  @override
  String get settingsPrivacy => 'Confidentialité';

  @override
  String get settingsPrivacyLocal =>
      'Le journal, les médicaments, les bilans et les contacts restent uniquement sur ce téléphone, enregistrés sous forme chiffrée.';

  @override
  String get settingsPrivacyOffline =>
      'L\'application n\'utilise pas internet : elle n\'a ni serveur, ni compte, ni statistiques d\'utilisation, et n\'envoie vos données à personne.';

  @override
  String get settingsPrivacySos =>
      'Le bouton SOS appelle vos contacts ou leur prépare un message seulement quand vous le touchez. Aucun envoi automatique.';

  @override
  String get settingsPrivacyPdf =>
      'Le PDF pour le médecin, c\'est vous qui le partagez, quand et avec qui vous voulez. Une fois partagé, il n\'est plus chiffré : la personne qui le reçoit peut le lire.';

  @override
  String get settingsLanguage => 'Langue';

  @override
  String get settingsAppLanguage => 'Langue de l\'application';

  @override
  String get settingsReportLanguage => 'Langue du rapport pour le médecin';

  @override
  String get moreTitle => 'Plus';

  @override
  String get moreMeds => 'Médicaments';

  @override
  String get moreMedsSubtitle => 'Traitement, horaires et prises';

  @override
  String get moreContacts => 'Contacts et SOS';

  @override
  String get moreContactsSubtitle =>
      'Qui appeler et consignes pour la personne qui vous porte secours';

  @override
  String get moreReport => 'Rapport pour le médecin';

  @override
  String get moreReportSubtitle => 'Liste des événements et PDF à partager';

  @override
  String get moreSettings => 'Réglages';

  @override
  String get moreSettingsSubtitle => 'Thème, texte, rappels, confidentialité';

  @override
  String get reportTitle => 'Rapport pour le médecin';

  @override
  String get reportExportTooltip => 'Exporter le PDF pour le médecin';

  @override
  String get reportNothingToExport => 'Rien à exporter sur cette période.';

  @override
  String get reportPdfFailed => 'Impossible de créer le PDF. Réessayez.';

  @override
  String get reportPeriodLabel => 'Période du rapport';

  @override
  String get reportPeriodAll => 'Tout';

  @override
  String get reportPdfLanguage => 'Langue du PDF pour le médecin';

  @override
  String get reportCreatePdf => 'Créer le PDF pour le médecin';

  @override
  String get reportNoEvents => 'Aucun événement enregistré sur cette période.';

  @override
  String get reportCareTitle => 'Traitement et prises';

  @override
  String get reportNoMeds =>
      'Aucun médicament saisi. Vous pouvez en ajouter depuis Plus, Médicaments.';

  @override
  String reportDose(String dose) {
    return 'Dose : $dose';
  }

  @override
  String reportTimes(String times) {
    return 'Horaires : $times';
  }

  @override
  String get reportMedActive => 'En cours.';

  @override
  String get reportMedSuspended => 'Suspendu.';

  @override
  String get reportPatternsTitle => 'Évolution';

  @override
  String get reportPatternsNotEnough =>
      'Données encore insuffisantes pour décrire une évolution sur cette période.';

  @override
  String get reportDraft => 'Brouillon à compléter';

  @override
  String get reportInsufficient => 'Détails insuffisants';

  @override
  String get reportFieldSeparator => ' : ';

  @override
  String get reportFieldReporter => 'Enregistré par';

  @override
  String get reportReporterWitness => 'un témoin';

  @override
  String get reportReporterSelf => 'la personne elle-même';

  @override
  String get reportFieldContext => 'Facteurs de contexte';

  @override
  String get reportFieldMood => 'Humeur';

  @override
  String get reportFieldMeds => 'Médicaments';

  @override
  String get reportFieldMissedDoses => 'Doses non prises';

  @override
  String get reportFieldDuration => 'Durée';

  @override
  String get reportFieldConfusion => 'Confusion';

  @override
  String get reportFieldSymptoms => 'Symptômes';

  @override
  String get reportFieldNote => 'Note';

  @override
  String get reportDeleteEvent => 'Supprimer cet événement';

  @override
  String get reportStatEvents => 'Événements sur la période';

  @override
  String get reportStatThisMonth => 'Ce mois-ci';

  @override
  String get reportStatDrafts => 'À compléter';

  @override
  String reportStatSemantics(String label, String value) {
    return '$label : $value';
  }
}
