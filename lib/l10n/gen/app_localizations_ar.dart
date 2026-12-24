// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get shellTabToday => 'اليوم';

  @override
  String get shellTabTodayTooltip =>
      'اليوم: تسجيل حدث، والتسجيل اليومي، والأدوية';

  @override
  String get shellTabDiary => 'المذكرات';

  @override
  String get shellTabDiaryTooltip => 'المذكرات: كل الأحداث في التقويم';

  @override
  String get shellTabPatterns => 'المسار';

  @override
  String get shellTabPatternsTooltip => 'المسار: ملخص بياناتك';

  @override
  String get shellTabMore => 'المزيد';

  @override
  String get shellTabMoreTooltip =>
      'المزيد: الأدوية وجهات الاتصال والإعدادات والتقرير';

  @override
  String get sosButtonLabel => 'طوارئ';

  @override
  String get sosButtonTooltip => 'طوارئ: اطلب المساعدة أو اتصل بجهات اتصالك';

  @override
  String get firstAidPersonalTitle => 'تعليمات شخصية';

  @override
  String get firstAidDoTitle => 'ما يجب فعله';

  @override
  String get firstAidDo1 => 'ابقَ مع الشخص وانظر إلى الساعة.';

  @override
  String get firstAidDo2 => 'احمِ رأس الشخص بشيء ليّن.';

  @override
  String get firstAidDo3 =>
      'أبعِد الأشياء الصلبة أو الحادة. أرخِ كل ما يضغط على الرقبة.';

  @override
  String get firstAidDo4 =>
      'أثناء التشنجات لا تنقل الشخص من مكانه، إلا إذا كان في خطر (طريق، ماء، نار، سلالم).';

  @override
  String get firstAidDo5 =>
      'فقط عندما تتوقف التشنجات: اقلب الشخص على جنبه (وضعية الإفاقة الجانبية).';

  @override
  String get firstAidDo6 =>
      'ابقَ معه حتى يستيقظ ويعرف أين هو. تحدث إليه بهدوء وتحقق مما إذا كان قد أُصيب بجروح.';

  @override
  String get firstAidDontTitle => 'ما يجب عدم فعله';

  @override
  String get firstAidDont1 => 'لا تحاول منع حركات الشخص.';

  @override
  String get firstAidDont2 =>
      'لا تضع أي شيء في فم الشخص: لا أصابع ولا أشياء ولا ماء ولا طعام. الاستثناء الوحيد: دواء الطوارئ الذي وصفه الطبيب، إذا كان مكتوباً في التعليمات الشخصية وكنت تعرف كيفية إعطائه.';

  @override
  String get firstAidDont3 =>
      'لا تعطِ الشخص شراباً أو طعاماً حتى يستيقظ تماماً.';

  @override
  String get firstAidCall112Title => 'متى تتصل بالرقم 112';

  @override
  String get firstAidCall1 => 'استمرت النوبة أكثر من 5 دقائق.';

  @override
  String get firstAidCall2 => 'تتابعت النوبات دون أن يستعيد الشخص وعيه بينها.';

  @override
  String get firstAidCall3 => 'يتنفس الشخص بصعوبة أو لا يستيقظ بعد النوبة.';

  @override
  String get firstAidCall4 =>
      'أُصيب الشخص بجروح، أو حدثت النوبة في الماء، أو كانت المصابة حاملاً.';

  @override
  String get firstAidRescuerFallback =>
      'هذا الشخص مصاب بالصرع. إذا حدثت له نوبة: احمِ رأسه، ولا تحاول منع حركاته، ولا تضع أي شيء في فمه؛ وعندما تتوقف التشنجات، اقلبه على جنبه. اتصل بالرقم 112 إذا استمرت النوبة أكثر من 5 دقائق.';

  @override
  String get sosTitle => 'طوارئ';

  @override
  String get sosIntro => 'لا يتم أي اتصال تلقائياً: أنت من يختار بمن يتصل.';

  @override
  String get sosCall112 => 'اتصل بالرقم 112';

  @override
  String get sosCall112Failed =>
      'تعذّر فتح تطبيق الهاتف. اتصل بالرقم 112 من هاتف آخر.';

  @override
  String get sosRescuerHeading => 'لمن يساعدك';

  @override
  String get sosRescuerIntro => 'يمكنك عرض هذه الصفحة على من هو معك.';

  @override
  String get sosNoContactsTitle => 'لا توجد جهات اتصال للطوارئ';

  @override
  String get sosNoContactsBody =>
      'أضف شخصاً يمكنك الاتصال به أو إخطاره بلمسة واحدة.';

  @override
  String get sosAddContact => 'إضافة جهة اتصال';

  @override
  String get sosContactsTitle => 'جهات اتصالك';

  @override
  String sosContactNameRelation(String name, String relation) {
    return '$name · $relation';
  }

  @override
  String get sosCallContact => 'اتصال';

  @override
  String sosCallContactSemantic(String name) {
    return 'الاتصال بـ $name';
  }

  @override
  String sosCallContactFailed(String name) {
    return 'تعذّر فتح تطبيق الهاتف للاتصال بـ $name.';
  }

  @override
  String get sosSms => 'رسالة SMS';

  @override
  String sosSmsSemantic(String name) {
    return 'اكتب رسالة SMS إلى $name: أنت من يرسلها';
  }

  @override
  String sosSmsFailed(String name) {
    return 'تعذّر فتح تطبيق الرسائل لمراسلة $name.';
  }

  @override
  String get sosSmsBody =>
      'أحتاج إلى المساعدة. هل يمكنك الاتصال بي أو المجيء إليّ؟ (رسالة من Aura)';

  @override
  String get sosGeneralInstructionsTitle => 'تعليمات عامة';

  @override
  String get sosPersonalInstructionsTitle => 'تعليمات شخصية';

  @override
  String get sosWriteInstructions => 'اكتب تعليماتك';

  @override
  String checkinTitle(String step) {
    return 'التسجيل اليومي · $step';
  }

  @override
  String checkinProgress(int n, int total) {
    return 'السؤال $n من $total';
  }

  @override
  String get checkinStepSleep => 'النوم';

  @override
  String get checkinQuestionSleep => 'كيف كان نومك الليلة الماضية؟';

  @override
  String get checkinStepHours => 'ساعات النوم';

  @override
  String get checkinQuestionHours => 'كم ساعة نمت تقريباً؟';

  @override
  String get checkinStepCircumstances => 'الظروف';

  @override
  String get checkinQuestionCircumstances =>
      'هل هناك ما تريد تدوينه عن اليوم أو مساء أمس؟';

  @override
  String get checkinStepNote => 'ملاحظة';

  @override
  String get checkinQuestionNote => 'هل تريد إضافة ملاحظة؟';

  @override
  String get checkinCircumstancesHelper =>
      'هذه ظروف تُذكر للطبيب، وليست بالضرورة أسباباً. يمكنك أيضاً التخطي.';

  @override
  String get checkinSkipHelper => 'يمكنك أيضاً التخطي.';

  @override
  String get checkinSave => 'حفظ التسجيل اليومي';

  @override
  String get checkinNext => 'التالي';

  @override
  String get checkinBack => 'رجوع';

  @override
  String get checkinSkip => 'لا أعرف / تخطٍّ';

  @override
  String get checkinSkipAndSave => 'تخطٍّ وحفظ';

  @override
  String get checkinSaved => 'تم حفظ التسجيل اليومي.';

  @override
  String get checkinQualityTerrible => 'سيئ جداً';

  @override
  String get checkinQualityPoor => 'سيئ';

  @override
  String get checkinQualitySoSo => 'متوسط';

  @override
  String get checkinQualityGood => 'جيد';

  @override
  String get checkinQualityExcellent => 'ممتاز';

  @override
  String get checkinHoursFourOrLess => '4 أو أقل';

  @override
  String get checkinHoursTenOrMore => '10 أو أكثر';

  @override
  String get checkinNoteLabel => 'ملاحظة (اختيارية)';

  @override
  String get checkinDictateHelper =>
      'يمكنك الإملاء باستخدام ميكروفون لوحة المفاتيح.';

  @override
  String get homeTitle => 'Aura · اليوم';

  @override
  String get homeSeizureButton => 'حدثت لي نوبة';

  @override
  String get homeAuraButton => 'حدثت لي أورة';

  @override
  String get homeCaptureHint =>
      'لمسة واحدة تسجّل الوقت. يمكنك إضافة التفاصيل لاحقاً.';

  @override
  String get homeCaptureSemanticHint => 'يسجّل الوقت فوراً ويفتح الأسئلة';

  @override
  String get homeWitnessButton => 'أشاهد الآن نوبة لدى شخص آخر';

  @override
  String get homeUnreadableData =>
      'تعذّرت قراءة بعض البيانات المحفوظة، وتم الاحتفاظ بها على حدة.';

  @override
  String get homeUnreadableDismiss => 'حسناً';

  @override
  String homeDraftsTitle(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n تسجيل بحاجة إلى إكمال',
      many: '$n تسجيلاً بحاجة إلى إكمال',
      few: '$n تسجيلات بحاجة إلى إكمال',
      two: 'تسجيلان بحاجة إلى إكمال',
      one: 'تسجيل واحد بحاجة إلى إكمال',
      zero: '$n تسجيل بحاجة إلى إكمال',
    );
    return '$_temp0';
  }

  @override
  String get homeDraftsBody =>
      'عندما تشعر بأنك قادر على ذلك. حتى الوقت وحده مفيد.';

  @override
  String get homeCheckinTodo => 'التسجيل اليومي: لم يتم بعد';

  @override
  String get homeCheckinDone => 'التسجيل اليومي: تم';

  @override
  String get homeCheckinPrompt =>
      'كيف كانت الليلة؟ دقيقة واحدة، ويمكنك تخطي ما لا تعرفه.';

  @override
  String get homeCheckinStart => 'ابدأ التسجيل اليومي';

  @override
  String get homeCheckinEdit => 'تعديل التسجيل اليومي';

  @override
  String homeCheckinSleep(String quality) {
    return 'النوم: $quality';
  }

  @override
  String homeCheckinHours(int hours) {
    return 'ساعات النوم: نحو $hours';
  }

  @override
  String homeCheckinFactors(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'تم تدوين $n ظرف',
      many: 'تم تدوين $n ظرفاً',
      few: 'تم تدوين $n ظروف',
      two: 'تم تدوين ظرفين',
      one: 'تم تدوين ظرف واحد',
      zero: 'تم تدوين $n ظرف',
    );
    return '$_temp0';
  }

  @override
  String get homeCheckinRecorded => 'تم التسجيل.';

  @override
  String get homeDosesTitle => 'أدوية اليوم';

  @override
  String get homeDosesNone =>
      'لا توجد جرعات مقررة اليوم. يمكنك إن أردت إدخال العلاج ومواعيده.';

  @override
  String get homeSetTherapy => 'إدخال العلاج';

  @override
  String get homeDoseSkippedNote =>
      'تدوين ذلك يساعد الطبيب على ضبط العلاج. لتعويض جرعة، اسأل الطبيب أو الصيدلي.';

  @override
  String homeDoseNameWithDose(String medication, String dose) {
    return '$medication · $dose';
  }

  @override
  String homeDoseTimeAndName(String time, String medication) {
    return '$time  $medication';
  }

  @override
  String get homeDoseChange => 'تغيير';

  @override
  String homeDoseChangeSemantic(String medication, String time) {
    return 'تغيير حالة $medication في موعد $time';
  }

  @override
  String get homeRecentTitle => 'آخر الأحداث';

  @override
  String get homeRecentEmpty => 'لا توجد أحداث مكتملة.';

  @override
  String get homeOpenDiary => 'عرض الكل في المذكرات';

  @override
  String homeEventSeizure(String date) {
    return 'نوبة · $date';
  }

  @override
  String homeEventSeizureWitness(String date) {
    return 'نوبة (سجّلها شاهد) · $date';
  }

  @override
  String homeEventAura(String date) {
    return 'أورة · $date';
  }

  @override
  String homeEventAuraWitness(String date) {
    return 'أورة (سجّلها شاهد) · $date';
  }

  @override
  String get homeEventDraft => 'مسودة: المس لإكمالها';

  @override
  String homeEventDetails(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'تم تسجيل $n تفصيل',
      many: 'تم تسجيل $n تفصيلاً',
      few: 'تم تسجيل $n تفاصيل',
      two: 'تم تسجيل تفصيلين',
      one: 'تم تسجيل تفصيل واحد',
      zero: 'تم تسجيل $n تفصيل',
    );
    return '$_temp0';
  }

  @override
  String get captureStepFreeTextTitle => 'بكلماتك';

  @override
  String get captureStepFreeTextQuestion => 'صف بكلماتك ما تتذكره';

  @override
  String get captureStepFreeTextWitnessQuestion => 'صف بكلماتك ما رأيته';

  @override
  String get captureStepMoodTitle => 'الحالة المزاجية';

  @override
  String get captureStepMoodQuestion => 'كيف كنت تشعر قبل ذلك؟';

  @override
  String get captureStepMoodWitnessQuestion => 'كيف كان الشخص قبل ذلك؟';

  @override
  String get captureStepMedsTitle => 'الأدوية';

  @override
  String get captureStepMedsQuestion =>
      'هل كانت هناك في الأيام الأخيرة جرعة أُخذت متأخرة أو لم تُؤخذ؟';

  @override
  String get captureStepMedsWitnessQuestion =>
      'هل تعرف إن كانت هناك في الأيام الأخيرة جرعة أُخذت متأخرة أو لم تُؤخذ؟';

  @override
  String get captureStepMissedDosesTitle => 'جرعات لم تُؤخذ';

  @override
  String get captureStepMissedDosesQuestion =>
      'كم جرعة تقريباً لم تُؤخذ أو أُخذت متأخرة؟';

  @override
  String get captureStepMissedDosesWitnessQuestion =>
      'هل تعرف كم جرعة تقريباً لم تُؤخذ أو أُخذت متأخرة؟';

  @override
  String get captureStepContextTitle => 'ما كان قبل ذلك';

  @override
  String get captureStepContextQuestion => 'ماذا كان قبل ذلك؟';

  @override
  String get captureStepContextWitnessQuestion =>
      'ماذا كان قبل ذلك، بحسب ما تعرف؟';

  @override
  String get captureStepSensesTitle => 'قبل ذلك';

  @override
  String get captureStepSensesQuestion => 'هل أحسست بشيء قبل ذلك بقليل؟';

  @override
  String get captureStepSensesWitnessQuestion =>
      'هل قال الشخص إنه أحس بشيء قبل ذلك بقليل؟';

  @override
  String get captureStepAuraTypeTitle => 'نوع الأورة';

  @override
  String get captureStepAuraTypeQuestion => 'ما نوع الأورة التي أحسست بها؟';

  @override
  String get captureStepAuraTypeWitnessQuestion => 'ماذا قال الشخص إنه أحس به؟';

  @override
  String get captureStepBodyTitle => 'الجسم';

  @override
  String get captureStepBodyQuestion => 'ماذا حدث للجسم؟';

  @override
  String get captureStepAwarenessTitle => 'الوعي بما يحدث';

  @override
  String get captureStepAwarenessQuestion =>
      'هل كنت حاضر الذهن؟ هل كنت تدرك ما يحدث؟';

  @override
  String get captureStepAwarenessWitnessQuestion =>
      'هل كان الشخص حاضر الذهن؟ هل كان يستجيب؟';

  @override
  String get captureStepAfterTitle => 'بعد ذلك';

  @override
  String get captureStepAfterQuestion => 'ماذا حدث بعد ذلك مباشرة؟';

  @override
  String get captureStepAuraDurationTitle => 'المدة';

  @override
  String get captureStepAuraDurationQuestion => 'كم استمرت تقريباً؟';

  @override
  String get captureStepConfusionTitle => 'التشوّش';

  @override
  String get captureStepConfusionQuestion =>
      'هل شعرت بالتشوّش أو بأنك لست حاضر الذهن تماماً؟';

  @override
  String get captureStepConfusionWitnessQuestion =>
      'هل كان الشخص مشوّشاً أو غير حاضر الذهن تماماً؟';

  @override
  String captureProgress(int n, int total) {
    return 'السؤال $n من $total';
  }

  @override
  String get captureFinalSummarySemantic => 'الملخص النهائي';

  @override
  String get captureReviewTitle => 'الاقتراح';

  @override
  String get captureAuraReviewTitle => 'الملخص';

  @override
  String get captureSeeProposal => 'عرض الاقتراح';

  @override
  String get captureSeeSummary => 'عرض الملخص';

  @override
  String get captureNext => 'التالي';

  @override
  String get captureBack => 'رجوع';

  @override
  String get captureSkip => 'لا أتذكر / تخطٍّ';

  @override
  String captureRegisteredAt(String time) {
    return 'تم التسجيل في $time';
  }

  @override
  String get captureAlreadySaved => 'تم الحفظ. يمكنك الإغلاق متى شئت.';

  @override
  String get captureChangeTime => 'هل حدث ذلك قبل هذا الوقت؟ غيّر الوقت';

  @override
  String captureAnswerQuestions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'أجب عن $count سؤالاً',
      few: 'أجب عن $count أسئلة',
      two: 'أجب عن سؤالين ($count)',
      one: 'أجب عن سؤال واحد ($count)',
    );
    return '$_temp0';
  }

  @override
  String get captureEnoughNow => 'يكفي الآن';

  @override
  String get capturePauseTitle => 'هذا يكفي الآن';

  @override
  String get capturePauseBody =>
      'إذا تذكرت شيئاً آخر، فاكتبه الآن. وإذا شعرت بالتعب، فاسترح: كل شيء محفوظ.';

  @override
  String get captureWriteNow => 'اكتب بضع كلمات الآن';

  @override
  String get captureMoreQuestions => 'المتابعة مع أسئلة أخرى';

  @override
  String get captureMoreAnswers => 'إجابات أخرى';

  @override
  String get captureWhenTitle => 'متى حدث ذلك؟';

  @override
  String captureMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'قبل $count دقيقة',
      few: 'قبل $count دقائق',
      two: 'قبل دقيقتين ($count)',
      one: 'قبل دقيقة واحدة ($count)',
    );
    return '$_temp0';
  }

  @override
  String get captureHourAgo => 'قبل ساعة';

  @override
  String get captureChooseDateTime => 'اختيار اليوم والوقت';

  @override
  String get captureSavedMessage => 'تم حفظ التسجيل';

  @override
  String get captureNoteLabel => 'ما تتذكره';

  @override
  String get captureWitnessNoteLabel => 'ما رأيته';

  @override
  String get captureNoteHint => 'مثال: \"شممتُ رائحة غريبة، ثم لا أتذكر\"';

  @override
  String get captureWitnessNoteHint =>
      'مثال: \"سقط، وتصلَّب جسمه، ثم هزّات في الذراعين\"';

  @override
  String get captureDictateHelper =>
      'يمكنك الإملاء باستخدام ميكروفون لوحة المفاتيح.';

  @override
  String get captureSuggestionsTitle => 'هل تتعرف على شيء من هذا؟';

  @override
  String get captureSuggestionsBody =>
      'اقتراحات من النص: المسها لإضافتها. لا يتم اختيارها تلقائياً.';

  @override
  String captureSuggestedBy(String words) {
    return 'مقترح بناءً على الكلمات \"$words\"';
  }

  @override
  String captureContextSuggestedBy(String words) {
    return 'ظرف مقترح بناءً على الكلمات \"$words\"';
  }

  @override
  String get captureNarrativeCopied => 'تم نسخ الرواية إلى \"كلماتك\".';

  @override
  String get captureNotEnoughDetails =>
      'لا توجد تفاصيل كافية لاقتراح فئة. يمكنك مع ذلك حفظ الحدث وإكماله لاحقاً.';

  @override
  String get captureProposedCategory => 'الفئة المقترحة (يجب تأكيدها)';

  @override
  String captureConfidence(String level) {
    return 'درجة الثقة: $level';
  }

  @override
  String get captureToClarify => 'يحتاج إلى توضيح مع الطبيب';

  @override
  String get captureAlternatives => 'تفسيرات أخرى ممكنة';

  @override
  String get captureSaveEvent => 'حفظ الحدث';

  @override
  String get captureDeleteSeizure => 'حذف هذه النوبة';

  @override
  String get captureAuraBanner =>
      'سُجّلت الأورة كحدث مستقل. تحدث مع الطبيب إذا تكررت أو تغيرت.';

  @override
  String get captureAuraSummaryTitle => 'ملخص الأورة';

  @override
  String get captureAuraMood => 'المزاج';

  @override
  String get captureAuraMeds => 'الأدوية';

  @override
  String get captureAuraMissedDoses => 'جرعات لم تُؤخذ';

  @override
  String get captureAuraType => 'نوع الأورة';

  @override
  String get captureAuraDuration => 'المدة';

  @override
  String get captureAuraConfusion => 'التشوّش';

  @override
  String get captureAuraNoDetails =>
      'لم تختر أي تفاصيل. يمكنك مع ذلك حفظ الأورة وإكمالها لاحقاً.';

  @override
  String get captureSaveAura => 'حفظ الأورة';

  @override
  String get captureDeleteAura => 'حذف هذه الأورة';

  @override
  String get captureNarrativeTitle => 'الرواية';

  @override
  String get captureNarrativeBody => 'مركّبة من الإجابات المعطاة، دون تفسيرها.';

  @override
  String get captureNarrativeCopy => 'انسخها إلى \"كلماتك\" لتصحيحها';

  @override
  String get captureNarrativeAlreadyCopied => 'تم نسخها مسبقاً إلى \"كلماتك\"';

  @override
  String get captureRecordedByWitness => 'سجّلها شاهد';

  @override
  String captureTimedDuration(String duration) {
    return 'المدة المقيسة: $duration';
  }

  @override
  String get captureSeenTitle => 'ما تمت مشاهدته';

  @override
  String get captureDescribedTitle => 'ما وصفته';

  @override
  String get captureNothingSelected => 'لم يتم اختيار شيء.';

  @override
  String get captureWitnessWords => 'كلمات الشاهد';

  @override
  String get captureYourWords => 'كلماتك';

  @override
  String get captureContextTitle => 'الظروف قبل ذلك (ليست بالضرورة أسباباً)';

  @override
  String get captureBackToEdit => 'العودة إلى التعديل';

  @override
  String get captureHelperFreeText =>
      'اكتب أو أملِ ما تتذكره، ولو كان متقطعاً. إذا كنت لا تتذكر، يمكنك سؤال من كان معك، أو التخطي: سأرشدك ببعض الأسئلة.';

  @override
  String get captureHelperFreeTextWitness =>
      'اكتب أو أملِ ما رأيته، بالترتيب الذي حدث به. يمكنك التخطي إن أردت: سأرشدك ببعض الأسئلة.';

  @override
  String get captureHelperContext =>
      'هذه ظروف تُذكر للطبيب، وليست بالضرورة أسباباً.';

  @override
  String get captureHelperMeds =>
      'هذه معلومة تساعد الطبيب على فهم السياق، وليست دليلاً على السبب.';

  @override
  String get captureHelperMissedDoses =>
      'لا تعوّض الجرعات دون توجيه من الطبيب أو الصيدلي.';

  @override
  String get captureHelperWitnessHearsay =>
      'فقط إذا أخبرك الشخص بذلك أو لاحظته بنفسك. وإلا فتخطَّ السؤال: يمكن للشخص إضافته لاحقاً.';

  @override
  String get captureHelperWitness =>
      'المس ما رأيته. إذا كنت لا تعرف، فتخطَّ السؤال.';

  @override
  String get captureHelperSelf => 'المس كل ما تتعرف عليه. يمكنك أيضاً التخطي.';

  @override
  String captureDurationSeconds(int s) {
    return '$s ث';
  }

  @override
  String captureDurationMinutesSeconds(int m, int s) {
    return '$m د $s ث';
  }

  @override
  String get witnessTitle => 'أشاهد الآن نوبة لدى شخص آخر';

  @override
  String get witnessOverThreshold =>
      'مرّت أكثر من 5 دقائق. اتصل بالرقم 112 الآن.';

  @override
  String get witnessStartedEarlier => 'بدأت قبل ذلك: +30 ثانية';

  @override
  String get witnessStop => 'انتهت النوبة: إيقاف';

  @override
  String get witnessExitTitle => 'هل تريد الخروج؟';

  @override
  String get witnessExitBody =>
      'لا يزال المؤقّت يعمل. يمكنك إيقافه وتسجيل النوبة، أو الخروج دون تسجيل أي شيء.';

  @override
  String get witnessExitContinue => 'متابعة';

  @override
  String get witnessExitDiscard => 'خروج دون تسجيل';

  @override
  String get witnessExitStop => 'إيقاف وتسجيل';

  @override
  String get witnessDuration => 'المدة';

  @override
  String witnessDurationSemantic(String duration) {
    return 'المدة: $duration';
  }

  @override
  String get witnessOverFiveMinutes => 'أكثر من 5 دقائق';

  @override
  String get witnessTimerStarted => 'بدأ المؤقّت عندما فتحت هذه الصفحة.';

  @override
  String get witnessCall112 => 'اتصل بالرقم 112';

  @override
  String get witnessCall112Failed =>
      'تعذّر فتح تطبيق الهاتف. اتصل بالرقم 112 من هاتف آخر.';

  @override
  String witnessCallContact(String name) {
    return 'الاتصال بـ $name';
  }

  @override
  String witnessCallContactRelation(String name, String relation) {
    return 'الاتصال بـ $name ($relation)';
  }

  @override
  String witnessCallContactFailed(String name) {
    return 'تعذّر فتح تطبيق الهاتف للاتصال بـ $name. اتصل من هاتف آخر.';
  }

  @override
  String get commonCancel => 'إلغاء';

  @override
  String get commonDelete => 'حذف';

  @override
  String get commonSave => 'حفظ';

  @override
  String get commonOk => 'موافق';

  @override
  String commonMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months شهر',
      many: '$months شهراً',
      few: '$months أشهر',
      two: 'شهران',
      one: 'شهر واحد',
      zero: '$months شهر',
    );
    return '$_temp0';
  }

  @override
  String get commonDeleteEventTitle => 'هل تريد حذف هذا الحدث؟';

  @override
  String get commonDeleteEventMessage =>
      'سيُزال الحدث من المذكرات ومن التقرير. لا يمكن التراجع عن هذا الإجراء.';

  @override
  String get commonMachineTranslationWarning =>
      'ترجمة آلية لم يراجعها بعد متحدث أصلي باللغة. في حال الشك، تُعتمد النسخة الإيطالية.';

  @override
  String get calendarTitle => 'المذكرات';

  @override
  String get calendarGoToday => 'الانتقال إلى اليوم';

  @override
  String get calendarOpenReport => 'القائمة وتقرير PDF للطبيب';

  @override
  String get calendarMonthFormat => 'شهر';

  @override
  String get calendarNoEventsDay =>
      'لا توجد نوبات أو أورات مسجلة في هذا اليوم.';

  @override
  String get calendarLegendSeizure => 'نوبة';

  @override
  String get calendarLegendAura => 'أورة';

  @override
  String get calendarLegendCheckIn => 'تم التسجيل اليومي';

  @override
  String calendarDayHeader(String date, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$date: عدد النوبات والأورات $count.',
      zero: '$date: لا توجد نوبات أو أورات.',
    );
    return '$_temp0';
  }

  @override
  String get calendarCheckInTitle => 'التسجيل اليومي لهذا اليوم';

  @override
  String get calendarCheckInNoDetails => 'تم، دون تفاصيل.';

  @override
  String get calendarSleepQuality0 => 'النوم: سيئ جداً.';

  @override
  String get calendarSleepQuality1 => 'النوم: سيئ.';

  @override
  String get calendarSleepQuality2 => 'النوم: متوسط.';

  @override
  String get calendarSleepQuality3 => 'النوم: جيد.';

  @override
  String get calendarSleepQuality4 => 'النوم: ممتاز.';

  @override
  String calendarSleepHours(String hours) {
    return 'ساعات النوم: $hours.';
  }

  @override
  String calendarFactors(String factors) {
    return 'العوامل: $factors.';
  }

  @override
  String calendarNote(String note) {
    return 'ملاحظة: $note';
  }

  @override
  String get calendarAuraDraft => 'أورة بحاجة إلى إكمال.';

  @override
  String get calendarAuraRecorded => 'أورة مسجلة.';

  @override
  String calendarProposal(String label) {
    return 'اقتراح يجب تأكيده مع الطبيب: $label.';
  }

  @override
  String get calendarSeizureDraft => 'نوبة بحاجة إلى إكمال.';

  @override
  String get calendarRecordedBySelf => 'سجّلتها أنت.';

  @override
  String calendarSeizureAt(String time) {
    return 'نوبة الساعة $time';
  }

  @override
  String calendarAuraAt(String time) {
    return 'أورة الساعة $time';
  }

  @override
  String get calendarDeleteEpisode => 'حذف هذا الحدث';

  @override
  String get patternsTitle => 'المسار';

  @override
  String get patternsPeriodLabel => 'الفترة المعروضة';

  @override
  String get patternsEmptyTitle => 'لا تزال هناك حاجة إلى بعض التسجيلات';

  @override
  String get patternsEmptyBody =>
      'لعرض المسار، يلزم المزيد من النوبات أو الأورات المسجلة وبعض التسجيلات الصباحية في هذه الفترة. واصل استخدام المذكرات عندما تشعر بأنك قادر على ذلك: كل معلومة تفيد في الحديث مع الطبيب.';

  @override
  String patternsSoFar(int seizures, int auras) {
    return 'حتى الآن في هذه الفترة. النوبات: $seizures. الأورات: $auras.';
  }

  @override
  String get patternsChartMonthTitle => 'النوبات والأورات حسب الشهر';

  @override
  String get patternsChartMonthSummary => 'النوبات والأورات حسب الشهر.';

  @override
  String get patternsChartDayPartTitle => 'فترة اليوم';

  @override
  String get patternsChartDayPartSummary => 'النوبات والأورات حسب فترة اليوم.';

  @override
  String get patternsChartWeekdayTitle => 'يوم الأسبوع';

  @override
  String get patternsChartWeekdaySummary => 'النوبات والأورات حسب يوم الأسبوع.';

  @override
  String patternsChartItem(String label, int seizures, int auras) {
    return '$label. النوبات: $seizures. الأورات: $auras.';
  }

  @override
  String get patternsLegendSeizures => 'النوبات (عمود ممتلئ)';

  @override
  String get patternsLegendAuras => 'الأورات (عمود مخطط)';

  @override
  String get patternsFactorsTitle =>
      'عوامل التسجيل اليومي في الأيام التي فيها نوبات أو أورات';

  @override
  String get patternsTherapyTitle => 'العلاج';

  @override
  String get patternsStatSeizures => 'النوبات';

  @override
  String patternsStatSeizuresSemantics(int count) {
    return 'النوبات في الفترة: $count.';
  }

  @override
  String get patternsStatAuras => 'الأورات';

  @override
  String patternsStatAurasSemantics(int count) {
    return 'الأورات في الفترة: $count.';
  }

  @override
  String get patternsMedianLabel => 'الفاصل الوسيط بين النوبات (دون الأورات)';

  @override
  String get patternsMedianNone =>
      'الفاصل الوسيط بين النوبات: لا يمكن حسابه، تلزم نوبتان على الأقل.';

  @override
  String patternsMedianSemantics(String interval) {
    return 'الفاصل الوسيط بين النوبات، دون الأورات: $interval.';
  }

  @override
  String get medsTitle => 'الأدوية';

  @override
  String get medsAdd => 'إضافة دواء';

  @override
  String get medsIntro =>
      'هذه القائمة مخصصة للتذكيرات وللتقرير. لا تغيّر جرعات العلاج أو مواعيده دون التحدث مع الطبيب.';

  @override
  String get medsTherapyHeader => 'العلاج';

  @override
  String get medsEmpty => 'لم يُدخَل أي دواء. المس \"إضافة دواء\" للبدء.';

  @override
  String medsHistoryHeader(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'آخر $days يوم',
      many: 'آخر $days يوماً',
      few: 'آخر $days أيام',
      two: 'آخر يومين',
      one: 'آخر يوم',
      zero: 'آخر $days يوم',
    );
    return '$_temp0';
  }

  @override
  String get medsHistoryIntro =>
      'المس يوماً لعرض الجرعات المسجلة أو تصحيحها. تدوين الجرعات التي لم تُؤخذ أيضاً يساعد الطبيب على ضبط العلاج.';

  @override
  String get medsNoLogs => 'لا توجد جرعات مسجلة بعد.';

  @override
  String medsDose(String dose) {
    return 'الجرعة: $dose';
  }

  @override
  String get medsNoTimes => 'لم تُحدَّد أي مواعيد.';

  @override
  String medsTimes(String times) {
    return 'أوقات الجرعات: $times';
  }

  @override
  String get medsStatusActive => 'قيد الاستعمال';

  @override
  String get medsStatusSuspended => 'موقوف';

  @override
  String medsEditTooltip(String name) {
    return 'تعديل $name';
  }

  @override
  String medsDeleteTooltip(String name) {
    return 'حذف $name';
  }

  @override
  String medsDeleteTitle(String name) {
    return 'هل تريد حذف $name؟';
  }

  @override
  String get medsDeleteMessage =>
      'سيُزال الدواء من العلاج ومن التذكيرات. تبقى الجرعات المسجلة سابقاً في السجل باسمه. إذا أردت فقط إيقافه لفترة، فأطفئ \"نشط\".';

  @override
  String get medsSwitchActive => 'نشط';

  @override
  String get medsActiveSubtitle => 'تصل تذكيراته ويظهر ضمن جرعات اليوم.';

  @override
  String get medsSuspendedSubtitle => 'لا تذكيرات حتى تعيد تفعيله.';

  @override
  String medsSummaryTaken(int count) {
    return 'أُخذت: $count.';
  }

  @override
  String medsSummaryLate(int count) {
    return 'متأخرة: $count.';
  }

  @override
  String medsSummarySkipped(int count) {
    return 'لم تُؤخذ: $count.';
  }

  @override
  String medsSummaryOpen(int count) {
    return 'بحاجة إلى تدوين: $count.';
  }

  @override
  String get medsToday => 'اليوم';

  @override
  String medsDoseLine(String time, String name) {
    return '$time، $name';
  }

  @override
  String medsDoseSheetTitle(String name, String time) {
    return '$name، $time';
  }

  @override
  String get medsDoseScheduled => 'مقررة';

  @override
  String get medsDoseNotIndicated => 'لم تُدوَّن بعد';

  @override
  String get medsTimePickerHelp => 'موعد الجرعة';

  @override
  String get medsNameRequired => 'اكتب اسم الدواء';

  @override
  String get medsNew => 'دواء جديد';

  @override
  String get medsEdit => 'تعديل الدواء';

  @override
  String get medsNameLabel => 'اسم الدواء';

  @override
  String get medsDoseLabel => 'الجرعة (كما تكتبها أنت)';

  @override
  String get medsDoseHint => 'مثال: 500 ملغ، 1 قرص';

  @override
  String get medsTimesHeader => 'أوقات الجرعات';

  @override
  String get medsNoTimesEditor => 'لا توجد مواعيد. بدون مواعيد لا تصل تذكيرات.';

  @override
  String medsChangeTime(String time) {
    return 'تغيير الموعد $time';
  }

  @override
  String medsRemoveTime(String time) {
    return 'إزالة الموعد $time';
  }

  @override
  String get medsAddTime => 'إضافة موعد';

  @override
  String get medsActiveNow => 'قيد الاستعمال حالياً';

  @override
  String get medsActiveNowSubtitle => 'أطفئه لتدوينه كدواء موقوف.';

  @override
  String get contactsTitle => 'جهات الاتصال والطوارئ';

  @override
  String get contactsOpenSos => 'فتح شاشة الطوارئ';

  @override
  String get contactsCallsNote =>
      'لا تبدأ المكالمات والرسائل إلا عندما تلمسها أنت: التطبيق لا يُخطر أحداً من تلقاء نفسه.';

  @override
  String get contactsHeader => 'جهات اتصال الطوارئ';

  @override
  String get contactsEmpty =>
      'لا توجد جهات اتصال. أضف شخصاً للاتصال به عند الحاجة.';

  @override
  String get contactsAdd => 'إضافة جهة اتصال';

  @override
  String contactsCall(String name) {
    return 'الاتصال بـ $name';
  }

  @override
  String get contactsCallFailed => 'تعذّر بدء المكالمة. تحقق من الرقم.';

  @override
  String contactsEditTooltip(String name) {
    return 'تعديل $name';
  }

  @override
  String contactsDeleteTooltip(String name) {
    return 'حذف $name';
  }

  @override
  String contactsDeleteTitle(String name) {
    return 'هل تريد حذف $name؟';
  }

  @override
  String get contactsDeleteMessage =>
      'لن تظهر جهة الاتصال بعد الآن في شاشة الطوارئ.';

  @override
  String get contactsNew => 'جهة اتصال جديدة';

  @override
  String get contactsEdit => 'تعديل جهة الاتصال';

  @override
  String get contactsNameLabel => 'الاسم';

  @override
  String get contactsPhoneLabel => 'الهاتف';

  @override
  String get contactsRelationLabel => 'صلته بك (اختياري)';

  @override
  String get contactsRelationHint => 'مثال: أخت، زميل، جار';

  @override
  String get contactsNameRequired => 'اكتب اسماً';

  @override
  String get contactsPhoneRequired => 'اكتب رقم هاتف';

  @override
  String get contactsInstructionsHeader => 'تعليمات لمن يساعدني';

  @override
  String get contactsInstructionsIntro =>
      'تظهر في شاشة الطوارئ وعندما يستخدم شاهد التطبيق. اكتب فقط ما اتفقت عليه مع طبيبك.';

  @override
  String get contactsInstructionsHint =>
      'مثال: لديّ علاج طوارئ موصوف ومكان وجوده؛ من يجب إخطاره؛ ما يساعدني عندما أستعيد وعيي.';

  @override
  String get contactsInstructionsSaved => 'تم حفظ التعليمات.';

  @override
  String get contactsInstructionsSave => 'حفظ التعليمات';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get settingsAppearance => 'المظهر';

  @override
  String get settingsThemeSystem => 'مثل الهاتف';

  @override
  String get settingsThemeLight => 'فاتح';

  @override
  String get settingsThemeDark => 'داكن';

  @override
  String get settingsHighContrast => 'تباين عالٍ';

  @override
  String get settingsHighContrastSubtitle => 'ألوان أوضح وحدود أبرز.';

  @override
  String settingsTextSize(String percent) {
    return 'حجم النص: $percent';
  }

  @override
  String get settingsPreview => 'معاينة';

  @override
  String get settingsPreviewQuestion => 'كيف تشعر الآن؟';

  @override
  String get settingsPreviewSkip => 'يمكنك دائماً الإجابة بـ \"لا أتذكر\".';

  @override
  String get settingsReminders => 'التذكيرات';

  @override
  String get settingsRemindersIntro =>
      'إشعارات على الهاتف فقط. النص محايد: لا تظهر فيه أسماء الأدوية ولا كلمة \"نوبة\".';

  @override
  String get settingsNotificationsDenied =>
      'الإشعارات غير مسموح بها لتطبيق Aura. يمكنك تفعيلها من إعدادات الهاتف ثم المحاولة هنا مرة أخرى.';

  @override
  String get settingsMorningCheckIn => 'التسجيل الصباحي';

  @override
  String get settingsMorningCheckInSubtitle => 'تذكير لتدوين كيف كانت الليلة.';

  @override
  String get settingsCheckInTime => 'موعد التسجيل الصباحي';

  @override
  String get settingsMedReminders => 'تذكيرات الأدوية';

  @override
  String get settingsMedRemindersSubtitle =>
      'في أوقات الجرعات المدخلة في \"الأدوية\"، للأدوية قيد الاستعمال.';

  @override
  String get settingsPrivacy => 'الخصوصية';

  @override
  String get settingsPrivacyLocal =>
      'تبقى المذكرات والأدوية والتسجيلات اليومية وجهات الاتصال على هذا الهاتف فقط، محفوظة بشكل مشفّر.';

  @override
  String get settingsPrivacyOffline =>
      'التطبيق لا يستخدم الإنترنت: ليس له خوادم ولا حسابات ولا إحصاءات استخدام، ولا يرسل بياناتك إلى أحد.';

  @override
  String get settingsPrivacySos =>
      'زر الطوارئ يتصل بجهات اتصالك أو يحضّر رسالة لها فقط عندما تلمسه أنت. لا يوجد أي إرسال تلقائي.';

  @override
  String get settingsPrivacyPdf =>
      'ملف PDF المخصص للطبيب تشاركه أنت، متى شئت ومع من تشاء. بعد مشاركته لا يعود مشفّراً: يمكن لمن يستلمه قراءته.';

  @override
  String get settingsLanguage => 'اللغة';

  @override
  String get settingsAppLanguage => 'لغة التطبيق';

  @override
  String get settingsReportLanguage => 'لغة التقرير المخصص للطبيب';

  @override
  String get moreTitle => 'المزيد';

  @override
  String get moreMeds => 'الأدوية';

  @override
  String get moreMedsSubtitle => 'العلاج والمواعيد والجرعات';

  @override
  String get moreContacts => 'جهات الاتصال والطوارئ';

  @override
  String get moreContactsSubtitle => 'بمن تتصل وتعليمات لمن يساعدك';

  @override
  String get moreReport => 'تقرير للطبيب';

  @override
  String get moreReportSubtitle => 'قائمة الأحداث وملف PDF للمشاركة';

  @override
  String get moreSettings => 'الإعدادات';

  @override
  String get moreSettingsSubtitle => 'المظهر والنص والتذكيرات والخصوصية';

  @override
  String get reportTitle => 'تقرير للطبيب';

  @override
  String get reportExportTooltip => 'تصدير ملف PDF للطبيب';

  @override
  String get reportNothingToExport => 'لا يوجد ما يمكن تصديره في هذه الفترة.';

  @override
  String get reportPdfFailed => 'تعذّر إنشاء ملف PDF. حاول مرة أخرى.';

  @override
  String get reportPeriodLabel => 'فترة التقرير';

  @override
  String get reportPeriodAll => 'الكل';

  @override
  String get reportPdfLanguage => 'لغة ملف PDF المخصص للطبيب';

  @override
  String get reportCreatePdf => 'إنشاء ملف PDF للطبيب';

  @override
  String get reportNoEvents => 'لا توجد أحداث مسجلة في هذه الفترة.';

  @override
  String get reportCareTitle => 'العلاج والجرعات';

  @override
  String get reportNoMeds =>
      'لم يُدخَل أي دواء. يمكنك إضافة الأدوية من \"المزيد\"، ثم \"الأدوية\".';

  @override
  String reportDose(String dose) {
    return 'الجرعة: $dose';
  }

  @override
  String reportTimes(String times) {
    return 'أوقات الجرعات: $times';
  }

  @override
  String get reportMedActive => 'قيد الاستعمال.';

  @override
  String get reportMedSuspended => 'موقوف.';

  @override
  String get reportPatternsTitle => 'المسار';

  @override
  String get reportPatternsNotEnough =>
      'البيانات غير كافية بعد لوصف مسار في هذه الفترة.';

  @override
  String get reportDraft => 'مسودة بحاجة إلى إكمال';

  @override
  String get reportInsufficient => 'تفاصيل غير كافية';

  @override
  String get reportFieldSeparator => ': ';

  @override
  String get reportFieldReporter => 'سجّلها';

  @override
  String get reportReporterWitness => 'شاهد';

  @override
  String get reportReporterSelf => 'الشخص نفسه';

  @override
  String get reportFieldContext => 'عوامل السياق';

  @override
  String get reportFieldMood => 'الحالة المزاجية';

  @override
  String get reportFieldMeds => 'الأدوية';

  @override
  String get reportFieldMissedDoses => 'جرعات لم تُؤخذ';

  @override
  String get reportFieldDuration => 'المدة';

  @override
  String get reportFieldConfusion => 'التشوّش';

  @override
  String get reportFieldSymptoms => 'الأعراض';

  @override
  String get reportFieldNote => 'ملاحظة';

  @override
  String get reportDeleteEvent => 'حذف هذا الحدث';

  @override
  String get reportStatEvents => 'الأحداث في الفترة';

  @override
  String get reportStatThisMonth => 'هذا الشهر';

  @override
  String get reportStatDrafts => 'بحاجة إلى إكمال';

  @override
  String reportStatSemantics(String label, String value) {
    return '$label: $value';
  }
}
