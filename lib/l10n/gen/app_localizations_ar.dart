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
  String get shellTabTodayTooltip => 'اليوم: تسجيل حدث، تسجيل الدخول، والأدوية';

  @override
  String get shellTabDiary => 'دفتر يوميات';

  @override
  String get shellTabDiaryTooltip => 'دفتر يوميات: جميع الأحداث في التقويم';

  @override
  String get shellTabPatterns => 'التقدم';

  @override
  String get shellTabPatternsTooltip => 'التقدم: ملخص لبياناتك';

  @override
  String get shellTabMore => 'آخر';

  @override
  String get shellTabMoreTooltip =>
      'آخر: الأدوية، جهات الاتصال، الإعدادات، التقارير';

  @override
  String get sosButtonLabel => 'حالة الطوارئ';

  @override
  String get sosButtonTooltip =>
      'حالة الطوارئ: اتصل بالمساعدة أو جهات الاتصال الخاصة بك';

  @override
  String get firstAidPersonalTitle => 'تعليمات شخصية';

  @override
  String get firstAidDoTitle => 'ما يجب فعله';

  @override
  String get firstAidDo1 => 'ابق مع الشخص وتحقق من الوقت.';

  @override
  String get firstAidDo2 => 'ضع شيئًا ناعمًا لحماية الرأس.';

  @override
  String get firstAidDo3 =>
      'تجنب الأشياء الصلبة أو الحادة. قم بتخفيف أي شيء يضغط على الرقبة.';

  @override
  String get firstAidDo4 =>
      'أثناء النوبات، لا تحرّكه، إلا إذا كان في خطر (شارع، ماء، نار، سلالم).';

  @override
  String get firstAidDo5 =>
      'عندما تنتهي النوبات: ضعها على جانبها (وضعية جانبية آمنة).';

  @override
  String get firstAidDo6 =>
      'ابق معها حتى تستيقظ وتعود إلى وعيها. تحدث معها بهدوء وتحقق من وجود أي إصابات.';

  @override
  String get firstAidDontTitle => 'ما يجب فعله';

  @override
  String get firstAidDont1 => 'لا تقيد الحركة.';

  @override
  String get firstAidDont2 =>
      'لا تأكل أو تشرب أي شيء: ولا تضع أي شيء في فمك، ولا ماء أو طعام. الاستثناء الوحيد: الدواء الطارئ الموصوف من الطبيب، إذا كان مذكورًا في قائمة الأدوية الشخصية، وكنت تعرف كيفية استخدامه.';

  @override
  String get firstAidDont3 =>
      'لا تعطها أي شيء ليشرب أو يأكل حتى تستعيد وعيها بالكامل.';

  @override
  String get firstAidCall112Title => 'متى يجب الاتصال بالرقم 112';

  @override
  String get firstAidCall1 => 'النوبة تستمر لأكثر من 5 دقائق.';

  @override
  String get firstAidCall2 => 'تتوالى النوبات دون أن يتم التعافي بينها.';

  @override
  String get firstAidCall3 => 'صعوبة التنفس أو عدم الاستيقاظ بعد النوبة.';

  @override
  String get firstAidCall4 =>
      'تعرضت للإصابة، أو حدثت النوبة في الماء، أو كانت المرأة حاملة.';

  @override
  String get firstAidRescuerFallback =>
      'الشخص مصاب بالصرع. إذا تعرض لحالة: حافظ على رأسها، لا تحاول إمساكها، لا تضع أي شيء في فمها؛ عندما تنتهي النوبة، قم بقلبها على جانبها. اتصل بالرقم 112 إذا استمرت النوبة لأكثر من 5 دقائق.';

  @override
  String get sosTitle => 'حالة الطوارئ';

  @override
  String get sosIntro => 'لا تترك نفسك بمفردك: اختر أنت من تريد الاتصال به.';

  @override
  String get sosCall112 => 'اتصل بالرقم 112';

  @override
  String get sosCall112Failed =>
      'لا يمكنني فتح الهاتف. اتصل بالرقم 112 من هاتف آخر.';

  @override
  String get sosRescuerHeading => 'لمن ستطلب المساعدة';

  @override
  String get sosRescuerIntro => 'يمكنك عرض هذه الصفحة لشخص معك.';

  @override
  String get sosNoContactsTitle => 'لا يوجد جهة اتصال للطوارئ';

  @override
  String get sosNoContactsBody => 'أضف شخصًا للاتصال به أو إعلامه بنقرة واحدة.';

  @override
  String get sosAddContact => 'أضف جهة اتصال';

  @override
  String get sosContactsTitle => 'جهات الاتصال الخاصة بك';

  @override
  String sosContactNameRelation(String name, String relation) {
    return '$name · $relation';
  }

  @override
  String get sosCallContact => 'اتصل';

  @override
  String sosCallContactSemantic(String name) {
    return 'اتصل $name';
  }

  @override
  String sosCallContactFailed(String name) {
    return 'لا أستطيع فتح الهاتف لـ $name.';
  }

  @override
  String get sosSms => 'رسالة نصية';

  @override
  String sosSmsSemantic(String name) {
    return 'اكتب رسالة نصية لـ $name: أنت من يرسلها';
  }

  @override
  String sosSmsFailed(String name) {
    return 'لا أستطيع فتح الرسائل لـ $name.';
  }

  @override
  String get sosSmsBody =>
      'أحتاج إلى مساعدة. هل يمكنك الاتصال بي أو التواصل معي؟ (رسالة من أورا)';

  @override
  String get sosGeneralInstructionsTitle => 'تعليمات عامة';

  @override
  String get sosPersonalInstructionsTitle => 'تعليمات شخصية';

  @override
  String get sosWriteInstructions => 'اكتب تعليماتك';

  @override
  String checkinTitle(String step) {
    return 'تسجيل الوصول · $step';
  }

  @override
  String checkinProgress(int n, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'السؤال $n من $total',
      many: 'السؤال $n من $total',
      few: 'السؤال $n رقم $total',
      two: 'السؤال $n رقم $total',
      one: 'السؤال $n رقم $total',
      zero: 'سؤال $n من $total',
    );
    return '$_temp0';
  }

  @override
  String get checkinStepSleep => 'نوم';

  @override
  String get checkinQuestionSleep => 'كيف كان نومك الليلة؟';

  @override
  String get checkinStepHours => 'ساعات النوم';

  @override
  String get checkinQuestionHours => 'كم ساعة نمت، تقريبًا؟';

  @override
  String get checkinStepCircumstances => 'الظروف';

  @override
  String get checkinQuestionCircumstances =>
      'هل هناك شيء يجب تسجيله اليوم أو الليلة الماضية؟';

  @override
  String get checkinStepNote => 'ملاحظة';

  @override
  String get checkinQuestionNote => 'هل تريد إضافة ملاحظة؟';

  @override
  String get checkinCircumstancesHelper =>
      'هذه الحالات يجب إبلاغ الطبيب بها، ليس بالضرورة لأنها أسباب. يمكنك أيضًا تخطيها.';

  @override
  String get checkinSkipHelper => 'يمكنك أيضًا تخطي.';

  @override
  String get checkinSave => 'احفظ التسجيل';

  @override
  String get checkinNext => 'أڤانتي';

  @override
  String get checkinBack => 'للخلف';

  @override
  String get checkinSkip => 'لا أعرف / تخطي';

  @override
  String get checkinSkipAndSave => 'تخطي وحفظ';

  @override
  String get checkinSaved => 'تم الحفظ.';

  @override
  String get checkinQualityTerrible => 'سيء للغاية';

  @override
  String get checkinQualityPoor => 'ضعيف';

  @override
  String get checkinQualitySoSo => 'مقبول';

  @override
  String get checkinQualityGood => 'جيد';

  @override
  String get checkinQualityExcellent => 'ممتاز';

  @override
  String get checkinHoursFourOrLess => '4 أو أقل';

  @override
  String get checkinHoursTenOrMore => '10 أو أكثر';

  @override
  String get checkinNoteLabel => 'ملاحظة (اختياري)';

  @override
  String get checkinDictateHelper => 'يمكنك التحدث عبر ميكروفون لوحة المفاتيح.';

  @override
  String get homeTitle => 'أورا · اليوم';

  @override
  String get homeSeizureButton => 'عانيت من نوبة';

  @override
  String get homeAuraButton => 'لقد عانيت من نوبة';

  @override
  String get homeCaptureHint =>
      'اللمس يسجل الوقت. يمكنك إضافة التفاصيل لاحقًا.';

  @override
  String get homeCaptureSemanticHint => 'سجل الوقت على الفور وافتح الأسئلة';

  @override
  String get homeWitnessButton => 'أنا أشهد على نوبة';

  @override
  String get homeUnreadableData =>
      'بعض البيانات المحفوظة غير قابلة للقراءة وتم حفظها بشكل منفصل.';

  @override
  String get homeUnreadableDismiss => 'فهمت';

  @override
  String homeDraftsTitle(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n تسجيلات يجب إكمالها',
      many: '$n تسجيلات يجب إكمالها',
      few: '$n تسجيلات يجب إكمالها',
      two: '$n تسجيلات يجب إكمالها',
      one: '$n. سجلات يجب إكمالها',
      zero: '$n تسجيلات يجب إكمالها',
    );
    return '$_temp0';
  }

  @override
  String get homeDraftsBody => 'عندما تشعر. حتى مجرد تحديد الوقت مفيد.';

  @override
  String get homeCheckinTodo => 'تسجيل الدخول اليوم: يجب القيام به';

  @override
  String get homeCheckinDone => 'تسجيل الدخول اليوم: تم';

  @override
  String get homeCheckinPrompt =>
      'كيف كانت الليلة؟ دقيقة واحدة، ويمكنك تخطي ما لا تعرفه.';

  @override
  String get homeCheckinStart => 'قم بتسجيل الدخول';

  @override
  String get homeCheckinEdit => 'تعديل تسجيل الدخول';

  @override
  String homeCheckinSleep(String quality) {
    return 'النوم: $quality';
  }

  @override
  String homeCheckinHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'ساعات النوم: حوالي $hours',
      many: 'ساعات النوم: حوالي $hours',
      few: 'ساعات نوم: حوالي $hours',
      two: 'ساعات النوم: حوالي $hours',
      one: 'ساعات النوم: حوالي $hours',
      zero: 'ساعات النوم: حوالي $hours',
    );
    return '$_temp0';
  }

  @override
  String homeCheckinFactors(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n حالة مسجلة',
      many: '$n حالة مسجلة',
      few: '$n حالات مُسجلة',
      two: '$n حالات محددة',
      one: 'سجل دقيق',
      zero: '$n ظروف مسجلة',
    );
    return '$_temp0';
  }

  @override
  String get homeCheckinRecorded => 'تم التسجيل.';

  @override
  String get homeDosesTitle => 'الأدوية اليوم';

  @override
  String get homeDosesNone =>
      'لا توجد جرعة محددة اليوم. إذا أردت، يمكنك إدخال العلاج وجداول تناوله.';

  @override
  String get homeSetTherapy => 'قم بتعيين العلاج';

  @override
  String get homeDoseSkippedNote =>
      'يساعد \"Segnarlo\" الطبيب على تعديل العلاج. للحصول على جرعة إضافية، اطلب ذلك من الطبيب أو الصيدلي.';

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
    return 'تغيير حالة $medication لـ $time';
  }

  @override
  String get homeRecentTitle => 'آخر الأحداث';

  @override
  String get homeRecentEmpty => 'لا توجد أحداث مكتملة.';

  @override
  String get homeOpenDiary => 'عرض الكل في اليوميات';

  @override
  String homeEventSeizure(String date) {
    return 'أزمة · $date';
  }

  @override
  String homeEventSeizureWitness(String date) {
    return 'نوبة (تم تسجيلها بواسطة شاهد) · $date';
  }

  @override
  String homeEventAura(String date) {
    return 'Aura · $date';
  }

  @override
  String homeEventAuraWitness(String date) {
    return 'أورا (تم تسجيلها بواسطة شاهد) · $date';
  }

  @override
  String get homeEventDraft => 'مسودة: اضغط لإكمال';

  @override
  String homeEventDetails(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n تفاصيل مسجلة',
      many: '$n تفاصيل مسجلة',
      few: '$n تفاصيل مسجلة',
      two: '$n تفاصيل مسجلة',
      one: '$n تفاصيل مسجلة',
      zero: '$n تفاصيل مسجلة',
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
      'في الأيام الأخيرة، هل تم تناول بعض الجرعات متأخرًا أو لم يتم تناولها؟';

  @override
  String get captureStepMedsWitnessQuestion =>
      'هل تم تناول أي جرعات في الأيام الأخيرة بتأخير أو عدم تناولها؟';

  @override
  String get captureStepMissedDosesTitle => 'لم يتم تناول الجرعات';

  @override
  String get captureStepMissedDosesQuestion =>
      'كم عدد الجرعات التي لم يتم تناولها أو تم تناولها في وقت غير مناسب؟';

  @override
  String get captureStepMissedDosesWitnessQuestion =>
      'هل يمكنك تحديد عدد الجرعات التي لم يتم تناولها أو تم تناولها في وقت غير مناسب؟';

  @override
  String get captureStepContextTitle => 'ما كان موجودًا قبل ذلك';

  @override
  String get captureStepContextQuestion => 'ما كان موجودًا قبل ذلك؟';

  @override
  String get captureStepContextWitnessQuestion =>
      'ما كان موجودًا قبل ذلك، قدر ما تعرف؟';

  @override
  String get captureStepSensesTitle => 'قبل';

  @override
  String get captureStepSensesQuestion => 'هل سمعت شيئًا قبل ذلك مباشرة؟';

  @override
  String get captureStepSensesWitnessQuestion =>
      'هل ذكر الشخص أنه سمع شيئًا قبل ذلك؟';

  @override
  String get captureStepAuraTypeTitle => 'نوع النوبة';

  @override
  String get captureStepAuraTypeQuestion => 'ما هو نوع الهالة التي لاحظتها؟';

  @override
  String get captureStepAuraTypeWitnessQuestion => 'ما الذي ذكر أنه استشاره؟';

  @override
  String get captureStepBodyTitle => 'الجسد';

  @override
  String get captureStepBodyQuestion => 'ماذا فعل الجسم؟';

  @override
  String get captureStepAwarenessTitle => 'الحضور';

  @override
  String get captureStepAwarenessQuestion =>
      'هل أنت موجود؟ هل كنت على علم بما يحدث؟';

  @override
  String get captureStepAwarenessWitnessQuestion =>
      'هل كان الشخص موجودًا؟ هل كان يستجيب؟';

  @override
  String get captureStepAfterTitle => 'بعد';

  @override
  String get captureStepAfterQuestion => 'ماذا حدث مباشرة بعد ذلك؟';

  @override
  String get captureStepAuraDurationTitle => 'المدة';

  @override
  String get captureStepAuraDurationQuestion => 'كم استمرت تقريبًا؟';

  @override
  String get captureStepConfusionTitle => 'الارتباك';

  @override
  String get captureStepConfusionQuestion =>
      'هل شعرت بالارتباك أو عدم وضوح في التفكير؟';

  @override
  String get captureStepConfusionWitnessQuestion =>
      'هل كان الشخص مرتبكًا أو غير منتبه؟';

  @override
  String captureProgress(int n, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'السؤال $n من $total',
      many: 'السؤال $n من $total',
      few: 'السؤال $n رقم $total',
      two: 'السؤال $n رقم $total',
      one: 'السؤال $n من $total',
      zero: 'سؤال $n من $total',
    );
    return '$_temp0';
  }

  @override
  String get captureFinalSummarySemantic => 'الملخص النهائي';

  @override
  String get captureReviewTitle => 'اقتراح';

  @override
  String get captureAuraReviewTitle => 'الملخص';

  @override
  String get captureSeeProposal => 'راجع الاقتراح';

  @override
  String get captureSeeSummary => 'راجع الملخص';

  @override
  String get captureNext => 'إلى الأمام';

  @override
  String get captureBack => 'للخلف';

  @override
  String get captureSkip => 'لا أتذكر / تخطي';

  @override
  String get captureNoteLabel => 'ما تتذكر؟';

  @override
  String get captureWitnessNoteLabel => 'ماذا رأيت؟';

  @override
  String get captureNoteHint => 'مثال: \"شعرت برائحة غريبة، ثم لم أعد أتذكر\"';

  @override
  String get captureWitnessNoteHint =>
      'مثال: \"سقط، وأصبح متصلبًا، ثم اهتزت ذراعاه\"';

  @override
  String get captureDictateHelper =>
      'يمكنك التحدث باستخدام ميكروفون لوحة المفاتيح.';

  @override
  String get captureSuggestionsTitle => 'هل تعرف شيئًا من هذا؟';

  @override
  String get captureSuggestionsBody =>
      'اقتراحات من النص: اضغط لإضافتها. لا يتم اختيارها تلقائيًا.';

  @override
  String captureSuggestedBy(String words) {
    return 'اقتراح من الكلمات \"$words\"';
  }

  @override
  String captureContextSuggestedBy(String words) {
    return 'ظرف اقتراح من الكلمات \"$words\"';
  }

  @override
  String get captureNarrativeCopied => 'إعادة كتابة القصة بكلماتك الخاصة.';

  @override
  String get captureNotEnoughDetails =>
      'لا توجد تفاصيل كافية لاقتراح فئة. يمكنك على أي حال حفظ الحدث وإكماله لاحقًا.';

  @override
  String get captureProposedCategory => 'الفئة المقترحة (للتأكيد)';

  @override
  String captureConfidence(String level) {
    return 'كونفيينزا: $level';
  }

  @override
  String get captureToClarify => 'يجب التوضيح مع الطبيب';

  @override
  String get captureAlternatives => 'مصادر إضافية محتملة';

  @override
  String get captureSaveEvent => 'حفظ الحدث';

  @override
  String get captureDeleteSeizure => 'حذف هذه النوبة';

  @override
  String get captureAuraBanner =>
      'تسجيل النوبة كحدث مستقل. تحدث مع الطبيب إذا تكررت أو تغيرت.';

  @override
  String get captureAuraSummaryTitle => 'ملخص النوبة';

  @override
  String get captureAuraMood => 'المزاج';

  @override
  String get captureAuraMeds => 'الأدوية';

  @override
  String get captureAuraMissedDoses => 'دوسي لم تتناول';

  @override
  String get captureAuraType => 'نوع النوبة';

  @override
  String get captureAuraDuration => 'المدة';

  @override
  String get captureAuraConfusion => 'الارتباك';

  @override
  String get captureAuraNoDetails =>
      'لم تقم بتحديد التفاصيل. يمكنك حفظها وإكمالها لاحقًا.';

  @override
  String get captureSaveAura => 'حفظ النوبة';

  @override
  String get captureDeleteAura => 'حذف هذه النوبة';

  @override
  String get captureNarrativeTitle => 'السرد';

  @override
  String get captureNarrativeBody => 'يتكون من الإجابات المقدمة، دون تفسيرها.';

  @override
  String get captureNarrativeCopy => 'انسخها بكلماتك لتصحيحها';

  @override
  String get captureNarrativeAlreadyCopied => 'تم نسخها بالفعل بكلماتك';

  @override
  String get captureRecordedByWitness => 'تم تسجيله من قبل شاهد';

  @override
  String captureTimedDuration(String duration) {
    return 'المدة المُقاسة: $duration';
  }

  @override
  String get captureSeenTitle => 'ما تم رؤيته';

  @override
  String get captureDescribedTitle => 'ما وصفته';

  @override
  String get captureNothingSelected => 'لا يوجد شيء محدد.';

  @override
  String get captureWitnessWords => 'كلمات الشاهد';

  @override
  String get captureYourWords => 'كلماتك';

  @override
  String get captureContextTitle => 'الظروف السابقة (وليس بالضرورة أسباب)';

  @override
  String get captureBackToEdit => 'عدّل';

  @override
  String get captureHelperFreeText =>
      'اكتب أو اقرأ ما تتذكره، حتى لو كان على شكل أجزاء. إذا لم تتذكر، يمكنك أن تسأل الشخص الذي كان معك، أو تخطى: سأوجهك ببعض الأسئلة.';

  @override
  String get captureHelperFreeTextWitness =>
      'اكتب أو اقرأ ما رأيته، بالترتيب الذي حدث فيه. إذا كنت تفضل ذلك، يمكنك تخطي: سأوجهك ببعض الأسئلة.';

  @override
  String get captureHelperContext =>
      'هذه ظروف يجب إبلاغ الطبيب بها، وليس بالضرورة أنها تسبب أعراضًا.';

  @override
  String get captureHelperMeds =>
      'يجب أن يُستخدم هذا التطبيق كأداة للمساعدة في التشخيص والعلاج، وليس كدليل على سبب المرض.';

  @override
  String get captureHelperMissedDoses =>
      'لا تسترجع الجرعات دون إشارة من الطبيب أو الصيدلي.';

  @override
  String get captureHelperWitnessHearsay =>
      'فقط إذا أخبرك الشخص بذلك أو لاحظته. بخلاف ذلك، يمكنك تخطي: يمكنها إضافته لاحقًا.';

  @override
  String get captureHelperWitness =>
      'لمس ما رأيته. إذا لم تكن تعرف، يمكنك تخطي.';

  @override
  String get captureHelperSelf => 'لمس كل ما تعرفه. يمكنك أيضًا تخطي.';

  @override
  String captureDurationSeconds(int s) {
    String _temp0 = intl.Intl.pluralLogic(
      s,
      locale: localeName,
      other: '$s ثانية',
      many: '$s دقيقة',
      few: '$s مرات',
      two: '$s مرات',
      one: '$s صفحة',
      zero: '$s ثانية',
    );
    return '$_temp0';
  }

  @override
  String captureDurationMinutesSeconds(int m, int s) {
    String _temp0 = intl.Intl.pluralLogic(
      m,
      locale: localeName,
      other: '$m دقيقة $s ثانية',
      many: '$m دقيقة $s ثانية',
      few: '$m دقائق $s ثانية',
      two: '$m دقيقة $s ثانية',
      one: '$m دقيقة $s ثانية',
      zero: '$m دقيقة $s ثانية',
    );
    return '$_temp0';
  }

  @override
  String get witnessTitle => 'أنا أشاهد نوبة';

  @override
  String get witnessOverThreshold =>
      'لقد مر أكثر من 5 دقائق. اتصل بالرقم 112 على الفور.';

  @override
  String get witnessStartedEarlier => 'بدأت قبل: +30 ثانية';

  @override
  String get witnessStop => 'انتهت النوبة: توقف';

  @override
  String get witnessExitTitle => 'هل تريد الخروج؟';

  @override
  String get witnessExitBody =>
      'المؤقت لا يزال يعمل. يمكنك إيقافه وتسجيل النوبة، أو الخروج دون تسجيل أي شيء.';

  @override
  String get witnessExitContinue => 'استمر';

  @override
  String get witnessExitDiscard => 'اخرج دون تسجيل';

  @override
  String get witnessExitStop => 'أوقف وسجل';

  @override
  String get witnessDuration => 'المدة';

  @override
  String witnessDurationSemantic(String duration) {
    return 'المدة: $duration';
  }

  @override
  String get witnessOverFiveMinutes => 'أكثر من 5 دقائق';

  @override
  String get witnessTimerStarted => 'المؤقت بدأ عند فتحك لهذه الصفحة.';

  @override
  String get witnessCall112 => 'اتصل بالرقم 112';

  @override
  String get witnessCall112Failed =>
      'لا أستطيع فتح الهاتف. اتصل بالرقم 112 من هاتف آخر.';

  @override
  String witnessCallContact(String name) {
    return 'اتصل بـ $name';
  }

  @override
  String witnessCallContactRelation(String name, String relation) {
    return 'اتصل بـ $name ($relation)';
  }

  @override
  String witnessCallContactFailed(String name) {
    return 'لا أستطيع فتح الهاتف لمدة $name. اتصل من هاتف آخر.';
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
      other: '$months أشهر',
      many: '$months أشهر',
      few: '$months أشهر',
      two: '$months أشهر',
      one: '$months يوم',
      zero: '$months أشهر',
    );
    return '$_temp0';
  }

  @override
  String get commonDeleteEventTitle => 'هل تريد حذف هذا الحدث؟';

  @override
  String get commonDeleteEventMessage =>
      'سيتم حذف هذا الحدث من اليوميات والتقارير. لا يمكن إلغاء هذه العملية.';

  @override
  String get commonMachineTranslationWarning =>
      'تطبيق يوميات رقمي للأشخاص المصابين بالصرع وأفراد الرعاية، يجب أن تظل النصوص الطبية دقيقة، بدون تبسيط أو إضافات. يجب الحفاظ على الرموز مثل ⟦0⟧ و ⟪0⟫ كما هي.';

  @override
  String get calendarTitle => 'يوميات';

  @override
  String get calendarGoToday => 'انتقل إلى اليوم';

  @override
  String get calendarOpenReport => 'قائمة وتقارير PDF للطبيب';

  @override
  String get calendarMonthFormat => 'شهر';

  @override
  String get calendarNoEventsDay => 'لم يتم تسجيل أي نوبة في هذا اليوم.';

  @override
  String get calendarLegendSeizure => 'أزمة';

  @override
  String get calendarLegendAura => 'أورا';

  @override
  String get calendarLegendCheckIn => 'تسجيل الدخول';

  @override
  String calendarDayHeader(String date, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$date: $count نوبة.',
      many: '$date: $count نوبة.',
      few: '$date: $count نوبات.',
      two: '$date: نوبتان.',
      one: '$date: نوبة واحدة.',
      zero: '$date: لا توجد نوبات.',
    );
    return '$_temp0';
  }

  @override
  String get calendarCheckInTitle => 'تسجيل الدخول لهذا اليوم';

  @override
  String get calendarCheckInNoDetails => 'تم، بدون تفاصيل.';

  @override
  String get calendarSleepQuality0 => 'نوم: سيء للغاية.';

  @override
  String get calendarSleepQuality1 => 'النوم: قليل.';

  @override
  String get calendarSleepQuality2 => 'النوم: جيد إلى حد ما.';

  @override
  String get calendarSleepQuality3 => 'النوم: جيد.';

  @override
  String get calendarSleepQuality4 => 'النوم: جيد.';

  @override
  String calendarSleepHours(String hours) {
    return 'ساعات النوم: $hours.';
  }

  @override
  String calendarFactors(String factors) {
    return 'عوامل: $factors.';
  }

  @override
  String calendarNote(String note) {
    return 'ملاحظة: $note';
  }

  @override
  String get calendarAuraDraft => 'ملف بيانات كامل.';

  @override
  String get calendarAuraRecorded => 'سجل الأور.';

  @override
  String calendarProposal(String label) {
    return 'اقتراح يجب تأكيده مع الطبيب: $label.';
  }

  @override
  String get calendarSeizureDraft => 'حالة يجب إكمالها.';

  @override
  String get calendarRecordedBySelf => 'تم تسجيله بواسطةك.';

  @override
  String calendarSeizureAt(String time) {
    return 'أزمة في $time';
  }

  @override
  String calendarAuraAt(String time) {
    return 'أورا $time';
  }

  @override
  String get calendarDeleteEpisode => 'حذف هذه الحادثة';

  @override
  String get patternsTitle => 'التقدم';

  @override
  String get patternsPeriodLabel => 'الفترة المعروضة';

  @override
  String get patternsEmptyTitle => 'لا تزال هناك بعض التسجيلات المطلوبة';

  @override
  String get patternsEmptyBody =>
      'لكي يتم عرض التطور، يلزم وجود المزيد من الحالات والتحقق من الحالة في الصباح خلال هذه الفترة. استمر في استخدام اليوميات عندما تشعر بذلك: كل معلومة تساعد في المحادثة مع الطبيب.';

  @override
  String patternsSoFar(int seizures, int auras) {
    String _temp0 = intl.Intl.pluralLogic(
      seizures,
      locale: localeName,
      other: 'أزمة: $seizures.',
      many: 'أزمة: $seizures.',
      few: 'أزمة: $seizures.',
      two: 'أزمة: $seizures.',
      one: 'أزمة: $seizures.',
      zero: 'أزمة: $seizures.',
    );
    String _temp1 = intl.Intl.pluralLogic(
      auras,
      locale: localeName,
      other: 'أور: $auras.',
      many: 'أور: $auras.',
      few: 'أور: $auras.',
      two: 'أور: $auras.',
      one: 'أور: $auras.',
      zero: 'أور: $auras.',
    );
    return 'حتى الآن خلال الفترة. $_temp0 $_temp1';
  }

  @override
  String get patternsChartMonthTitle => 'أعراض و نوبات لمدة شهر';

  @override
  String get patternsChartMonthSummary => 'أعراض ونوبات لمدة شهر.';

  @override
  String get patternsChartDayPartTitle => 'الفترة الزمنية';

  @override
  String get patternsChartDayPartSummary => 'تسجيل الحالات حسب الفترة الزمنية.';

  @override
  String get patternsChartWeekdayTitle => 'يوم الأسبوع';

  @override
  String get patternsChartWeekdaySummary =>
      'عدد النوبات خلال يوم من أيام الأسبوع.';

  @override
  String patternsChartItem(String label, int seizures, int auras) {
    String _temp0 = intl.Intl.pluralLogic(
      seizures,
      locale: localeName,
      other: 'أزمة: $seizures.',
      many: 'أزمة: $seizures.',
      few: 'أزمة: $seizures.',
      two: 'أزمة: $seizures.',
      one: 'أزمة: $seizures.',
      zero: 'أزمة: $seizures.',
    );
    String _temp1 = intl.Intl.pluralLogic(
      auras,
      locale: localeName,
      other: 'أور: $auras.',
      many: 'أور: $auras.',
      few: 'أور: $auras.',
      two: 'أور: $auras.',
      one: 'أور: $auras.',
      zero: 'أور: $auras.',
    );
    return '$label. $_temp0 $_temp1';
  }

  @override
  String get patternsLegendSeizures => 'أزمة (شخص يعاني من نوبة)';

  @override
  String get patternsLegendAuras => 'أور (بشكل متسلسل)';

  @override
  String get patternsFactorsTitle =>
      'العوامل المؤثرة في تسجيل الدخول في الأيام التي تشهد نوبات';

  @override
  String get patternsTherapyTitle => 'العلاج';

  @override
  String get patternsStatSeizures => 'أزمة';

  @override
  String patternsStatSeizuresSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'أزمة خلال الفترة: $count.',
      many: 'أزمة خلال الفترة: $count.',
      few: 'أزمة خلال الفترة: $count.',
      two: 'أزمة خلال الفترة: $count.',
      one: 'أزمة خلال الفترة: $count.',
      zero: 'أزمة خلال الفترة: $count.',
    );
    return '$_temp0';
  }

  @override
  String get patternsStatAuras => 'أور';

  @override
  String patternsStatAurasSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'الأور في الفترة: $count.',
      many: 'أور في الفترة: $count.',
      few: 'أور في الفترة: $count.',
      two: 'أور في الفترة: $count.',
      one: 'أور في الفترة: $count.',
      zero: 'أور في الفترة: $count.',
    );
    return '$_temp0';
  }

  @override
  String get patternsMedianLabel =>
      'الفترة المتوسطة بين النوبات (مع استثناء النوبات)';

  @override
  String get patternsMedianNone =>
      'الفاصل الزمني المتوسط بين النوبات: غير قابل للقياس، يلزم وجود نوبتين على الأقل.';

  @override
  String patternsMedianSemantics(String interval) {
    return 'الفترة المتوسطة بين النوبات، فترات الراحة المستثناة: $interval.';
  }

  @override
  String get medsTitle => 'الأدوية';

  @override
  String get medsAdd => 'إضافة دواء';

  @override
  String get medsIntro =>
      'يُستخدم هذا القائمة لتذكيرات وإعداد التقارير. لا تقم بتغيير جرعات أو مواعيد العلاج دون استشارة الطبيب.';

  @override
  String get medsTherapyHeader => 'العلاج';

  @override
  String get medsEmpty =>
      'لم يتم إدخال أي دواء. اضغط على \"إضافة دواء\" للبدء.';

  @override
  String medsHistoryHeader(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'أول $days يوم',
      many: 'الأيام الـ $days الأخيرة',
      few: 'آخر $days أيام',
      two: 'آخر $days أيام',
      one: 'آخر $days يوم',
      zero: 'آخر $days أيام',
    );
    return '$_temp0';
  }

  @override
  String get medsHistoryIntro =>
      'سجل يومًا لمراجعة أو تصحيح الجرعات. تسجيل الجرعات التي لم يتم تناولها يساعد الطبيب على تعديل العلاج.';

  @override
  String get medsNoLogs => 'لا توجد أي بيانات مسجلة حتى الآن.';

  @override
  String medsDose(String dose) {
    return 'الجرعة: $dose';
  }

  @override
  String get medsNoTimes => 'لا يوجد وقت محدد.';

  @override
  String medsTimes(String times) {
    return 'الأوقات: $times';
  }

  @override
  String get medsStatusActive => 'في العلاج';

  @override
  String get medsStatusSuspended => 'معلق';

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
    return 'حذف $name؟';
  }

  @override
  String get medsDeleteMessage =>
      'تم إيقاف الدواء عن العلاج والتذكيرات. ستظل الجرعات المسجلة في سجل الأدوية، مع اسمها. إذا كنت ترغب فقط في إيقافه لفترة، قم بتعطيل \"نشط\".';

  @override
  String get medsSwitchActive => 'نشط';

  @override
  String get medsActiveSubtitle =>
      'استقبل التذكيرات وقارن الجرعات في اليوم الحالي.';

  @override
  String get medsSuspendedSubtitle =>
      'لا يتم عرض التذكيرات حتى يتم تفعيلها مرة أخرى.';

  @override
  String medsSummaryTaken(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'مقدمة: $count.',
      many: 'مقدمة: $count.',
      few: 'مقدمة: $count.',
      two: 'مقدمة: $count.',
      one: 'مقدمة: $count.',
      zero: 'مقدمة: $count.',
    );
    return '$_temp0';
  }

  @override
  String medsSummaryLate(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'في تأخير: $count.',
      many: 'في التأخير: $count.',
      few: 'في التأخير: $count.',
      two: 'في التأخير: $count.',
      one: 'في تأخير: $count.',
      zero: 'في تأخير: $count.',
    );
    return '$_temp0';
  }

  @override
  String medsSummarySkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'لم يتم تسجيل: $count.',
      many: 'لم يتم تدوين: $count.',
      few: 'لم يتم تناول: $count.',
      two: 'لم يتم تناول: $count.',
      one: 'لم يتم تناول: $count.',
      zero: 'لم يتم تناول: $count.',
    );
    return '$_temp0';
  }

  @override
  String medsSummaryOpen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'يجب الإشارة إلى: $count.',
      many: 'يجب الإشارة إلى: $count.',
      few: 'يجب الإشارة إلى: $count.',
      two: 'يجب الإشارة إلى: $count.',
      one: 'يجب تحديد: $count.',
      zero: 'يجب الإشارة إلى: $count.',
    );
    return '$_temp0';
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
  String get medsDoseScheduled => 'في جدول الأعمال';

  @override
  String get medsDoseNotIndicated => 'لم يتم تحديدها بعد';

  @override
  String get medsTimePickerHelp => 'وقت الجرعة';

  @override
  String get medsNameRequired => 'كتابة اسم الدواء';

  @override
  String get medsNew => 'دواء جديد';

  @override
  String get medsEdit => 'تعديل الدواء';

  @override
  String get medsNameLabel => 'اسم الدواء';

  @override
  String get medsDoseLabel => 'الجرعة (كما تكتبها أنت)';

  @override
  String get medsDoseHint => '500 ملجم، 1 أقراص';

  @override
  String get medsTimesHeader => 'جدول زمني';

  @override
  String get medsNoTimesEditor =>
      'لا يوجد جدول زمني. بدون جدول زمني، لا يتم إرسال تذكيرات.';

  @override
  String medsChangeTime(String time) {
    return 'تغيير الجدول الزمني $time';
  }

  @override
  String medsRemoveTime(String time) {
    return 'حذف الجدول الزمني $time';
  }

  @override
  String get medsAddTime => 'إضافة جدول زمني';

  @override
  String get medsActiveNow => 'في جلسة العلاج الحالية';

  @override
  String get medsActiveNowSubtitle => 'أوقف لتحديد أنه في حالة تعليق.';

  @override
  String get contactsTitle => 'جهات الاتصال & حالات الطوارئ';

  @override
  String get contactsOpenSos => 'فتح شاشة الطوارئ';

  @override
  String get contactsCallsNote =>
      'الرسائل والمكالمات يتم إرسالها فقط عندما تقوم أنت بالضغط عليها: التطبيق لا يرسل أي إشعارات بمفرده.';

  @override
  String get contactsHeader => 'جهات الاتصال في حالات الطوارئ';

  @override
  String get contactsEmpty =>
      'لا يوجد اتصال. أضف شخصًا للتواصل معه في حالة الحاجة.';

  @override
  String get contactsAdd => 'إضافة جهة اتصال';

  @override
  String contactsCall(String name) {
    return 'اتصل $name';
  }

  @override
  String get contactsCallFailed =>
      'لم يتمكن من بدء المكالمة. يرجى التحقق من الرقم.';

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
    return 'حذف $name؟';
  }

  @override
  String get contactsDeleteMessage => 'لن يظهر الاتصال بعد في شاشة الطوارئ.';

  @override
  String get contactsNew => 'جهة اتصال جديدة';

  @override
  String get contactsEdit => 'تعديل جهة اتصال';

  @override
  String get contactsNameLabel => 'الاسم';

  @override
  String get contactsPhoneLabel => 'رقم الهاتف';

  @override
  String get contactsRelationLabel => 'العلاقة (اختياري)';

  @override
  String get contactsRelationHint => 'مثال: أخت، زميلة، جار';

  @override
  String get contactsNameRequired => 'اكتب اسمًا';

  @override
  String get contactsPhoneRequired => 'اكتب رقم هاتف';

  @override
  String get contactsInstructionsHeader => 'تعليمات للمساعدة في حال حدوث طارئ';

  @override
  String get contactsInstructionsIntro =>
      'يظهر في شاشة الطوارئ وعندما يستخدم أحد الشهود التطبيق. اكتب فقط ما اتفقته مع طبيبك.';

  @override
  String get contactsInstructionsHint =>
      'أنا أمتلك خطة علاج طوارئ موصوفة، وأعرف مكانها؛ ومن يجب إبلاغه؛ وما يساعدني عندما أتعافى.';

  @override
  String get contactsInstructionsSaved => 'التعليمات المحفوظة.';

  @override
  String get contactsInstructionsSave => 'احفظ التعليمات';

  @override
  String get settingsTitle => 'إعدادات';

  @override
  String get settingsAppearance => 'المظهر';

  @override
  String get settingsThemeSystem => 'كيف الهاتف';

  @override
  String get settingsThemeLight => 'واضح';

  @override
  String get settingsThemeDark => 'مظلم';

  @override
  String get settingsHighContrast => 'تباين عالٍ';

  @override
  String get settingsHighContrastSubtitle =>
      'ألوان أكثر وضوحًا، حواف أكثر وضوحًا.';

  @override
  String settingsTextSize(String percent) {
    return 'حجم النص: $percent';
  }

  @override
  String get settingsPreview => 'معاينة';

  @override
  String get settingsPreviewQuestion => 'كيف تشعر الآن؟';

  @override
  String get settingsPreviewSkip => 'يمكنك دائمًا الإجابة بـ \"لا أتذكر\".';

  @override
  String get settingsReminders => 'تذكير';

  @override
  String get settingsRemindersIntro =>
      'الإشعارات فقط على الهاتف. النص محايد: لا تظهر أسماء الأدوية ولا كلمة \"نوبة\".';

  @override
  String get settingsNotificationsDenied =>
      'لا يُسمح بإرسال الإشعارات إلى تطبيق أورا. يمكنك تمكينه من إعدادات الهاتف ثم المحاولة مرة أخرى هنا.';

  @override
  String get settingsMorningCheckIn => 'تسجيل الدخول في الصباح';

  @override
  String get settingsMorningCheckInSubtitle =>
      'تذكير لإخبار المستخدم كيف كانت الليلة.';

  @override
  String get settingsCheckInTime => 'وقت تسجيل الدخول';

  @override
  String get settingsMedReminders => 'تذكيرات الأدوية';

  @override
  String get settingsMedRemindersSubtitle =>
      'جداول الجرعات المحددة في قسم \"الأدوية\"، للأدوية المستخدمة في العلاج.';

  @override
  String get settingsPrivacy => 'الخصوصية';

  @override
  String get settingsPrivacyLocal =>
      'يظل اليوميات والأدوية والتحققات ومعلومات الاتصال موجودة فقط على هذا الهاتف، ويتم حفظها في شكل مشفر.';

  @override
  String get settingsPrivacyOffline =>
      'التطبيق لا يستخدم الإنترنت: لا يحتوي على خوادم أو حسابات أو إحصائيات استخدام، ولا يرسل بياناتك إلى أي جهة.';

  @override
  String get settingsPrivacySos =>
      'يسمح الزر \"SOS\" بالاتصال أو إعداد رسالة للمتواصلين فقط عند الضغط عليه. لا يوجد إرسال تلقائي.';

  @override
  String get settingsPrivacyPdf =>
      'يمكنك مشاركة ملف PDF مع الطبيب، وفي الوقت الذي تريده، ومع أي شخص تريده. بمجرد مشاركته، يصبح غير مشفر: يمكن للشخص الذي يستلمه قراءته.';

  @override
  String get settingsLanguage => 'اللغة';

  @override
  String get settingsAppLanguage => 'لغة التطبيق';

  @override
  String get settingsReportLanguage => 'لغة التقرير للمدير الطبي';

  @override
  String get settingsReportBengaliUnavailable =>
      'التقرير باللغة البنغالية غير متوفر: اختر لغة أخرى للمدير الطبي';

  @override
  String get moreTitle => 'آخر';

  @override
  String get moreMeds => 'الأدوية';

  @override
  String get moreMedsSubtitle => 'العلاج، الجداول الزمنية، والأدوية.';

  @override
  String get moreContacts => 'جهات الاتصال & حالات الطوارئ';

  @override
  String get moreContactsSubtitle =>
      'من الاتصال بالشخص الذي يحتاج إلى المساعدة وتعليمات لمن سيساعده.';

  @override
  String get moreReport => 'تقرير للمدير الطبي';

  @override
  String get moreReportSubtitle => 'قائمة الأحداث وملف PDF لمشاركته';

  @override
  String get moreSettings => 'إعدادات';

  @override
  String get moreSettingsSubtitle => 'الموضوع، النص، التذكيرات، الخصوصية';

  @override
  String get reportTitle => 'تقرير للمدير الطبي';

  @override
  String get reportExportTooltip => 'تصدير ملف PDF للمدير الطبي';

  @override
  String get reportNothingToExport => 'لا يوجد شيء لتصديره في هذه الفترة.';

  @override
  String get reportPdfFailed => 'لم يتم إنشاء ملف PDF. حاول مرة أخرى.';

  @override
  String get reportPeriodLabel => 'فترة التقرير';

  @override
  String get reportPeriodAll => 'الكل';

  @override
  String get reportPdfLanguage => 'لغة ملف PDF للطبيب';

  @override
  String get reportCreatePdf => 'إنشاء ملف PDF للطبيب';

  @override
  String get reportNoEvents => 'لا توجد أحداث مسجلة في هذه الفترة.';

  @override
  String get reportCareTitle => 'العلاج والأدوية';

  @override
  String get reportNoMeds =>
      'لم يتم إدخال أي دواء. يمكنك إضافته من قسم \"أخرى\"، \"الأدوية\".';

  @override
  String reportDose(String dose) {
    return 'الجرعة: $dose';
  }

  @override
  String reportTimes(String times) {
    return 'الأوقات: $times';
  }

  @override
  String get reportMedActive => 'في العلاج.';

  @override
  String get reportMedSuspended => 'معلق.';

  @override
  String get reportPatternsTitle => 'التقدم';

  @override
  String get reportPatternsNotEnough =>
      'لا تزال البيانات غير كافية لوصف الاتجاه في هذه الفترة.';

  @override
  String get reportDraft => 'مسودة للتحرير';

  @override
  String get reportInsufficient => 'تفاصيل غير كافية';

  @override
  String get reportFieldSeparator => ':';

  @override
  String get reportFieldReporter => 'تم تسجيله بواسطة';

  @override
  String get reportReporterWitness => 'شاهد';

  @override
  String get reportReporterSelf => 'الشخص نفسه';

  @override
  String get reportFieldContext => 'عوامل سياقية';

  @override
  String get reportFieldMood => 'حالة المزاج';

  @override
  String get reportFieldMeds => 'الأدوية';

  @override
  String get reportFieldMissedDoses => 'دوسي لم تتناول';

  @override
  String get reportFieldDuration => 'المدة';

  @override
  String get reportFieldConfusion => 'ارتباك';

  @override
  String get reportFieldSymptoms => 'الأعراض';

  @override
  String get reportFieldNote => 'ملاحظة';

  @override
  String get reportDeleteEvent => 'حذف هذا الحدث';

  @override
  String get reportStatEvents => 'الأحداث خلال الفترة';

  @override
  String get reportStatThisMonth => 'هذا الشهر';

  @override
  String get reportStatDrafts => 'يجب إكماله';

  @override
  String reportStatSemantics(String label, String value) {
    return '$label: $value';
  }
}
