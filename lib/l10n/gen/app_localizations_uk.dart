// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get shellTabToday => 'Сьогодні';

  @override
  String get shellTabTodayTooltip =>
      'Сьогодні: запис події, реєстрація та ліки';

  @override
  String get shellTabDiary => 'Щоденник';

  @override
  String get shellTabDiaryTooltip => 'Щоденник: всі події в календарі';

  @override
  String get shellTabPatterns => 'Прогрес';

  @override
  String get shellTabPatternsTooltip => 'Прогрес: підсумок ваших даних';

  @override
  String get shellTabMore => 'Інше';

  @override
  String get shellTabMoreTooltip => 'Інше: ліки, контакти, налаштування, звіт';

  @override
  String get sosButtonLabel => 'SOS';

  @override
  String get sosButtonTooltip =>
      'SOS: зателефонуйте за допомогою або до ваших контактів';

  @override
  String get firstAidPersonalTitle => 'Особисті рекомендації';

  @override
  String get firstAidDoTitle => 'Що робити';

  @override
  String get firstAidDo1 => 'Залишайтеся з людиною та дивіться на годинник.';

  @override
  String get firstAidDo2 => 'Захистіть голову за допомогою чогось м\'якого.';

  @override
  String get firstAidDo3 =>
      'Уникайте контактов з гострими або твердими предметами. Злегка розслабте м\'язи, які стискають шию.';

  @override
  String get firstAidDo4 =>
      'Під час землетрусів не рухайтеся, якщо це не є необхідним для вашої безпеки (наприклад, якщо ви знаходитесь на дорозі, біля води, поблизу вогню або на сходах).';

  @override
  String get firstAidDo5 =>
      'Лише після завершення судорог: поверніть її на бік (безпечна бокова позиція).';

  @override
  String get firstAidDo6 =>
      'Зачекай, поки вона знову проснеться та стане в себе. Поговори з нею спокійно та перевір, чи не отримала вона травми.';

  @override
  String get firstAidDontTitle => 'Що не робити';

  @override
  String get firstAidDont1 => 'Не стримувати рухи.';

  @override
  String get firstAidDont2 =>
      'Не вживати нічого в рот: ні пальці, ні предмети, ні воду чи їжу. Єдиний виняток: препарат для екстреної допомоги, призначений лікарем, якщо він зазначений у персональних даних і ви знаєте, як його застосовувати.';

  @override
  String get firstAidDont3 =>
      'Не давайте їсти чи пити, поки вона повністю не проснеться.';

  @override
  String get firstAidCall112Title => 'Коли викликати 112';

  @override
  String get firstAidCall1 => 'Криза триває більше 5 хвилин.';

  @override
  String get firstAidCall2 => 'Один напад слідує за іншим, без перерви.';

  @override
  String get firstAidCall3 =>
      'Утруднене дихання або відсутність пробудження після нападу.';

  @override
  String get firstAidCall4 =>
      'Вона отримала травму, криза сталася у воді, або людина вагітна.';

  @override
  String get firstAidRescuerFallback =>
      'У цієї людини епілепсія. Якщо у неї відбувається приступ: захистіть голову, не намагайтеся її утримати, не кладіть їй нічого в рот; коли приступ закінчиться, поверніть її на бік. Зателефонуйте за номером 112, якщо приступ триває більше 5 хвилин.';

  @override
  String get sosTitle => 'SOS';

  @override
  String get sosIntro => 'Не починайте самостійно: виберіть, кого викликати.';

  @override
  String get sosCall112 => 'Зателефонуйте за номером 112';

  @override
  String get sosCall112Failed =>
      'Я не можу відкрити телефон. Зателефонуйте за номером 112 з іншого телефону.';

  @override
  String get sosRescuerHeading => 'Для кого ви викликаєте допомогу';

  @override
  String get sosRescuerIntro =>
      'Ви можете показати цю сторінку тому, хто з вами.';

  @override
  String get sosNoContactsTitle => 'Жодного екстреного контакту';

  @override
  String get sosNoContactsBody =>
      'Додайте людину, з якою потрібно зателефонувати або сповістити одним дотиком.';

  @override
  String get sosAddContact => 'Додайте контакт';

  @override
  String get sosContactsTitle => 'Ваші контакти';

  @override
  String sosContactNameRelation(String name, String relation) {
    return '$name · $relation';
  }

  @override
  String get sosCallContact => 'Звернення';

  @override
  String sosCallContactSemantic(String name) {
    return 'Звернення $name';
  }

  @override
  String sosCallContactFailed(String name) {
    return 'Я не можу відкрити телефон для $name.';
  }

  @override
  String get sosSms => 'SMS';

  @override
  String sosSmsSemantic(String name) {
    return 'Напишіть SMS до $name: ви відправляєте його';
  }

  @override
  String sosSmsFailed(String name) {
    return 'Я не можу відкрити повідомлення для $name.';
  }

  @override
  String get sosSmsBody =>
      'Мені потрібна допомога. Чи можете ви зателефонувати мені або зв\'язатися зі мною? (повідомлення від Aura)';

  @override
  String get sosGeneralInstructionsTitle => 'Загальні інструкції';

  @override
  String get sosPersonalInstructionsTitle => 'Індивідуальні інструкції';

  @override
  String get sosWriteInstructions => 'Напишіть свої інструкції';

  @override
  String checkinTitle(String step) {
    return 'Запис · $step';
  }

  @override
  String checkinProgress(int n, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'Питання $n з $total',
      many: 'Питання $n з $total',
      few: 'Питання $n з $total',
      one: 'Питання $n №$total',
    );
    return '$_temp0';
  }

  @override
  String get checkinStepSleep => 'Сон';

  @override
  String get checkinQuestionSleep => 'Як пройшов сон сьогодні?';

  @override
  String get checkinStepHours => 'Години сну';

  @override
  String get checkinQuestionHours => 'Скільки годин ви спали, приблизно?';

  @override
  String get checkinStepCircumstances => 'Обставини';

  @override
  String get checkinQuestionCircumstances =>
      'Чи є щось, що потрібно записати сьогодні або вчора ввечері?';

  @override
  String get checkinStepNote => 'Запис';

  @override
  String get checkinQuestionNote => 'Ви хочете додати запис?';

  @override
  String get checkinCircumstancesHelper =>
      'Це обставини, які потрібно повідомити лікарю, можливо, не обов\'язково пов\'язані з причинами. Ви також можете пропустити.';

  @override
  String get checkinSkipHelper => 'Ви також можете пропустити.';

  @override
  String get checkinSave => 'Зберегти';

  @override
  String get checkinNext => 'Avanti';

  @override
  String get checkinBack => 'Назад';

  @override
  String get checkinSkip => 'Я не знаю / пропустити';

  @override
  String get checkinSkipAndSave => 'Пропустити та зберегти';

  @override
  String get checkinSaved => 'Запис збережено.';

  @override
  String get checkinQualityTerrible => 'Дуже погано';

  @override
  String get checkinQualityPoor => 'Недостатньо';

  @override
  String get checkinQualitySoSo => 'Так собі';

  @override
  String get checkinQualityGood => 'Добре';

  @override
  String get checkinQualityExcellent => 'Чудово';

  @override
  String get checkinHoursFourOrLess => '4 або менше';

  @override
  String get checkinHoursTenOrMore => '10 або більше';

  @override
  String get checkinNoteLabel => 'Примітка (необов\'язкова)';

  @override
  String get checkinDictateHelper =>
      'Ви можете записати за допомогою мікрофона клавіатури.';

  @override
  String get homeTitle => 'Aura · Сьогодні';

  @override
  String get homeSeizureButton => 'У мене була епілептична криза.';

  @override
  String get homeAuraButton => 'У мене була аура.';

  @override
  String get homeCaptureHint =>
      'Один дотик записує час. Деталі ви можете додати пізніше.';

  @override
  String get homeCaptureSemanticHint =>
      'Негайно запишіть час і відкрийте питання';

  @override
  String get homeWitnessButton => 'Я спостерігаю за кризою';

  @override
  String get homeUnreadableData =>
      'Деякі збережені дані не читаються і зберігаються окремо.';

  @override
  String get homeUnreadableDismiss => 'Я зрозумів';

  @override
  String homeDraftsTitle(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n реєстрацій, які необхідно завершити',
      many: '$n записів, які потрібно заповнити',
      few: '$n реєстрації, які потрібно завершити',
      one: '$n реєстрація, яку потрібно завершити',
    );
    return '$_temp0';
  }

  @override
  String get homeDraftsBody =>
      'Коли ви відчуваєте. Навіть просто час вже корисний.';

  @override
  String get homeCheckinTodo => 'Запис сьогодні: потрібно зробити';

  @override
  String get homeCheckinDone => 'Запис сьогодні: зроблено';

  @override
  String get homeCheckinPrompt =>
      'Як пройшла ніч? За кілька хвилин, і ви можете пропустити те, що вам невідомо.';

  @override
  String get homeCheckinStart => 'Зробіть запис';

  @override
  String get homeCheckinEdit => 'Змінити запис';

  @override
  String homeCheckinSleep(String quality) {
    return 'Сон: $quality';
  }

  @override
  String homeCheckinHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Години сну: приблизно $hours',
      many: 'Години сну: приблизно $hours',
      few: 'Години сну: приблизно $hours',
      one: 'Години сну: приблизно $hours',
    );
    return '$_temp0';
  }

  @override
  String homeCheckinFactors(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n випадків, що були зафіксовані',
      many: '$n випадків, що були зафіксовані',
      few: '$n випадки, що були зафіксовані',
      one: '$n випадків, зафіксованих',
    );
    return '$_temp0';
  }

  @override
  String get homeCheckinRecorded => 'Записано.';

  @override
  String get homeDosesTitle => 'Ліки сьогодні';

  @override
  String get homeDosesNone =>
      'Жодної дози сьогодні. Якщо хочете, ви можете ввести терапію та її час.';

  @override
  String get homeSetTherapy => 'Встановіть терапію';

  @override
  String get homeDoseSkippedNote =>
      'Segnarlo допомагає лікарю коригувати лікування. Щоб отримати наступну дозу, зверніться до лікаря або фармацевта.';

  @override
  String homeDoseNameWithDose(String medication, String dose) {
    return '$medication · $dose';
  }

  @override
  String homeDoseTimeAndName(String time, String medication) {
    return '$time $medication';
  }

  @override
  String get homeDoseChange => 'Змінити';

  @override
  String homeDoseChangeSemantic(String medication, String time) {
    return 'Змінити стан $medication для $time';
  }

  @override
  String get homeRecentTitle => 'Останні події';

  @override
  String get homeRecentEmpty => 'Жодна подія не завершена.';

  @override
  String get homeOpenDiary => 'Переглянути все в щоденнику';

  @override
  String homeEventSeizure(String date) {
    return 'Криза · $date';
  }

  @override
  String homeEventSeizureWitness(String date) {
    return 'Криза (зафіксована свідком) · $date';
  }

  @override
  String homeEventAura(String date) {
    return 'Aura · $date';
  }

  @override
  String homeEventAuraWitness(String date) {
    return 'Aura (запис свідка) · $date';
  }

  @override
  String get homeEventDraft => 'Черновик: натисніть для завершення';

  @override
  String homeEventDetails(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n пунктів, що були записані',
      many: '$n пунктів, що були записані',
      few: '$n деталі, що були записані',
      one: '$n деталі, що були записані',
    );
    return '$_temp0';
  }

  @override
  String get captureStepFreeTextTitle => 'У ваших словах';

  @override
  String get captureStepFreeTextQuestion =>
      'Опишіть своїми словами, що ви пам\'ятаєте';

  @override
  String get captureStepFreeTextWitnessQuestion =>
      'Опишіть своїми словами, що ви бачили';

  @override
  String get captureStepMoodTitle => 'Настрій';

  @override
  String get captureStepMoodQuestion => 'Як ви почувалися раніше?';

  @override
  String get captureStepMoodWitnessQuestion => 'Яким був цей чоловік раніше?';

  @override
  String get captureStepMedsTitle => 'Ліки';

  @override
  String get captureStepMedsQuestion =>
      'В останні дні були випадки, коли дозу ліків було прийнято з затримкою або не було прийнято?';

  @override
  String get captureStepMedsWitnessQuestion =>
      'Чи були в останні дні випадки, коли дозу ліків було прийнято з запізненням або не було прийнято?';

  @override
  String get captureStepMissedDosesTitle => 'Дозу не прийнято';

  @override
  String get captureStepMissedDosesQuestion =>
      'Приблизно, скільки доз було пропущено або прийнято з затримкою?';

  @override
  String get captureStepMissedDosesWitnessQuestion =>
      'Приблизно, скільки доз було пропущено або прийнято з запізненням?';

  @override
  String get captureStepContextTitle => 'Що було раніше';

  @override
  String get captureStepContextQuestion => 'Що було раніше?';

  @override
  String get captureStepContextWitnessQuestion =>
      'Що було раніше, наскільки ви знаєте?';

  @override
  String get captureStepSensesTitle => 'Раніше';

  @override
  String get captureStepSensesQuestion => 'Чи чули ви щось незадовго до цього?';

  @override
  String get captureStepSensesWitnessQuestion =>
      'Людина повідомила, що чула щось незадовго до цього?';

  @override
  String get captureStepAuraTypeTitle => 'Тип аури';

  @override
  String get captureStepAuraTypeQuestion => 'Який тип аури ви відчували?';

  @override
  String get captureStepAuraTypeWitnessQuestion =>
      'Що він повідомив, що відчував?';

  @override
  String get captureStepBodyTitle => 'Тіло';

  @override
  String get captureStepBodyQuestion => 'Що зробив організм?';

  @override
  String get captureStepAwarenessTitle => 'Присутність';

  @override
  String get captureStepAwarenessQuestion =>
      'Чи присутній? Чи усвідомлював ти, що відбувається?';

  @override
  String get captureStepAwarenessWitnessQuestion =>
      'Чи був присутній? Чи відповідав?';

  @override
  String get captureStepAfterTitle => 'Після';

  @override
  String get captureStepAfterQuestion => 'Що сталося одразу після цього?';

  @override
  String get captureStepAuraDurationTitle => 'Тривалість';

  @override
  String get captureStepAuraDurationQuestion => 'Який приблизний тривалість?';

  @override
  String get captureStepConfusionTitle => 'Дезорієнтація';

  @override
  String get captureStepConfusionQuestion =>
      'Чи відчували ви дезорієнтацію або відчували себе не зосередженими?';

  @override
  String get captureStepConfusionWitnessQuestion =>
      'Людина була дезорієнтована або мало уважна?';

  @override
  String captureProgress(int n, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'Питання $n з $total',
      many: 'Питання $n з $total',
      few: 'Питання $n з $total',
      one: 'Питання $n №$total',
    );
    return '$_temp0';
  }

  @override
  String get captureFinalSummarySemantic => 'Підсумок';

  @override
  String get captureReviewTitle => 'Пропозиція';

  @override
  String get captureAuraReviewTitle => 'Підсумок';

  @override
  String get captureSeeProposal => 'Переглянути пропозицію';

  @override
  String get captureSeeSummary => 'Переглянути підсумок';

  @override
  String get captureNext => 'Далі';

  @override
  String get captureBack => 'Повернутися';

  @override
  String get captureSkip => 'Я не пам\'ятаю / пропустити';

  @override
  String get captureNoteLabel => 'Що ти пам\'ятаєш';

  @override
  String get captureWitnessNoteLabel => 'Що ти бачив';

  @override
  String get captureNoteHint =>
      'Наприклад: \"Я почув дивний запах, потім не пам\'ятаю\"';

  @override
  String get captureWitnessNoteHint =>
      'Наприклад: \"Він впав, напружився, потім судоми в руках\"';

  @override
  String get captureDictateHelper =>
      'Ви можете говорити через мікрофон клавіатури.';

  @override
  String get captureSuggestionsTitle => 'Чи розпізнаєте ви щось із цього?';

  @override
  String get captureSuggestionsBody =>
      'Пропозиції з тексту: натисніть, щоб додати. Вони не обираються автоматично.';

  @override
  String captureSuggestedBy(String words) {
    return 'Запропоновано словами \"$words\"';
  }

  @override
  String captureContextSuggestedBy(String words) {
    return 'Обставина, запропонована словами \"$words\"';
  }

  @override
  String get captureNarrativeCopied => 'Переказ, написаний вашими словами.';

  @override
  String get captureNotEnoughDetails =>
      'Недостатньо деталей для присвоєння категорії. Ви все одно можете зберегти подію та завершити її пізніше.';

  @override
  String get captureProposedCategory =>
      'Запропонована категорія (необхідно підтвердити)';

  @override
  String captureConfidence(String level) {
    return 'Confidenza: $level';
  }

  @override
  String get captureToClarify => 'Потрібно обговорити це з лікарем.';

  @override
  String get captureAlternatives => 'Інші можливі джерела';

  @override
  String get captureSaveEvent => 'Зберегти подію';

  @override
  String get captureDeleteSeizure => 'Видалити цей приступ';

  @override
  String get captureAuraBanner =>
      'Аура зафіксована як окремий епізод. Обговоріть це з лікарем, якщо це повторюється або змінюється.';

  @override
  String get captureAuraSummaryTitle => 'Підсумок аури';

  @override
  String get captureAuraMood => 'Настрій';

  @override
  String get captureAuraMeds => 'Ліки';

  @override
  String get captureAuraMissedDoses => 'Ліки не приймати';

  @override
  String get captureAuraType => 'Тип аури';

  @override
  String get captureAuraDuration => 'Тривалість';

  @override
  String get captureAuraConfusion => 'Дезорієнтація';

  @override
  String get captureAuraNoDetails =>
      'Ви не обрали деталі. Ви можете зберегти її та завершити пізніше.';

  @override
  String get captureSaveAura => 'Зберегти ауру';

  @override
  String get captureDeleteAura => 'Видалити цю ауру';

  @override
  String get captureNarrativeTitle => 'Розповідь';

  @override
  String get captureNarrativeBody =>
      'Складена з наданих відповідей, без їх інтерпретації.';

  @override
  String get captureNarrativeCopy => 'Скопіюйте в своїх словах для виправлення';

  @override
  String get captureNarrativeAlreadyCopied => 'Вже скопійовано в ваших словах';

  @override
  String get captureRecordedByWitness => 'Зафіксовано свідком';

  @override
  String captureTimedDuration(String duration) {
    return 'Визначений час: $duration';
  }

  @override
  String get captureSeenTitle => 'Що було побачено';

  @override
  String get captureDescribedTitle => 'Що ви описали';

  @override
  String get captureNothingSelected => 'Жодного вибору.';

  @override
  String get captureWitnessWords => 'Слова свідка';

  @override
  String get captureYourWords => 'Ваші слова';

  @override
  String get captureContextTitle => 'Обставини до (не обов\'язково причини)';

  @override
  String get captureBackToEdit => 'Повернутися до редагування';

  @override
  String get captureHelperFreeText =>
      'Записуйте або вимовляйте те, що пам\'ятаєте, навіть у вигляді фрагментів. Якщо не пам\'ятаєте, ви можете запитати у того, хто був з вами, або пропустити: я допоможу вам через запитання.';

  @override
  String get captureHelperFreeTextWitness =>
      'Записуйте або вимовляйте те, що ви бачили, в тому порядку, в якому це сталося. Якщо бажаєте, пропустіть: я допоможу вам через запитання.';

  @override
  String get captureHelperContext =>
      'Це обставини, які необхідно повідомити лікарю, можливо, не обов\'язково пов\'язані з причинами.';

  @override
  String get captureHelperMeds =>
      'Використовувати як інформацію для лікаря, а не як доказ причини.';

  @override
  String get captureHelperMissedDoses =>
      'Не припиняйте прийом ліків без консультації з лікарем або фармацевтом.';

  @override
  String get captureHelperWitnessHearsay =>
      'Тільки якщо вам це сказали або ви помітили. Інакше пропустіть: вона зможе додати це пізніше.';

  @override
  String get captureHelperWitness =>
      'Доторкніться до того, що ви бачили. Якщо не знаєте, пропустіть.';

  @override
  String get captureHelperSelf =>
      'Доторкніться до всього, що ви знаєте. Ви також можете пропустити.';

  @override
  String captureDurationSeconds(int s) {
    String _temp0 = intl.Intl.pluralLogic(
      s,
      locale: localeName,
      other: '$s секунд',
      many: '$s секунд',
      few: '$s рази',
      one: '$s с',
    );
    return '$_temp0';
  }

  @override
  String captureDurationMinutesSeconds(int m, int s) {
    String _temp0 = intl.Intl.pluralLogic(
      m,
      locale: localeName,
      other: '$m хвилин $s секунд',
      many: '$m хвилин $s секунд',
      few: '$m хвилини $s секунд',
      one: '$m хвилини $s секунд',
    );
    return '$_temp0';
  }

  @override
  String get witnessTitle => 'Я спостерігаю за нападом';

  @override
  String get witnessOverThreshold =>
      'Про минуло більше 5 хвилин. Негайно зателефонуйте за номером 112.';

  @override
  String get witnessStartedEarlier => 'Він почався раніше: +30 секунд';

  @override
  String get witnessStop => 'Напад закінчився: зупинити';

  @override
  String get witnessExitTitle => 'Хочете вийти?';

  @override
  String get witnessExitBody =>
      'Таймер продовжує працювати. Ви можете його зупинити та записати епізод, або вийти, не записуючи нічого.';

  @override
  String get witnessExitContinue => 'Продовжуй';

  @override
  String get witnessExitDiscard => 'Вийди, не записуючи';

  @override
  String get witnessExitStop => 'Зупини та запиши';

  @override
  String get witnessDuration => 'Тривалість';

  @override
  String witnessDurationSemantic(String duration) {
    return 'Тривалість: $duration';
  }

  @override
  String get witnessOverFiveMinutes => 'Більше 5 хвилин';

  @override
  String get witnessTimerStarted =>
      'Таймер почав працювати, коли ви відкрили цю сторінку.';

  @override
  String get witnessCall112 => 'Зателефонуйте за номером 112';

  @override
  String get witnessCall112Failed =>
      'Я не можу відкрити телефон. Зателефонуйте за номером 112 з іншого телефону.';

  @override
  String witnessCallContact(String name) {
    return 'Зателефонуй $name';
  }

  @override
  String witnessCallContactRelation(String name, String relation) {
    return 'Зателефонуй $name ($relation)';
  }

  @override
  String witnessCallContactFailed(String name) {
    return 'Я не можу відкрити телефон протягом $name. Зателефонуйте з іншого телефону.';
  }

  @override
  String get commonCancel => 'Скасувати';

  @override
  String get commonDelete => 'Видалити';

  @override
  String get commonSave => 'Зберегти';

  @override
  String get commonOk => 'Добре';

  @override
  String commonMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months місяців',
      many: '$months місяців',
      few: '$months місяці',
      one: '$months місяців',
    );
    return '$_temp0';
  }

  @override
  String get commonDeleteEventTitle => 'Видалити цю подію?';

  @override
  String get commonDeleteEventMessage =>
      'Ця подія буде видалена з щоденника та звіту. Дія не може бути скасована.';

  @override
  String get commonMachineTranslationWarning =>
      'Додаток для ведення щоденника для людей з епілепсією та їхніх опікунів; медичні тексти повинні бути точними, без спрощень, без додаткових пояснень. Залишити без змін токени, такі як ⟦0⟧ та ⟪0⟫. Вивести лише переклад.\n\nПримітка: Автоматичний переклад, ще не перевірений носієм мови. У разі сумнівів, слід дотримуватися італійської версії.';

  @override
  String get calendarTitle => 'Щоденник';

  @override
  String get calendarGoToday => 'Перейти до сьогоднішньої дати';

  @override
  String get calendarOpenReport => 'Список та PDF-звіт для лікаря';

  @override
  String get calendarMonthFormat => 'Місяць';

  @override
  String get calendarNoEventsDay => 'Жодної події не зафіксовано в цей день.';

  @override
  String get calendarLegendSeizure => 'Криза';

  @override
  String get calendarLegendAura => 'Аура';

  @override
  String get calendarLegendCheckIn => 'Запис';

  @override
  String calendarDayHeader(String date, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$date: $count епізоду.',
      many: '$date: $count епізодів.',
      few: '$date: $count епізоди.',
      one: '$date: $count епізод.',
      zero: '$date: жодного епізоду.',
    );
    return '$_temp0';
  }

  @override
  String get calendarCheckInTitle => 'Запис за день';

  @override
  String get calendarCheckInNoDetails => 'Записано, без деталей.';

  @override
  String get calendarSleepQuality0 => 'Sonno: дуже погано.';

  @override
  String get calendarSleepQuality1 => 'Sonno: недостатньо.';

  @override
  String get calendarSleepQuality2 => 'Sonno: непогано.';

  @override
  String get calendarSleepQuality3 => 'Sonno: добре.';

  @override
  String get calendarSleepQuality4 => 'Sonno: добре.';

  @override
  String calendarSleepHours(String hours) {
    return 'Години сну: $hours.';
  }

  @override
  String calendarFactors(String factors) {
    return 'Фактори: $factors.';
  }

  @override
  String calendarNote(String note) {
    return 'Примітка: $note';
  }

  @override
  String get calendarAuraDraft => 'Аура для завершення.';

  @override
  String get calendarAuraRecorded => 'Aura зареєстрована.';

  @override
  String calendarProposal(String label) {
    return 'Пропозиція для обговорення з лікарем: $label.';
  }

  @override
  String get calendarSeizureDraft => 'Криза, яку потрібно заповнити.';

  @override
  String get calendarRecordedBySelf => 'Записано вами.';

  @override
  String calendarSeizureAt(String time) {
    return 'Криза у $time';
  }

  @override
  String calendarAuraAt(String time) {
    return 'Aura у $time';
  }

  @override
  String get calendarDeleteEpisode => 'Видалити цей епізод';

  @override
  String get patternsTitle => 'Прогрес';

  @override
  String get patternsPeriodLabel => 'Показаний період';

  @override
  String get patternsEmptyTitle => 'Потрібно ще записати';

  @override
  String get patternsEmptyBody =>
      'Для демонстрації динаміки необхідно більше випадків та декілька щоденних записів у цей період. Продовжуйте вести щоденник, коли відчуваєте необхідність: кожна інформація допоможе в обговоренні з лікарем.';

  @override
  String patternsSoFar(int seizures, int auras) {
    String _temp0 = intl.Intl.pluralLogic(
      seizures,
      locale: localeName,
      other: 'Криза: $seizures.',
      many: 'Криза: $seizures.',
      few: 'Криза: $seizures.',
      one: 'Криза: $seizures.',
    );
    String _temp1 = intl.Intl.pluralLogic(
      auras,
      locale: localeName,
      other: 'Ауре: $auras.',
      many: 'Ауре: $auras.',
      few: 'Ауре: $auras.',
      one: 'Ауре: $auras.',
    );
    return 'До цього періоду. $_temp0 $_temp1';
  }

  @override
  String get patternsChartMonthTitle => 'Криза та аура протягом місяця';

  @override
  String get patternsChartMonthSummary =>
      'Кризи та періоди без судом протягом місяця.';

  @override
  String get patternsChartDayPartTitle => 'Час';

  @override
  String get patternsChartDayPartSummary => 'Епізоди за часовими проміжками.';

  @override
  String get patternsChartWeekdayTitle => 'День тижня';

  @override
  String get patternsChartWeekdaySummary =>
      'Кількість епізодів протягом дня за тиждень.';

  @override
  String patternsChartItem(String label, int seizures, int auras) {
    String _temp0 = intl.Intl.pluralLogic(
      seizures,
      locale: localeName,
      other: 'Криза: $seizures.',
      many: 'Криза: $seizures.',
      few: 'Криза: $seizures.',
      one: 'Криза: $seizures.',
    );
    String _temp1 = intl.Intl.pluralLogic(
      auras,
      locale: localeName,
      other: 'Ауре: $auras.',
      many: 'Ауре: $auras.',
      few: 'Ауре: $auras.',
      one: 'Ауре: $auras.',
    );
    return '$label. $_temp0 $_temp1';
  }

  @override
  String get patternsLegendSeizures => 'Криза (заповнена область)';

  @override
  String get patternsLegendAuras => 'Aure (вертикальний рядок)';

  @override
  String get patternsFactorsTitle =>
      'Фактори, що впливають на реєстрацію в дні з припадками';

  @override
  String get patternsTherapyTitle => 'Терапія';

  @override
  String get patternsStatSeizures => 'Криза';

  @override
  String patternsStatSeizuresSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Криза в період: $count.',
      many: 'Криза в період: $count.',
      few: 'Криза в період: $count.',
      one: 'Криза в цей період: $count.',
    );
    return '$_temp0';
  }

  @override
  String get patternsStatAuras => 'Ауре';

  @override
  String patternsStatAurasSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ауре в період: $count.',
      many: 'Ауре в період: $count.',
      few: 'Ауре в період: $count.',
      one: 'Ауре в період: $count.',
    );
    return '$_temp0';
  }

  @override
  String get patternsMedianLabel =>
      'Середній інтервал між епізодами (кризами, за винятком)';

  @override
  String get patternsMedianNone =>
      'Середня тривалість між епізодами: не може бути обчислена, потрібні щонайменше два епізоди.';

  @override
  String patternsMedianSemantics(String interval) {
    return 'Середня тривалість між епізодами, виключно без судом: $interval.';
  }

  @override
  String get medsTitle => 'Ліки';

  @override
  String get medsAdd => 'Додати ліки';

  @override
  String get medsIntro =>
      'Цей список призначений для нагадувань та звітності. Не змінюйте дозування або графік лікування без консультації з лікарем.';

  @override
  String get medsTherapyHeader => 'Терапія';

  @override
  String get medsEmpty =>
      'Жоден препарат не додано. Натисніть \"Додати препарат\", щоб почати.';

  @override
  String medsHistoryHeader(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Останні $days днів',
      many: 'Останні $days днів',
      few: 'Останні $days дні',
      one: 'Останні $days дні',
    );
    return '$_temp0';
  }

  @override
  String get medsHistoryIntro =>
      'Натисніть на день, щоб переглянути або виправити введені дані. Також, позначте пропущені дози, щоб допомогти лікарю скоригувати лікування.';

  @override
  String get medsNoLogs => 'Наразі не було зафіксовано жодних змін.';

  @override
  String medsDose(String dose) {
    return 'Дозування: $dose';
  }

  @override
  String get medsNoTimes => 'Не встановлено жодного часу.';

  @override
  String medsTimes(String times) {
    return 'Розклади: $times';
  }

  @override
  String get medsStatusActive => 'У терапії';

  @override
  String get medsStatusSuspended => 'Призупинено';

  @override
  String medsEditTooltip(String name) {
    return 'Змінити $name';
  }

  @override
  String medsDeleteTooltip(String name) {
    return 'Видалити $name';
  }

  @override
  String medsDeleteTitle(String name) {
    return 'Видаляти $name?';
  }

  @override
  String get medsDeleteMessage =>
      'Ліки припиняються з терапії та нагадувань. Записані дози залишаються в історії, з їх назвою. Якщо ви хочете просто припинити прийом на певний період, вимкніть \"Активний\".';

  @override
  String get medsSwitchActive => 'Активно';

  @override
  String get medsActiveSubtitle =>
      'Отримуйте нагадування та порівнюйте дозування з сьогоднішнім.';

  @override
  String get medsSuspendedSubtitle =>
      'Не встановлюйте нагадування, поки не активуєте його.';

  @override
  String medsSummaryTaken(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Пресе: $count.',
      many: 'Пресе: $count.',
      few: 'Пресе: $count.',
      one: 'Пресе: $count.',
    );
    return '$_temp0';
  }

  @override
  String medsSummaryLate(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Запізнення: $count.',
      many: 'Запізнення: $count.',
      few: 'Запізнення: $count.',
      one: 'Запізнення: $count.',
    );
    return '$_temp0';
  }

  @override
  String medsSummarySkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Не прийнято: $count.',
      many: 'Не прийнято: $count.',
      few: 'Не прийнято: $count.',
      one: 'Не прийнято: $count.',
    );
    return '$_temp0';
  }

  @override
  String medsSummaryOpen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Необхідно вказати: $count.',
      many: 'Необхідно вказати: $count.',
      few: 'Необхідно вказати: $count.',
      one: 'Необхідно вказати: $count.',
    );
    return '$_temp0';
  }

  @override
  String get medsToday => 'Сьогодні';

  @override
  String medsDoseLine(String time, String name) {
    return '$time, $name';
  }

  @override
  String medsDoseSheetTitle(String name, String time) {
    return '$name, $time';
  }

  @override
  String get medsDoseScheduled => 'У програмі';

  @override
  String get medsDoseNotIndicated => 'Ще не вказано';

  @override
  String get medsTimePickerHelp => 'Час прийому дози';

  @override
  String get medsNameRequired => 'Напишіть назву ліків';

  @override
  String get medsNew => 'Нова назва ліків';

  @override
  String get medsEdit => 'Змінити назву ліків';

  @override
  String get medsNameLabel => 'Назва ліків';

  @override
  String get medsDoseLabel => 'Дозу (як ви пишете)';

  @override
  String get medsDoseHint => 'Ес. 500 мг, 1 таблетка';

  @override
  String get medsTimesHeader => 'Графік прийому ліків';

  @override
  String get medsNoTimesEditor =>
      'Відсутність розкладу. Без розкладу не надходять нагадування.';

  @override
  String medsChangeTime(String time) {
    return 'Змінити графік прийому ліків $time';
  }

  @override
  String medsRemoveTime(String time) {
    return 'Видалити графік прийому ліків $time';
  }

  @override
  String get medsAddTime => 'Додати графік прийому ліків';

  @override
  String get medsActiveNow => 'Під час терапії';

  @override
  String get medsActiveNowSubtitle =>
      'Встановіть позначку, щоб позначити його як \"призупинено\".';

  @override
  String get contactsTitle => 'Контакти та SOS';

  @override
  String get contactsOpenSos => 'Відкрийте екран SOS';

  @override
  String get contactsCallsNote =>
      'Виклики та повідомлення надсилаються лише тоді, коли ви їх торкаєтесь: додаток не сповіщає нікого самостійно.';

  @override
  String get contactsHeader => 'Контактні дані в надзвичайних ситуаціях';

  @override
  String get contactsEmpty =>
      'Без контакту. Додайте контактну особу для зв\'язку у разі потреби.';

  @override
  String get contactsAdd => 'Додати контакт';

  @override
  String contactsCall(String name) {
    return 'Зателефонувати $name';
  }

  @override
  String get contactsCallFailed =>
      'Не вдалося встановити виклик. Перевірте номер.';

  @override
  String contactsEditTooltip(String name) {
    return 'Змінити $name';
  }

  @override
  String contactsDeleteTooltip(String name) {
    return 'Видалити $name';
  }

  @override
  String contactsDeleteTitle(String name) {
    return 'Видалити $name?';
  }

  @override
  String get contactsDeleteMessage =>
      'Контакт більше не відображатиметься на екрані SOS.';

  @override
  String get contactsNew => 'Новий контакт';

  @override
  String get contactsEdit => 'Змінити контакт';

  @override
  String get contactsNameLabel => 'Ім\'я';

  @override
  String get contactsPhoneLabel => 'Телефон';

  @override
  String get contactsRelationLabel => 'Відносини (необов\'язково)';

  @override
  String get contactsRelationHint => 'Напр., сестра, колега, сусід';

  @override
  String get contactsNameRequired => 'Введіть ім\'я';

  @override
  String get contactsPhoneRequired => 'Введіть номер телефону';

  @override
  String get contactsInstructionsHeader =>
      'Інструкції для тих, хто допомагає мені';

  @override
  String get contactsInstructionsIntro =>
      'Показується на екрані SOS та коли свідком використовується додаток. Записуйте лише те, що узгоджено з вашим лікарем.';

  @override
  String get contactsInstructionsHint =>
      'У мене є рецепт екстреної терапії та інформація про її місцезнаходження; кому потрібно повідомити; що допомагає мені після нападу.';

  @override
  String get contactsInstructionsSaved => 'Збережені інструкції.';

  @override
  String get contactsInstructionsSave => 'Зберегти інструкції';

  @override
  String get settingsTitle => 'Налаштування';

  @override
  String get settingsAppearance => 'Зовнішній вигляд';

  @override
  String get settingsThemeSystem => 'Як телефон';

  @override
  String get settingsThemeLight => 'Чіткий';

  @override
  String get settingsThemeDark => 'Темний';

  @override
  String get settingsHighContrast => 'Високий контраст';

  @override
  String get settingsHighContrastSubtitle =>
      'Яскравіші кольори, більш виразні краї.';

  @override
  String settingsTextSize(String percent) {
    return 'Розмір тексту: $percent';
  }

  @override
  String get settingsPreview => 'Попередній перегляд';

  @override
  String get settingsPreviewQuestion => 'Як ви почуваєтесь зараз?';

  @override
  String get settingsPreviewSkip =>
      'Ви завжди можете відповісти \"Я не пам\'ятаю\".';

  @override
  String get settingsReminders => 'Нагадування';

  @override
  String get settingsRemindersIntro =>
      'Сповіщення лише на телефоні. Текст нейтральний: не згадуються назви ліків, а також не використовується слово \"криза\".';

  @override
  String get settingsNotificationsDenied =>
      'Сповіщення не дозволені для Aura. Ви можете увімкнути їх у налаштуваннях телефону, а потім спробувати знову тут.';

  @override
  String get settingsMorningCheckIn => 'Перевірка вранці';

  @override
  String get settingsMorningCheckInSubtitle =>
      'Нагадування, щоб повідомити, як пройшла ніч.';

  @override
  String get settingsCheckInTime => 'Час перевірки';

  @override
  String get settingsMedReminders => 'Нагадування про прийом ліків';

  @override
  String get settingsMedRemindersSubtitle =>
      'За розкладами, зазначеними в розділі \"Ліки\", для ліків, що приймаються.';

  @override
  String get settingsPrivacy => 'Конфіденційність';

  @override
  String get settingsPrivacyLocal =>
      'Щодо щоденника, ліків, записів про прийом ліків та контактів, все зберігається лише на цьому телефоні, у зашифрованому вигляді.';

  @override
  String get settingsPrivacyOffline =>
      'Додаток не використовує інтернет: він не має серверів, облікових записів або статистики використання, і не надсилає ваші дані нікому.';

  @override
  String get settingsPrivacySos =>
      'Кнопка SOS викликає або готує повідомлення для ваших контактів лише тоді, коли ви її натискаєте. Відправка не відбувається автоматично.';

  @override
  String get settingsPrivacyPdf =>
      'Ви, лікар, можете надати цей PDF-файл лікарю, коли і кому забажаєте. Після надання він більше не буде зашифрований: його може прочитати отримувач.';

  @override
  String get settingsLanguage => 'Мова';

  @override
  String get settingsAppLanguage => 'Мова додатку';

  @override
  String get settingsReportLanguage => 'Мова звіту для лікаря';

  @override
  String get settingsReportBengaliUnavailable =>
      'Звіт на бенгальській мові недоступний: виберіть іншу мову для лікаря';

  @override
  String get moreTitle => 'Інше';

  @override
  String get moreMeds => 'Ліки';

  @override
  String get moreMedsSubtitle => 'Терапія, графік прийому ліків та дозування';

  @override
  String get moreContacts => 'Контакти & SOS';

  @override
  String get moreContactsSubtitle =>
      'Як зв\'язатися та інструкції для тих, хто надає вам допомогу';

  @override
  String get moreReport => 'Звіт для лікаря';

  @override
  String get moreReportSubtitle => 'Список подій та PDF для обміну';

  @override
  String get moreSettings => 'Налаштування';

  @override
  String get moreSettingsSubtitle =>
      'Тема, текст, нагадування, конфіденційність';

  @override
  String get reportTitle => 'Звіт для лікаря';

  @override
  String get reportExportTooltip => 'Експорт PDF для лікаря';

  @override
  String get reportNothingToExport => 'Нема чого експортувати на цей період.';

  @override
  String get reportPdfFailed => 'Не вдалося створити PDF. Спробуйте ще раз.';

  @override
  String get reportPeriodLabel => 'Період звіту';

  @override
  String get reportPeriodAll => 'Все';

  @override
  String get reportPdfLanguage => 'PDF-документ для лікаря';

  @override
  String get reportCreatePdf => 'Створити PDF-документ для лікаря';

  @override
  String get reportNoEvents =>
      'Жодного події не було зафіксовано в цей період.';

  @override
  String get reportCareTitle => 'Терапія та прийом ліків';

  @override
  String get reportNoMeds =>
      'Жоден препарат не додано. Ви можете додати їх з розділів \"Інші\" або \"Ліки\".';

  @override
  String reportDose(String dose) {
    return 'Дозування: $dose';
  }

  @override
  String reportTimes(String times) {
    return 'Розклад: $times';
  }

  @override
  String get reportMedActive => 'У терапії.';

  @override
  String get reportMedSuspended => 'Призупинено.';

  @override
  String get reportPatternsTitle => 'Прогрес';

  @override
  String get reportPatternsNotEnough =>
      'Дані ще недостатньо, щоб описати тенденцію за цей період.';

  @override
  String get reportDraft => 'Черновик для завершення';

  @override
  String get reportInsufficient => 'Недостатньо інформації';

  @override
  String get reportFieldSeparator => ':';

  @override
  String get reportFieldReporter => 'Записано';

  @override
  String get reportReporterWitness => 'свидетель';

  @override
  String get reportReporterSelf => 'сама людина';

  @override
  String get reportFieldContext => 'Фактори контексту';

  @override
  String get reportFieldMood => 'Стан настрою';

  @override
  String get reportFieldMeds => 'Ліки';

  @override
  String get reportFieldMissedDoses => 'Дозу не прийнято';

  @override
  String get reportFieldDuration => 'Тривалість';

  @override
  String get reportFieldConfusion => 'Збентеження';

  @override
  String get reportFieldSymptoms => 'Симптоми';

  @override
  String get reportFieldNote => 'Примітка';

  @override
  String get reportDeleteEvent => 'Видалити цей захід';

  @override
  String get reportStatEvents => 'Заходи в цей період';

  @override
  String get reportStatThisMonth => 'Цей місяць';

  @override
  String get reportStatDrafts => 'Необхідно завершити';

  @override
  String reportStatSemantics(String label, String value) {
    return '$label: $value';
  }
}
