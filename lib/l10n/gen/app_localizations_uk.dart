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
      'Сьогодні: записати подію, відмітка дня та ліки';

  @override
  String get shellTabDiary => 'Щоденник';

  @override
  String get shellTabDiaryTooltip => 'Щоденник: усі події в календарі';

  @override
  String get shellTabPatterns => 'Динаміка';

  @override
  String get shellTabPatternsTooltip => 'Динаміка: підсумок ваших даних';

  @override
  String get shellTabMore => 'Інше';

  @override
  String get shellTabMoreTooltip => 'Інше: ліки, контакти, налаштування, звіт';

  @override
  String get sosButtonLabel => 'SOS';

  @override
  String get sosButtonTooltip =>
      'SOS: викликати допомогу або зателефонувати своїм контактам';

  @override
  String get firstAidPersonalTitle => 'Особисті вказівки';

  @override
  String get firstAidDoTitle => 'Що робити';

  @override
  String get firstAidDo1 => 'Залишайтеся з людиною та засічіть час.';

  @override
  String get firstAidDo2 => 'Захистіть голову людини чимось м\'яким.';

  @override
  String get firstAidDo3 =>
      'Приберіть подалі тверді та гострі предмети. Послабте все, що стискає шию.';

  @override
  String get firstAidDo4 =>
      'Поки тривають судоми, не переміщуйте людину, якщо тільки вона не в небезпеці (дорога, вода, вогонь, сходи).';

  @override
  String get firstAidDo5 =>
      'Лише коли судоми припиняться: поверніть людину на бік (стабільне бокове положення).';

  @override
  String get firstAidDo6 =>
      'Залишайтеся поруч, доки людина повністю не прокинеться й не зорієнтується. Говоріть спокійно та перевірте, чи немає травм.';

  @override
  String get firstAidDontTitle => 'Чого не робити';

  @override
  String get firstAidDont1 => 'Не стримуйте рухи людини.';

  @override
  String get firstAidDont2 =>
      'Нічого не кладіть людині до рота: ні пальців, ні предметів, ні води чи їжі. Єдиний виняток: препарат екстреної допомоги, призначений лікарем, якщо його зазначено в особистих вказівках і ви знаєте, як його дати.';

  @override
  String get firstAidDont3 =>
      'Не давайте пити чи їсти, доки людина повністю не прокинеться.';

  @override
  String get firstAidCall112Title => 'Коли телефонувати 112';

  @override
  String get firstAidCall1 => 'Напад триває більше 5 хвилин.';

  @override
  String get firstAidCall2 =>
      'Напади йдуть один за одним, і людина не приходить до тями між ними.';

  @override
  String get firstAidCall3 =>
      'Людина важко дихає або не прокидається після нападу.';

  @override
  String get firstAidCall4 =>
      'Людина травмувалася, напад стався у воді або людина вагітна.';

  @override
  String get firstAidRescuerFallback =>
      'У цієї людини епілепсія. Якщо стався напад: захистіть голову, не стримуйте рухи, нічого не кладіть до рота; коли судоми припиняться, поверніть людину на бік. Зателефонуйте 112, якщо напад триває більше 5 хвилин.';

  @override
  String get sosTitle => 'SOS';

  @override
  String get sosIntro =>
      'Нічого не відбувається автоматично: ви самі обираєте, кому телефонувати.';

  @override
  String get sosCall112 => 'Зателефонувати 112';

  @override
  String get sosCall112Failed =>
      'Не вдається відкрити телефон. Зателефонуйте 112 з іншого телефону.';

  @override
  String get sosRescuerHeading => 'Для того, хто вам допомагає';

  @override
  String get sosRescuerIntro =>
      'Ви можете показати цю сторінку тому, хто поруч із вами.';

  @override
  String get sosNoContactsTitle => 'Немає екстрених контактів';

  @override
  String get sosNoContactsBody =>
      'Додайте людину, якій можна зателефонувати або написати одним дотиком.';

  @override
  String get sosAddContact => 'Додати контакт';

  @override
  String get sosContactsTitle => 'Ваші контакти';

  @override
  String sosContactNameRelation(String name, String relation) {
    return '$name · $relation';
  }

  @override
  String get sosCallContact => 'Зателефонувати';

  @override
  String sosCallContactSemantic(String name) {
    return 'Зателефонувати: $name';
  }

  @override
  String sosCallContactFailed(String name) {
    return 'Не вдається відкрити телефон для контакту $name.';
  }

  @override
  String get sosSms => 'SMS';

  @override
  String sosSmsSemantic(String name) {
    return 'Написати SMS контакту $name: надсилаєте його ви';
  }

  @override
  String sosSmsFailed(String name) {
    return 'Не вдається відкрити повідомлення для контакту $name.';
  }

  @override
  String get sosSmsBody =>
      'Мені потрібна допомога. Можеш зателефонувати мені або приїхати до мене? (повідомлення з Aura)';

  @override
  String get sosGeneralInstructionsTitle => 'Загальні вказівки';

  @override
  String get sosPersonalInstructionsTitle => 'Особисті вказівки';

  @override
  String get sosWriteInstructions => 'Написати свої вказівки';

  @override
  String checkinTitle(String step) {
    return 'Відмітка дня · $step';
  }

  @override
  String checkinProgress(int n, int total) {
    return 'Питання $n з $total';
  }

  @override
  String get checkinStepSleep => 'Сон';

  @override
  String get checkinQuestionSleep => 'Як вам спалося цієї ночі?';

  @override
  String get checkinStepHours => 'Години сну';

  @override
  String get checkinQuestionHours => 'Скільки приблизно годин ви спали?';

  @override
  String get checkinStepCircumstances => 'Обставини';

  @override
  String get checkinQuestionCircumstances =>
      'Чи є що відмітити за сьогодні або вчорашній вечір?';

  @override
  String get checkinStepNote => 'Нотатка';

  @override
  String get checkinQuestionNote => 'Бажаєте додати нотатку?';

  @override
  String get checkinCircumstancesHelper =>
      'Це обставини, про які варто розповісти лікарю, а не обов\'язково причини. Можна також пропустити.';

  @override
  String get checkinSkipHelper => 'Можна також пропустити.';

  @override
  String get checkinSave => 'Зберегти відмітку';

  @override
  String get checkinNext => 'Далі';

  @override
  String get checkinBack => 'Назад';

  @override
  String get checkinSkip => 'Не знаю / пропустити';

  @override
  String get checkinSkipAndSave => 'Пропустити й зберегти';

  @override
  String get checkinSaved => 'Відмітку збережено.';

  @override
  String get checkinQualityTerrible => 'Дуже погано';

  @override
  String get checkinQualityPoor => 'Погано';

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
  String get checkinNoteLabel => 'Нотатка (необов\'язково)';

  @override
  String get checkinDictateHelper =>
      'Можна диктувати за допомогою мікрофона на клавіатурі.';

  @override
  String get homeTitle => 'Aura · Сьогодні';

  @override
  String get homeSeizureButton => 'У мене був напад';

  @override
  String get homeAuraButton => 'У мене була аура';

  @override
  String get homeCaptureHint =>
      'Один дотик записує час. Подробиці можна додати пізніше.';

  @override
  String get homeCaptureSemanticHint =>
      'Одразу записує час і відкриває запитання';

  @override
  String get homeWitnessButton => 'Я зараз бачу напад в іншої людини';

  @override
  String get homeUnreadableData =>
      'Деякі збережені дані не вдалося прочитати, їх збережено окремо.';

  @override
  String get homeUnreadableDismiss => 'Зрозуміло';

  @override
  String homeDraftsTitle(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n записів потрібно завершити',
      many: '$n записів потрібно завершити',
      few: '$n записи потрібно завершити',
      one: '$n запис потрібно завершити',
    );
    return '$_temp0';
  }

  @override
  String get homeDraftsBody =>
      'Коли матимете сили. Навіть сам лише час уже корисний.';

  @override
  String get homeCheckinTodo => 'Відмітка за сьогодні: ще не зроблено';

  @override
  String get homeCheckinDone => 'Відмітка за сьогодні: зроблено';

  @override
  String get homeCheckinPrompt =>
      'Як минула ніч? Одна хвилина, і можна пропустити те, чого не знаєте.';

  @override
  String get homeCheckinStart => 'Зробити відмітку';

  @override
  String get homeCheckinEdit => 'Змінити відмітку';

  @override
  String homeCheckinSleep(String quality) {
    return 'Сон: $quality';
  }

  @override
  String homeCheckinHours(int hours) {
    return 'Години сну: приблизно $hours';
  }

  @override
  String homeCheckinFactors(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Відмічено $n обставин',
      many: 'Відмічено $n обставин',
      few: 'Відмічено $n обставини',
      one: 'Відмічено $n обставину',
    );
    return '$_temp0';
  }

  @override
  String get homeCheckinRecorded => 'Записано.';

  @override
  String get homeDosesTitle => 'Ліки на сьогодні';

  @override
  String get homeDosesNone =>
      'На сьогодні не заплановано жодної дози. За бажання можна внести лікування та час прийому.';

  @override
  String get homeSetTherapy => 'Внести лікування';

  @override
  String get homeDoseSkippedNote =>
      'Така позначка допомагає лікарю коригувати лікування. Щодо надолуження дози запитайте лікаря або фармацевта.';

  @override
  String homeDoseNameWithDose(String medication, String dose) {
    return '$medication · $dose';
  }

  @override
  String homeDoseTimeAndName(String time, String medication) {
    return '$time  $medication';
  }

  @override
  String get homeDoseChange => 'Змінити';

  @override
  String homeDoseChangeSemantic(String medication, String time) {
    return 'Змінити статус: $medication, $time';
  }

  @override
  String get homeRecentTitle => 'Останні події';

  @override
  String get homeRecentEmpty => 'Немає завершених записів.';

  @override
  String get homeOpenDiary => 'Переглянути все в Щоденнику';

  @override
  String homeEventSeizure(String date) {
    return 'Напад · $date';
  }

  @override
  String homeEventSeizureWitness(String date) {
    return 'Напад (записав свідок) · $date';
  }

  @override
  String homeEventAura(String date) {
    return 'Аура · $date';
  }

  @override
  String homeEventAuraWitness(String date) {
    return 'Аура (записав свідок) · $date';
  }

  @override
  String get homeEventDraft => 'Чернетка: торкніться, щоб завершити';

  @override
  String homeEventDetails(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Записано $n подробиць',
      many: 'Записано $n подробиць',
      few: 'Записано $n подробиці',
      one: 'Записано $n подробицю',
    );
    return '$_temp0';
  }

  @override
  String get captureStepFreeTextTitle => 'Своїми словами';

  @override
  String get captureStepFreeTextQuestion =>
      'Опишіть своїми словами, що ви пам\'ятаєте';

  @override
  String get captureStepFreeTextWitnessQuestion =>
      'Опишіть своїми словами, що ви бачили';

  @override
  String get captureStepMoodTitle => 'Настрій';

  @override
  String get captureStepMoodQuestion => 'Як ви почувалися перед цим?';

  @override
  String get captureStepMoodWitnessQuestion => 'Якою була людина перед цим?';

  @override
  String get captureStepMedsTitle => 'Ліки';

  @override
  String get captureStepMedsQuestion =>
      'Чи була за останні дні доза, яку прийнято із запізненням або не прийнято?';

  @override
  String get captureStepMedsWitnessQuestion =>
      'Чи знаєте ви, чи була за останні дні доза, яку прийнято із запізненням або не прийнято?';

  @override
  String get captureStepMissedDosesTitle => 'Неприйняті дози';

  @override
  String get captureStepMissedDosesQuestion =>
      'Скільки приблизно доз не прийнято або прийнято із запізненням?';

  @override
  String get captureStepMissedDosesWitnessQuestion =>
      'Чи знаєте ви, скільки приблизно доз не прийнято або прийнято із запізненням?';

  @override
  String get captureStepContextTitle => 'Що було перед цим';

  @override
  String get captureStepContextQuestion => 'Що було перед цим?';

  @override
  String get captureStepContextWitnessQuestion =>
      'Що було перед цим, наскільки вам відомо?';

  @override
  String get captureStepSensesTitle => 'Перед цим';

  @override
  String get captureStepSensesQuestion =>
      'Чи відчули ви щось незадовго до цього?';

  @override
  String get captureStepSensesWitnessQuestion =>
      'Чи казала людина, що відчула щось незадовго до цього?';

  @override
  String get captureStepAuraTypeTitle => 'Тип аури';

  @override
  String get captureStepAuraTypeQuestion => 'Яку ауру ви відчули?';

  @override
  String get captureStepAuraTypeWitnessQuestion =>
      'Що, за словами людини, вона відчула?';

  @override
  String get captureStepBodyTitle => 'Тіло';

  @override
  String get captureStepBodyQuestion => 'Що відбувалося з тілом?';

  @override
  String get captureStepAwarenessTitle => 'Свідомість';

  @override
  String get captureStepAwarenessQuestion =>
      'Ви були при тямі? Чи усвідомлювали, що відбувається?';

  @override
  String get captureStepAwarenessWitnessQuestion =>
      'Людина була при тямі? Чи відповідала вона?';

  @override
  String get captureStepAfterTitle => 'Після';

  @override
  String get captureStepAfterQuestion => 'Що сталося одразу після цього?';

  @override
  String get captureStepAuraDurationTitle => 'Тривалість';

  @override
  String get captureStepAuraDurationQuestion => 'Скільки приблизно це тривало?';

  @override
  String get captureStepConfusionTitle => 'Сплутаність';

  @override
  String get captureStepConfusionQuestion =>
      'Чи відчували ви сплутаність або що ви не зовсім при тямі?';

  @override
  String get captureStepConfusionWitnessQuestion =>
      'Чи була в людини сплутаність або вона була не зовсім при тямі?';

  @override
  String captureProgress(int n, int total) {
    return 'Питання $n з $total';
  }

  @override
  String get captureFinalSummarySemantic => 'Підсумок наприкінці';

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
  String get captureBack => 'Назад';

  @override
  String get captureSkip => 'Не пам\'ятаю / пропустити';

  @override
  String captureRegisteredAt(String time) {
    return 'Записано о $time';
  }

  @override
  String get captureAlreadySaved => 'Уже збережено. Можна закрити будь-коли.';

  @override
  String get captureChangeTime => 'Це сталося раніше? Змініть час';

  @override
  String captureAnswerQuestions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Відповісти на $count питання',
      many: 'Відповісти на $count питань',
      few: 'Відповісти на $count питання',
      one: 'Відповісти на $count питання',
    );
    return '$_temp0';
  }

  @override
  String get captureEnoughNow => 'Досить';

  @override
  String get capturePauseTitle => 'Поки що досить';

  @override
  String get capturePauseBody =>
      'Якщо згадаєте ще щось, запишіть зараз. Якщо втомилися, відпочиньте: усе збережено.';

  @override
  String get captureWriteNow => 'Написати кілька слів зараз';

  @override
  String get captureMoreQuestions => 'Продовжити з іншими питаннями';

  @override
  String get captureMoreAnswers => 'Інші відповіді';

  @override
  String get captureWhenTitle => 'Коли це сталося?';

  @override
  String captureMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count хвилини тому',
      many: '$count хвилин тому',
      few: '$count хвилини тому',
      one: '$count хвилину тому',
    );
    return '$_temp0';
  }

  @override
  String get captureHourAgo => 'Годину тому';

  @override
  String get captureChooseDateTime => 'Вибрати день і час';

  @override
  String get captureSavedMessage => 'Запис збережено';

  @override
  String get captureNoteLabel => 'Що ви пам\'ятаєте';

  @override
  String get captureWitnessNoteLabel => 'Що ви бачили';

  @override
  String get captureNoteHint =>
      'Напр. «відчувся дивний запах, далі не пам\'ятаю»';

  @override
  String get captureWitnessNoteHint =>
      'Напр. «упав, тіло напружилося, потім посмикування в руках»';

  @override
  String get captureDictateHelper =>
      'Можна диктувати за допомогою мікрофона на клавіатурі.';

  @override
  String get captureSuggestionsTitle => 'Чи впізнаєте ви щось із цього?';

  @override
  String get captureSuggestionsBody =>
      'Підказки з тексту: торкніться, щоб додати. Автоматично вони не вибираються.';

  @override
  String captureSuggestedBy(String words) {
    return 'Підказка за словами «$words»';
  }

  @override
  String captureContextSuggestedBy(String words) {
    return 'Обставина, підказана словами «$words»';
  }

  @override
  String get captureNarrativeCopied =>
      'Розповідь скопійовано до поля «Ваші слова».';

  @override
  String get captureNotEnoughDetails =>
      'Недостатньо подробиць, щоб запропонувати категорію. Ви все одно можете зберегти подію та доповнити її пізніше.';

  @override
  String get captureProposedCategory =>
      'Запропонована категорія (потрібно підтвердити)';

  @override
  String captureConfidence(String level) {
    return 'Впевненість: $level';
  }

  @override
  String get captureToClarify => 'Потрібно уточнити з лікарем';

  @override
  String get captureAlternatives => 'Інші можливі тлумачення';

  @override
  String get captureSaveEvent => 'Зберегти подію';

  @override
  String get captureDeleteSeizure => 'Видалити цей напад';

  @override
  String get captureAuraBanner =>
      'Ауру записано як окремий епізод. Поговоріть із лікарем, якщо вона повториться або зміниться.';

  @override
  String get captureAuraSummaryTitle => 'Підсумок аури';

  @override
  String get captureAuraMood => 'Настрій';

  @override
  String get captureAuraMeds => 'Ліки';

  @override
  String get captureAuraMissedDoses => 'Неприйняті дози';

  @override
  String get captureAuraType => 'Тип аури';

  @override
  String get captureAuraDuration => 'Тривалість';

  @override
  String get captureAuraConfusion => 'Сплутаність';

  @override
  String get captureAuraNoDetails =>
      'Ви не вибрали подробиць. Ви все одно можете зберегти ауру та доповнити її пізніше.';

  @override
  String get captureSaveAura => 'Зберегти ауру';

  @override
  String get captureDeleteAura => 'Видалити цю ауру';

  @override
  String get captureNarrativeTitle => 'Розповідь';

  @override
  String get captureNarrativeBody =>
      'Складено з наданих відповідей, без тлумачень.';

  @override
  String get captureNarrativeCopy =>
      'Скопіювати до поля «Ваші слова», щоб виправити';

  @override
  String get captureNarrativeAlreadyCopied =>
      'Уже скопійовано до поля «Ваші слова»';

  @override
  String get captureRecordedByWitness => 'Записав свідок';

  @override
  String captureTimedDuration(String duration) {
    return 'Тривалість за секундоміром: $duration';
  }

  @override
  String get captureSeenTitle => 'Що було видно';

  @override
  String get captureDescribedTitle => 'Що ви описали';

  @override
  String get captureNothingSelected => 'Нічого не вибрано.';

  @override
  String get captureWitnessWords => 'Слова свідка';

  @override
  String get captureYourWords => 'Ваші слова';

  @override
  String get captureContextTitle =>
      'Обставини перед цим (не обов\'язково причини)';

  @override
  String get captureBackToEdit => 'Повернутися до редагування';

  @override
  String get captureHelperFreeText =>
      'Напишіть або надиктуйте те, що пам\'ятаєте, навіть уривками. Якщо не пам\'ятаєте, можна запитати того, хто був поруч, або пропустити: далі будуть навідні запитання.';

  @override
  String get captureHelperFreeTextWitness =>
      'Напишіть або надиктуйте те, що ви бачили, у тому порядку, як це відбувалося. За бажання пропустіть: далі будуть навідні запитання.';

  @override
  String get captureHelperContext =>
      'Це обставини, про які варто розповісти лікарю, а не обов\'язково причини.';

  @override
  String get captureHelperMeds => 'Це контекст для лікаря, а не доказ причини.';

  @override
  String get captureHelperMissedDoses =>
      'Не надолужуйте дози без вказівки лікаря або фармацевта.';

  @override
  String get captureHelperWitnessHearsay =>
      'Лише якщо людина сама сказала вам про це або ви це помітили. Інакше пропустіть: людина зможе додати це пізніше.';

  @override
  String get captureHelperWitness =>
      'Торкніться того, що ви бачили. Якщо не знаєте, пропустіть.';

  @override
  String get captureHelperSelf =>
      'Торкніться всього, що впізнаєте. Можна також пропустити.';

  @override
  String captureDurationSeconds(int s) {
    return '$s с';
  }

  @override
  String captureDurationMinutesSeconds(int m, int s) {
    return '$m хв $s с';
  }

  @override
  String get witnessTitle => 'Я зараз бачу напад в іншої людини';

  @override
  String get witnessOverThreshold =>
      'Минуло більше 5 хвилин. Зателефонуйте 112 зараз.';

  @override
  String get witnessStartedEarlier => 'Почався раніше: +30 секунд';

  @override
  String get witnessStop => 'Напад закінчився: зупинити';

  @override
  String get witnessExitTitle => 'Бажаєте вийти?';

  @override
  String get witnessExitBody =>
      'Секундомір ще працює. Ви можете зупинити його й записати напад або вийти, нічого не записуючи.';

  @override
  String get witnessExitContinue => 'Продовжити';

  @override
  String get witnessExitDiscard => 'Вийти без запису';

  @override
  String get witnessExitStop => 'Зупинити й записати';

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
      'Секундомір запустився, коли ви відкрили цю сторінку.';

  @override
  String get witnessCall112 => 'Зателефонувати 112';

  @override
  String get witnessCall112Failed =>
      'Не вдається відкрити телефон. Зателефонуйте 112 з іншого телефону.';

  @override
  String witnessCallContact(String name) {
    return 'Зателефонувати: $name';
  }

  @override
  String witnessCallContactRelation(String name, String relation) {
    return 'Зателефонувати: $name ($relation)';
  }

  @override
  String witnessCallContactFailed(String name) {
    return 'Не вдається відкрити телефон для контакту $name. Зателефонуйте з іншого телефону.';
  }

  @override
  String get commonCancel => 'Скасувати';

  @override
  String get commonDelete => 'Видалити';

  @override
  String get commonSave => 'Зберегти';

  @override
  String get commonOk => 'OK';

  @override
  String commonMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months місяців',
      many: '$months місяців',
      few: '$months місяці',
      one: '$months місяць',
    );
    return '$_temp0';
  }

  @override
  String get commonDeleteEventTitle => 'Видалити цю подію?';

  @override
  String get commonDeleteEventMessage =>
      'Подію буде вилучено зі щоденника та зі звіту. Цю дію не можна скасувати.';

  @override
  String get commonMachineTranslationWarning =>
      'Автоматичний переклад, ще не перевірений носієм мови. У разі сумніву чинною є італійська версія.';

  @override
  String get calendarTitle => 'Щоденник';

  @override
  String get calendarGoToday => 'Перейти до сьогодні';

  @override
  String get calendarOpenReport => 'Список і PDF-звіт для лікаря';

  @override
  String get calendarMonthFormat => 'Місяць';

  @override
  String get calendarNoEventsDay => 'Цього дня не записано жодного епізоду.';

  @override
  String get calendarLegendSeizure => 'Напад';

  @override
  String get calendarLegendAura => 'Аура';

  @override
  String get calendarLegendCheckIn => 'Відмітку зроблено';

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
  String get calendarCheckInTitle => 'Відмітка дня';

  @override
  String get calendarCheckInNoDetails => 'Зроблено, без подробиць.';

  @override
  String get calendarSleepQuality0 => 'Сон: дуже погано.';

  @override
  String get calendarSleepQuality1 => 'Сон: погано.';

  @override
  String get calendarSleepQuality2 => 'Сон: так собі.';

  @override
  String get calendarSleepQuality3 => 'Сон: добре.';

  @override
  String get calendarSleepQuality4 => 'Сон: чудово.';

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
    return 'Нотатка: $note';
  }

  @override
  String get calendarAuraDraft => 'Аура, яку потрібно завершити.';

  @override
  String get calendarAuraRecorded => 'Ауру записано.';

  @override
  String calendarProposal(String label) {
    return 'Пропозиція, яку потрібно підтвердити з лікарем: $label.';
  }

  @override
  String get calendarSeizureDraft =>
      'Напад, запис про який потрібно завершити.';

  @override
  String get calendarRecordedBySelf => 'Записано вами.';

  @override
  String calendarSeizureAt(String time) {
    return 'Напад о $time';
  }

  @override
  String calendarAuraAt(String time) {
    return 'Аура о $time';
  }

  @override
  String get calendarDeleteEpisode => 'Видалити цей епізод';

  @override
  String get patternsTitle => 'Динаміка';

  @override
  String get patternsPeriodLabel => 'Показаний період';

  @override
  String get patternsEmptyTitle => 'Потрібно ще кілька записів';

  @override
  String get patternsEmptyBody =>
      'Щоб показати динаміку, потрібно більше епізодів і кілька ранкових відміток за цей період. Продовжуйте вести щоденник, коли матимете сили: кожен запис допомагає в розмові з лікарем.';

  @override
  String patternsSoFar(int seizures, int auras) {
    return 'Наразі за цей період. Напади: $seizures. Аури: $auras.';
  }

  @override
  String get patternsChartMonthTitle => 'Напади й аури за місяцями';

  @override
  String get patternsChartMonthSummary => 'Напади й аури за місяцями.';

  @override
  String get patternsChartDayPartTitle => 'Час доби';

  @override
  String get patternsChartDayPartSummary => 'Епізоди за часом доби.';

  @override
  String get patternsChartWeekdayTitle => 'День тижня';

  @override
  String get patternsChartWeekdaySummary => 'Епізоди за днями тижня.';

  @override
  String patternsChartItem(String label, int seizures, int auras) {
    return '$label. Напади: $seizures. Аури: $auras.';
  }

  @override
  String get patternsLegendSeizures => 'Напади (суцільний стовпчик)';

  @override
  String get patternsLegendAuras => 'Аури (смугастий стовпчик)';

  @override
  String get patternsFactorsTitle => 'Фактори відмітки в дні з епізодами';

  @override
  String get patternsTherapyTitle => 'Лікування';

  @override
  String get patternsStatSeizures => 'Напади';

  @override
  String patternsStatSeizuresSemantics(int count) {
    return 'Напади за період: $count.';
  }

  @override
  String get patternsStatAuras => 'Аури';

  @override
  String patternsStatAurasSemantics(int count) {
    return 'Аури за період: $count.';
  }

  @override
  String get patternsMedianLabel => 'Медіанний інтервал між нападами (без аур)';

  @override
  String get patternsMedianNone =>
      'Медіанний інтервал між нападами: неможливо обчислити, потрібно щонайменше два напади.';

  @override
  String patternsMedianSemantics(String interval) {
    return 'Медіанний інтервал між нападами, без аур: $interval.';
  }

  @override
  String get medsTitle => 'Ліки';

  @override
  String get medsAdd => 'Додати ліки';

  @override
  String get medsIntro =>
      'Цей список потрібен для нагадувань і для звіту. Не змінюйте дози чи час прийому, не поговоривши з лікарем.';

  @override
  String get medsTherapyHeader => 'Лікування';

  @override
  String get medsEmpty =>
      'Ліків ще не внесено. Торкніться «Додати ліки», щоб почати.';

  @override
  String medsHistoryHeader(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Останні $days днів',
      many: 'Останні $days днів',
      few: 'Останні $days дні',
      one: 'Останній $days день',
    );
    return '$_temp0';
  }

  @override
  String get medsHistoryIntro =>
      'Торкніться дня, щоб переглянути або виправити прийоми. Позначення неприйнятих доз також допомагає лікарю коригувати лікування.';

  @override
  String get medsNoLogs => 'Ще не записано жодного прийому.';

  @override
  String medsDose(String dose) {
    return 'Доза: $dose';
  }

  @override
  String get medsNoTimes => 'Час прийому не вказано.';

  @override
  String medsTimes(String times) {
    return 'Час прийому: $times';
  }

  @override
  String get medsStatusActive => 'Приймається';

  @override
  String get medsStatusSuspended => 'Призупинено';

  @override
  String medsEditTooltip(String name) {
    return 'Змінити: $name';
  }

  @override
  String medsDeleteTooltip(String name) {
    return 'Видалити: $name';
  }

  @override
  String medsDeleteTitle(String name) {
    return 'Видалити $name?';
  }

  @override
  String get medsDeleteMessage =>
      'Препарат буде вилучено з лікування та нагадувань. Уже записані прийоми залишаться в історії під його назвою. Якщо ви хочете лише призупинити його на певний час, вимкніть «Активний».';

  @override
  String get medsSwitchActive => 'Активний';

  @override
  String get medsActiveSubtitle =>
      'Надходять нагадування, препарат показано в дозах на сьогодні.';

  @override
  String get medsSuspendedSubtitle =>
      'Жодних нагадувань, доки ви не ввімкнете його знову.';

  @override
  String medsSummaryTaken(int count) {
    return 'Прийнято: $count.';
  }

  @override
  String medsSummaryLate(int count) {
    return 'Із запізненням: $count.';
  }

  @override
  String medsSummarySkipped(int count) {
    return 'Не прийнято: $count.';
  }

  @override
  String medsSummaryOpen(int count) {
    return 'Потрібно позначити: $count.';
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
  String get medsDoseScheduled => 'Заплановано';

  @override
  String get medsDoseNotIndicated => 'Ще не позначено';

  @override
  String get medsTimePickerHelp => 'Час прийому дози';

  @override
  String get medsNameRequired => 'Напишіть назву препарату';

  @override
  String get medsNew => 'Новий препарат';

  @override
  String get medsEdit => 'Змінити препарат';

  @override
  String get medsNameLabel => 'Назва препарату';

  @override
  String get medsDoseLabel => 'Доза (так, як ви її записуєте)';

  @override
  String get medsDoseHint => 'Напр. 500 мг, 1 таблетка';

  @override
  String get medsTimesHeader => 'Час прийому';

  @override
  String get medsNoTimesEditor =>
      'Час не вказано. Без часу прийому нагадування не надходять.';

  @override
  String medsChangeTime(String time) {
    return 'Змінити час $time';
  }

  @override
  String medsRemoveTime(String time) {
    return 'Прибрати час $time';
  }

  @override
  String get medsAddTime => 'Додати час';

  @override
  String get medsActiveNow => 'Приймається зараз';

  @override
  String get medsActiveNowSubtitle =>
      'Вимкніть, щоб позначити як призупинений.';

  @override
  String get contactsTitle => 'Контакти та SOS';

  @override
  String get contactsOpenSos => 'Відкрити екран SOS';

  @override
  String get contactsCallsNote =>
      'Дзвінки та повідомлення починаються лише тоді, коли ви самі їх торкаєтеся: застосунок нікого не сповіщає самостійно.';

  @override
  String get contactsHeader => 'Екстрені контакти';

  @override
  String get contactsEmpty =>
      'Немає контактів. Додайте людину, якій можна зателефонувати в разі потреби.';

  @override
  String get contactsAdd => 'Додати контакт';

  @override
  String contactsCall(String name) {
    return 'Зателефонувати: $name';
  }

  @override
  String get contactsCallFailed =>
      'Не вдалося почати дзвінок. Перевірте номер.';

  @override
  String contactsEditTooltip(String name) {
    return 'Змінити: $name';
  }

  @override
  String contactsDeleteTooltip(String name) {
    return 'Видалити: $name';
  }

  @override
  String contactsDeleteTitle(String name) {
    return 'Видалити $name?';
  }

  @override
  String get contactsDeleteMessage =>
      'Контакт більше не з\'являтиметься на екрані SOS.';

  @override
  String get contactsNew => 'Новий контакт';

  @override
  String get contactsEdit => 'Змінити контакт';

  @override
  String get contactsNameLabel => 'Ім\'я';

  @override
  String get contactsPhoneLabel => 'Телефон';

  @override
  String get contactsRelationLabel => 'Ким вам доводиться (необов\'язково)';

  @override
  String get contactsRelationHint => 'Напр. сестра, колега, сусід';

  @override
  String get contactsNameRequired => 'Напишіть ім\'я';

  @override
  String get contactsPhoneRequired => 'Напишіть номер телефону';

  @override
  String get contactsInstructionsHeader =>
      'Вказівки для того, хто мені допомагає';

  @override
  String get contactsInstructionsIntro =>
      'Їх показано на екрані SOS і тоді, коли застосунком користується свідок. Пишіть лише те, що узгоджено з вашим лікарем.';

  @override
  String get contactsInstructionsHint =>
      'Напр.: мені призначено екстрене лікування і де воно лежить; кого сповістити; що мені допомагає, коли я приходжу до тями.';

  @override
  String get contactsInstructionsSaved => 'Вказівки збережено.';

  @override
  String get contactsInstructionsSave => 'Зберегти вказівки';

  @override
  String get settingsTitle => 'Налаштування';

  @override
  String get settingsAppearance => 'Вигляд';

  @override
  String get settingsThemeSystem => 'Як на телефоні';

  @override
  String get settingsThemeLight => 'Світлий';

  @override
  String get settingsThemeDark => 'Темний';

  @override
  String get settingsHighContrast => 'Високий контраст';

  @override
  String get settingsHighContrastSubtitle => 'Чіткіші кольори, помітніші межі.';

  @override
  String settingsTextSize(String percent) {
    return 'Розмір тексту: $percent';
  }

  @override
  String get settingsPreview => 'Попередній перегляд';

  @override
  String get settingsPreviewQuestion => 'Як ви почуваєтеся зараз?';

  @override
  String get settingsPreviewSkip =>
      'Ви завжди можете відповісти «Не пам\'ятаю».';

  @override
  String get settingsReminders => 'Нагадування';

  @override
  String get settingsRemindersIntro =>
      'Сповіщення лише на телефоні. Текст нейтральний: у ньому немає ні назв ліків, ні слова «напад».';

  @override
  String get settingsNotificationsDenied =>
      'Сповіщення для Aura не дозволено. Ви можете ввімкнути їх у налаштуваннях телефону, а потім спробувати тут ще раз.';

  @override
  String get settingsMorningCheckIn => 'Ранкова відмітка';

  @override
  String get settingsMorningCheckInSubtitle =>
      'Нагадування розповісти, як минула ніч.';

  @override
  String get settingsCheckInTime => 'Час відмітки';

  @override
  String get settingsMedReminders => 'Нагадування про ліки';

  @override
  String get settingsMedRemindersSubtitle =>
      'У час, указаний у розділі «Ліки», для препаратів, які ви приймаєте.';

  @override
  String get settingsPrivacy => 'Конфіденційність';

  @override
  String get settingsPrivacyLocal =>
      'Щоденник, ліки, відмітки та контакти залишаються лише на цьому телефоні й зберігаються в зашифрованому вигляді.';

  @override
  String get settingsPrivacyOffline =>
      'Застосунок не користується інтернетом: у нього немає ні серверів, ні облікових записів, ні статистики використання, і він нікому не надсилає ваші дані.';

  @override
  String get settingsPrivacySos =>
      'Кнопка SOS телефонує вашим контактам або готує для них повідомлення лише тоді, коли ви її торкаєтеся. Нічого не надсилається автоматично.';

  @override
  String get settingsPrivacyPdf =>
      'PDF для лікаря ви надсилаєте самі, коли і кому захочете. Після надсилання він більше не зашифрований: отримувач може його прочитати.';

  @override
  String get settingsLanguage => 'Мова';

  @override
  String get settingsAppLanguage => 'Мова застосунку';

  @override
  String get settingsReportLanguage => 'Мова звіту для лікаря';

  @override
  String get moreTitle => 'Інше';

  @override
  String get moreMeds => 'Ліки';

  @override
  String get moreMedsSubtitle => 'Лікування, час прийому та прийняті дози';

  @override
  String get moreContacts => 'Контакти та SOS';

  @override
  String get moreContactsSubtitle =>
      'Кому телефонувати та вказівки для того, хто вам допомагає';

  @override
  String get moreReport => 'Звіт для лікаря';

  @override
  String get moreReportSubtitle => 'Список подій і PDF, яким можна поділитися';

  @override
  String get moreSettings => 'Налаштування';

  @override
  String get moreSettingsSubtitle =>
      'Тема, текст, нагадування, конфіденційність';

  @override
  String get reportTitle => 'Звіт для лікаря';

  @override
  String get reportExportTooltip => 'Експортувати PDF для лікаря';

  @override
  String get reportNothingToExport => 'За цей період немає чого експортувати.';

  @override
  String get reportPdfFailed => 'Не вдалося створити PDF. Спробуйте ще раз.';

  @override
  String get reportPeriodLabel => 'Період звіту';

  @override
  String get reportPeriodAll => 'Увесь';

  @override
  String get reportPdfLanguage => 'Мова PDF для лікаря';

  @override
  String get reportCreatePdf => 'Створити PDF для лікаря';

  @override
  String get reportNoEvents => 'За цей період не записано жодної події.';

  @override
  String get reportCareTitle => 'Лікування та прийоми ліків';

  @override
  String get reportNoMeds =>
      'Ліків ще не внесено. Їх можна додати в розділі «Інше», «Ліки».';

  @override
  String reportDose(String dose) {
    return 'Доза: $dose';
  }

  @override
  String reportTimes(String times) {
    return 'Час прийому: $times';
  }

  @override
  String get reportMedActive => 'Приймається.';

  @override
  String get reportMedSuspended => 'Призупинено.';

  @override
  String get reportPatternsTitle => 'Динаміка';

  @override
  String get reportPatternsNotEnough =>
      'Поки недостатньо даних, щоб описати динаміку за цей період.';

  @override
  String get reportDraft => 'Чернетка, яку потрібно завершити';

  @override
  String get reportInsufficient => 'Недостатньо подробиць';

  @override
  String get reportFieldSeparator => ': ';

  @override
  String get reportFieldReporter => 'Хто записав';

  @override
  String get reportReporterWitness => 'свідок';

  @override
  String get reportReporterSelf => 'сама людина';

  @override
  String get reportFieldContext => 'Фактори контексту';

  @override
  String get reportFieldMood => 'Настрій';

  @override
  String get reportFieldMeds => 'Ліки';

  @override
  String get reportFieldMissedDoses => 'Неприйняті дози';

  @override
  String get reportFieldDuration => 'Тривалість';

  @override
  String get reportFieldConfusion => 'Сплутаність';

  @override
  String get reportFieldSymptoms => 'Симптоми';

  @override
  String get reportFieldNote => 'Нотатка';

  @override
  String get reportDeleteEvent => 'Видалити цю подію';

  @override
  String get reportStatEvents => 'Події за період';

  @override
  String get reportStatThisMonth => 'Цього місяця';

  @override
  String get reportStatDrafts => 'Потрібно завершити';

  @override
  String reportStatSemantics(String label, String value) {
    return '$label: $value';
  }
}
