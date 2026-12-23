// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get shellTabToday => '今天';

  @override
  String get shellTabTodayTooltip => '今天：记录事件、签到和药物';

  @override
  String get shellTabDiary => '日记';

  @override
  String get shellTabDiaryTooltip => '日记：日历中的所有事件';

  @override
  String get shellTabPatterns => '进展';

  @override
  String get shellTabPatternsTooltip => '进展：你的数据的总结';

  @override
  String get shellTabMore => '其他';

  @override
  String get shellTabMoreTooltip => '其他：药物、联系人、设置、报告';

  @override
  String get sosButtonLabel => 'SOS';

  @override
  String get sosButtonTooltip => 'SOS：呼叫求助或你的联系人';

  @override
  String get firstAidPersonalTitle => '个人指示';

  @override
  String get firstAidDoTitle => '该做什么';

  @override
  String get firstAidDo1 => '留在身边，并查看时间。';

  @override
  String get firstAidDo2 => '用柔软的东西保护头部。';

  @override
  String get firstAidDo3 => '远离坚硬或锋利的物品。松开勒住脖子的东西。';

  @override
  String get firstAidDo4 => '在震动期间，除非处于危险之中（例如，道路、水、火、楼梯），否则不要移动。';

  @override
  String get firstAidDo5 => '只有在震动停止后：将她侧卧（安全侧卧姿势）。';

  @override
  String get firstAidDo6 => '等待她再次清醒并恢复意识。用平静的语气与她交谈，并检查她是否受伤。';

  @override
  String get firstAidDontTitle => '以下事项请勿进行';

  @override
  String get firstAidDont1 => '不要抑制动作。';

  @override
  String get firstAidDont2 =>
      '不要将任何东西放入口中：包括手指、物体、水或食物。唯一例外：由医生开具的紧急药物，如果已在个人说明中注明，并且您知道如何使用。';

  @override
  String get firstAidDont3 => '在完全清醒后，不得给饮用或进食。';

  @override
  String get firstAidCall112Title => '何时拨打112';

  @override
  String get firstAidCall1 => '危机持续时间超过 5 分钟。';

  @override
  String get firstAidCall2 => '一次又一次的癫痫发作，患者无法在发作之间恢复正常。';

  @override
  String get firstAidCall3 => '呼吸困难或在发作后无法醒来。';

  @override
  String get firstAidCall4 => '她受伤，癫痫发作发生在水中，或该人正在怀孕。';

  @override
  String get firstAidRescuerFallback =>
      '这个人患有癫痫。如果发生癫痫发作：保护头部，不要试图阻止或抓住，不要让她吞食任何东西；当发作停止后，将她翻转到侧卧位。如果发作持续超过 5 分钟，拨打112。';

  @override
  String get sosTitle => 'SOS';

  @override
  String get sosIntro => '不要独自行动：请您选择要联系的人。';

  @override
  String get sosCall112 => '拨打112';

  @override
  String get sosCall112Failed => '我无法打开手机。 拨打112 从另一个手机上。';

  @override
  String get sosRescuerHeading => '您的救助者';

  @override
  String get sosRescuerIntro => '您可以向与您同在的人展示此页面。';

  @override
  String get sosNoContactsTitle => '没有紧急联系人';

  @override
  String get sosNoContactsBody => '点击添加一个要联系或通知的人。';

  @override
  String get sosAddContact => '添加联系人';

  @override
  String get sosContactsTitle => '您的联系人';

  @override
  String sosContactNameRelation(String name, String relation) {
    return '$name · $relation';
  }

  @override
  String get sosCallContact => '拨打电话';

  @override
  String sosCallContactSemantic(String name) {
    return '拨打电话 $name';
  }

  @override
  String sosCallContactFailed(String name) {
    return '我无法打开手机来 $name。';
  }

  @override
  String get sosSms => '短信';

  @override
  String sosSmsSemantic(String name) {
    return '给 $name 发送一条短信：您自己发送';
  }

  @override
  String sosSmsFailed(String name) {
    return '我无法打开消息 $name。';
  }

  @override
  String get sosSmsBody => '我需要帮助。您能给我打电话或联系我吗？ (来自 Aura 的消息)';

  @override
  String get sosGeneralInstructionsTitle => '一般指示';

  @override
  String get sosPersonalInstructionsTitle => '个人指示';

  @override
  String get sosWriteInstructions => '填写您的指示';

  @override
  String checkinTitle(String step) {
    return '登记 · $step';
  }

  @override
  String checkinProgress(int n, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '问题 $n 中的第 $total 个',
      one: '问题 $n 第 1',
    );
    return '$_temp0';
  }

  @override
  String get checkinStepSleep => '睡眠';

  @override
  String get checkinQuestionSleep => '今晚的睡眠怎么样？';

  @override
  String get checkinStepHours => '睡眠时长';

  @override
  String get checkinQuestionHours => '你睡了多少小时，大概？';

  @override
  String get checkinStepCircumstances => '状况';

  @override
  String get checkinQuestionCircumstances => '今天或昨晚有什么需要记录吗？';

  @override
  String get checkinStepNote => '备注';

  @override
  String get checkinQuestionNote => '你想添加备注吗？';

  @override
  String get checkinCircumstancesHelper => '这些情况需要告知医生，不一定是原因。您也可以跳过。';

  @override
  String get checkinSkipHelper => '你也可以跳过。';

  @override
  String get checkinSave => '保存';

  @override
  String get checkinNext => 'Avanti';

  @override
  String get checkinBack => '向后';

  @override
  String get checkinSkip => '不知道 / 跳过';

  @override
  String get checkinSkipAndSave => '跳过并保存';

  @override
  String get checkinSaved => '检查已保存。';

  @override
  String get checkinQualityTerrible => '非常差';

  @override
  String get checkinQualityPoor => '差';

  @override
  String get checkinQualitySoSo => '还可以';

  @override
  String get checkinQualityGood => '很好';

  @override
  String get checkinQualityExcellent => '非常好';

  @override
  String get checkinHoursFourOrLess => '4 或更少';

  @override
  String get checkinHoursTenOrMore => '10 或更多';

  @override
  String get checkinNoteLabel => '备注（可选）';

  @override
  String get checkinDictateHelper => '您可以使用键盘上的麦克风进行语音输入。';

  @override
  String get homeTitle => 'Aura · 今天';

  @override
  String get homeSeizureButton => '我发作了';

  @override
  String get homeAuraButton => '我经历过幻觉。';

  @override
  String get homeCaptureHint => '轻轻一按即可记录时间。 您可以在稍后添加详细信息。';

  @override
  String get homeCaptureSemanticHint => '立即记录时间并打开问题';

  @override
  String get homeWitnessButton => '我正在经历一次发作';

  @override
  String get homeUnreadableData => '一些已保存的数据无法读取，并已单独保存。';

  @override
  String get homeUnreadableDismiss => '我明白了';

  @override
  String homeDraftsTitle(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 个注册信息需要完成',
      one: '1. 需要完成的记录',
    );
    return '$_temp0';
  }

  @override
  String get homeDraftsBody => '当你感觉如何时。 即使只是记录时间也很有用。';

  @override
  String get homeCheckinTodo => '今天记录：待办事项';

  @override
  String get homeCheckinDone => '今天记录：已完成';

  @override
  String get homeCheckinPrompt => '昨晚过得怎么样？ 只需要一分钟，你可以跳过你不记得的内容。';

  @override
  String get homeCheckinStart => '记录';

  @override
  String get homeCheckinEdit => '修改记录';

  @override
  String homeCheckinSleep(String quality) {
    return '睡眠：$quality';
  }

  @override
  String homeCheckinHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '睡眠时间：大约 $hours',
      one: '睡眠时间：大约 1',
    );
    return '$_temp0';
  }

  @override
  String homeCheckinFactors(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 关键事件',
      one: '记录的事件',
    );
    return '$_temp0';
  }

  @override
  String get homeCheckinRecorded => '已记录。';

  @override
  String get homeDosesTitle => '今天服用的药物';

  @override
  String get homeDosesNone => '今天没有安排服药。 如果需要，你可以输入治疗方案和用药时间。';

  @override
  String get homeSetTherapy => '设置治疗方案';

  @override
  String get homeDoseSkippedNote =>
      '使用“Segnarlo”可以帮助医生调整治疗方案。 如果需要补剂量，请咨询医生或药剂师。';

  @override
  String homeDoseNameWithDose(String medication, String dose) {
    return '$medication · $dose';
  }

  @override
  String homeDoseTimeAndName(String time, String medication) {
    return '$time  $medication';
  }

  @override
  String get homeDoseChange => '更改';

  @override
  String homeDoseChangeSemantic(String medication, String time) {
    return '更改$medication的$time状态';
  }

  @override
  String get homeRecentTitle => '最近活动';

  @override
  String get homeRecentEmpty => '没有完成任何活动。';

  @override
  String get homeOpenDiary => '在日记中查看所有';

  @override
  String homeEventSeizure(String date) {
    return '危机 · $date';
  }

  @override
  String homeEventSeizureWitness(String date) {
    return '突发事件（目击者记录） · $date';
  }

  @override
  String homeEventAura(String date) {
    return 'Aura · $date';
  }

  @override
  String homeEventAuraWitness(String date) {
    return 'Aura (由证人提供) · $date';
  }

  @override
  String get homeEventDraft => '草稿：点击以完成';

  @override
  String homeEventDetails(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 个记录的细节',
      one: '1 记录详情',
    );
    return '$_temp0';
  }

  @override
  String get captureStepFreeTextTitle => '用自己的话';

  @override
  String get captureStepFreeTextQuestion => '用自己的话描述你记得的事情';

  @override
  String get captureStepFreeTextWitnessQuestion => '用自己的话描述你看到的';

  @override
  String get captureStepMoodTitle => '情绪状态';

  @override
  String get captureStepMoodQuestion => '之前感觉如何？';

  @override
  String get captureStepMoodWitnessQuestion => '之前这个人是什么样的？';

  @override
  String get captureStepMedsTitle => '药物';

  @override
  String get captureStepMedsQuestion => '在过去几天里，是否有人漏服或延迟服药？';

  @override
  String get captureStepMedsWitnessQuestion => '您是否知道最近几天是否有人遗漏或延迟服药？';

  @override
  String get captureStepMissedDosesTitle => '多西未服用';

  @override
  String get captureStepMissedDosesQuestion => '大约有多少次未按时或未按剂量服用药物？';

  @override
  String get captureStepMissedDosesWitnessQuestion => '大概能统计出多少次未按时或未按剂量服用的药物？';

  @override
  String get captureStepContextTitle => '之前有什么';

  @override
  String get captureStepContextQuestion => '之前有什么？';

  @override
  String get captureStepContextWitnessQuestion => '之前有什么，根据你所知？';

  @override
  String get captureStepSensesTitle => '之前';

  @override
  String get captureStepSensesQuestion => '你之前听到了什么？';

  @override
  String get captureStepSensesWitnessQuestion => '这个人说，他/她在不久前听到了什么？';

  @override
  String get captureStepAuraTypeTitle => '雷神发作类型';

  @override
  String get captureStepAuraTypeQuestion => '您感知到了什么样的幻觉？';

  @override
  String get captureStepAuraTypeWitnessQuestion => '他说了他感知到的内容是什么？';

  @override
  String get captureStepBodyTitle => '身体';

  @override
  String get captureStepBodyQuestion => '身体做了什么？';

  @override
  String get captureStepAwarenessTitle => '存在';

  @override
  String get captureStepAwarenessQuestion => '她现在在哪里？ 她是否意识到发生了什么？';

  @override
  String get captureStepAwarenessWitnessQuestion => '当事人是否在场？他/她是否回应？';

  @override
  String get captureStepAfterTitle => '之后';

  @override
  String get captureStepAfterQuestion => '发生了什么？';

  @override
  String get captureStepAuraDurationTitle => '持续时间';

  @override
  String get captureStepAuraDurationQuestion => '大约持续了多久？';

  @override
  String get captureStepConfusionTitle => '困惑';

  @override
  String get captureStepConfusionQuestion => '你感到困惑或注意力不集中吗？';

  @override
  String get captureStepConfusionWitnessQuestion => '患者是否感到困惑或注意力不集中？';

  @override
  String captureProgress(int n, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '问题 $n 中的第 $total 个',
      one: '问题 $n 第 1',
    );
    return '$_temp0';
  }

  @override
  String get captureFinalSummarySemantic => '总结';

  @override
  String get captureReviewTitle => '建议';

  @override
  String get captureAuraReviewTitle => '总结';

  @override
  String get captureSeeProposal => '参见建议';

  @override
  String get captureSeeSummary => '参见总结';

  @override
  String get captureNext => '接下来';

  @override
  String get captureBack => '返回';

  @override
  String get captureSkip => '我不记得 / 跳过';

  @override
  String get captureNoteLabel => '你记得什么？';

  @override
  String get captureWitnessNoteLabel => '你看到了什么？';

  @override
  String get captureNoteHint => '例如：“我闻到了一种奇怪的气味，然后我就不记得了”';

  @override
  String get captureWitnessNoteHint => '例如：“他摔倒了，身体僵硬了，然后手臂抽搐”';

  @override
  String get captureDictateHelper => '你可以使用键盘上的麦克风来录音。';

  @override
  String get captureSuggestionsTitle => '你能识别出这些吗？';

  @override
  String get captureSuggestionsBody => '根据文本提示：点击以添加。它们不会自动选择。';

  @override
  String captureSuggestedBy(String words) {
    return '根据“$words”提示';
  }

  @override
  String captureContextSuggestedBy(String words) {
    return '根据“$words”提示';
  }

  @override
  String get captureNarrativeCopied => '用你自己的话复述这段内容。';

  @override
  String get captureNotEnoughDetails => '由于缺乏足够的信息，无法确定类别。您可以保存该事件，并在稍后进行补充。';

  @override
  String get captureProposedCategory => '建议类别（待确认）';

  @override
  String captureConfidence(String level) {
    return 'Confidenza：$level';
  }

  @override
  String get captureToClarify => '需要与医生确认';

  @override
  String get captureAlternatives => '其他可能阅读';

  @override
  String get captureSaveEvent => '保存事件';

  @override
  String get captureDeleteSeizure => '删除这次发作';

  @override
  String get captureAuraBanner => 'Aura 被记录为独立的事件。如果出现复发或变化，请咨询医生。';

  @override
  String get captureAuraSummaryTitle => '总结幻觉';

  @override
  String get captureAuraMood => '情绪';

  @override
  String get captureAuraMeds => '药物';

  @override
  String get captureAuraMissedDoses => '多西未服用';

  @override
  String get captureAuraType => '雷神发作类型';

  @override
  String get captureAuraDuration => '持续时间';

  @override
  String get captureAuraConfusion => '困惑';

  @override
  String get captureAuraNoDetails => '你没有选择任何详细信息。 你仍然可以保存并稍后完成它。';

  @override
  String get captureSaveAura => '保存幻觉';

  @override
  String get captureDeleteAura => '删除这次幻觉';

  @override
  String get captureNarrativeTitle => '叙述';

  @override
  String get captureNarrativeBody => '由提供的信息组成，无需进行解释。';

  @override
  String get captureNarrativeCopy => '用自己的话进行复制，以便进行修改。';

  @override
  String get captureNarrativeAlreadyCopied => '已经用自己的话复制';

  @override
  String get captureRecordedByWitness => '由证人记录';

  @override
  String captureTimedDuration(String duration) {
    return '定时记录：$duration';
  }

  @override
  String get captureSeenTitle => '观察到的内容';

  @override
  String get captureDescribedTitle => '你所描述的内容';

  @override
  String get captureNothingSelected => '没有选择任何内容。';

  @override
  String get captureWitnessWords => '证人的用语';

  @override
  String get captureYourWords => '你的用语';

  @override
  String get captureContextTitle => '先前的状况（可能不是原因）';

  @override
  String get captureBackToEdit => '返回编辑';

  @override
  String get captureHelperFreeText =>
      '记录或说出你记得的事情，即使是片段。 如果你什么都不记得，你可以向与你同在的人询问，或者跳过：我会通过提问来引导你。';

  @override
  String get captureHelperFreeTextWitness =>
      '记录或说出你所看到的，按照发生顺序。 如果你更喜欢，可以跳过：我会通过提问来引导你。';

  @override
  String get captureHelperContext => '这些情况需要向医生报告，但可能不是直接原因。';

  @override
  String get captureHelperMeds => '作为给医生的参考，而不是作为证明病因的证据。';

  @override
  String get captureHelperMissedDoses => '未经医生或药剂师指示，请勿自行取药。';

  @override
  String get captureHelperWitnessHearsay => '仅在你被对方告知或注意到时。 否则，跳过：她可以在之后添加。';

  @override
  String get captureHelperWitness => '触摸你所看到的。 如果你不清楚，请跳过。';

  @override
  String get captureHelperSelf => '触摸你所认识的一切。 你也可以跳过。';

  @override
  String captureDurationSeconds(int s) {
    String _temp0 = intl.Intl.pluralLogic(
      s,
      locale: localeName,
      other: '$s 秒',
      one: '1 s',
    );
    return '$_temp0';
  }

  @override
  String captureDurationMinutesSeconds(int m, int s) {
    String _temp0 = intl.Intl.pluralLogic(
      m,
      locale: localeName,
      other: '$m 分钟 $s 秒',
      one: '1 分 $s 秒',
    );
    return '$_temp0';
  }

  @override
  String get witnessTitle => '我正在目睹一次发作';

  @override
  String get witnessOverThreshold => '已经过去了超过 5 分钟。 拨打112 现在。';

  @override
  String get witnessStartedEarlier => '它已经开始：+30秒';

  @override
  String get witnessStop => '发作已经结束：停止';

  @override
  String get witnessExitTitle => '你想退出？';

  @override
  String get witnessExitBody => '计时器仍在运行。你可以停止它并记录发作，或者在不记录任何内容的情况下离开。';

  @override
  String get witnessExitContinue => '继续';

  @override
  String get witnessExitDiscard => '不记录后离开';

  @override
  String get witnessExitStop => '停止并记录';

  @override
  String get witnessDuration => '持续时间';

  @override
  String witnessDurationSemantic(String duration) {
    return '持续时间：$duration';
  }

  @override
  String get witnessOverFiveMinutes => '超过 5 分钟';

  @override
  String get witnessTimerStarted => '计时器在你打开此页面时开始。';

  @override
  String get witnessCall112 => '拨打112';

  @override
  String get witnessCall112Failed => '我无法打开手机。 拨打112 使用另一个手机。';

  @override
  String witnessCallContact(String name) {
    return '拨打 $name';
  }

  @override
  String witnessCallContactRelation(String name, String relation) {
    return '拨打 $name ($relation)';
  }

  @override
  String witnessCallContactFailed(String name) {
    return '我无法打开手机，请拨打 $name。请使用另一部手机。';
  }

  @override
  String get commonCancel => '取消';

  @override
  String get commonDelete => '删除';

  @override
  String get commonSave => '保存';

  @override
  String get commonOk => '确定';

  @override
  String commonMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months 个月',
      one: '1 个月',
    );
    return '$_temp0';
  }

  @override
  String get commonDeleteEventTitle => '删除此事件？';

  @override
  String get commonDeleteEventMessage => '该事件将被从日记和报告中删除。此操作无法撤销。';

  @override
  String get commonMachineTranslationWarning =>
      '移动日记应用程序，专为患有癫痫症的人及其照护者设计；医学文本必须保持精确，不得简化或添加任何内容。保持 ⟦0⟧ 和 ⟪0⟫ 等标记不变。仅输出翻译。';

  @override
  String get calendarTitle => '日记';

  @override
  String get calendarGoToday => '浏览到今天';

  @override
  String get calendarOpenReport => '医生使用的 PDF 列表和报告';

  @override
  String get calendarMonthFormat => '月';

  @override
  String get calendarNoEventsDay => '此日未记录任何发作。';

  @override
  String get calendarLegendSeizure => '危机';

  @override
  String get calendarLegendAura => 'Aura';

  @override
  String get calendarLegendCheckIn => '记录完成';

  @override
  String calendarDayHeader(String date, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$date：$count 次发作。',
      one: '$date：一次发作。',
      zero: '$date：没有发作。',
    );
    return '$_temp0';
  }

  @override
  String get calendarCheckInTitle => '每日记录';

  @override
  String get calendarCheckInNoDetails => '完成，无需详细说明。';

  @override
  String get calendarSleepQuality0 => '睡眠：非常差。';

  @override
  String get calendarSleepQuality1 => '睡眠：不足。';

  @override
  String get calendarSleepQuality2 => '睡眠：一般。';

  @override
  String get calendarSleepQuality3 => '睡眠：良好。';

  @override
  String get calendarSleepQuality4 => '睡眠：良好。';

  @override
  String calendarSleepHours(String hours) {
    return '睡眠时间：$hours。';
  }

  @override
  String calendarFactors(String factors) {
    return '因素：$factors。';
  }

  @override
  String calendarNote(String note) {
    return '备注：$note';
  }

  @override
  String get calendarAuraDraft => '待完成的任务。';

  @override
  String get calendarAuraRecorded => 'Aura 已记录。';

  @override
  String calendarProposal(String label) {
    return '建议 需经医生确认: $label.';
  }

  @override
  String get calendarSeizureDraft => '需要记录的紧急情况。';

  @override
  String get calendarRecordedBySelf => '由您记录。';

  @override
  String calendarSeizureAt(String time) {
    return '发作于 $time';
  }

  @override
  String calendarAuraAt(String time) {
    return 'Aura 在 $time';
  }

  @override
  String get calendarDeleteEpisode => '删除此记录';

  @override
  String get patternsTitle => '进展';

  @override
  String get patternsPeriodLabel => '显示期间';

  @override
  String get patternsEmptyTitle => '仍需记录';

  @override
  String get patternsEmptyBody =>
      '为了展示趋势，需要更多发作事件以及这段时间内的几次记录。请继续使用日记：每次记录都有助于与医生的交流。';

  @override
  String patternsSoFar(int seizures, int auras) {
    String _temp0 = intl.Intl.pluralLogic(
      seizures,
      locale: localeName,
      other: '危机：$seizures。',
      one: '危机：1.',
    );
    String _temp1 = intl.Intl.pluralLogic(
      auras,
      locale: localeName,
      other: '奥雷：$auras。',
      one: '奥雷：1.',
    );
    return '截至目前，本期间。 $_temp0 $_temp1';
  }

  @override
  String get patternsChartMonthTitle => '每月癫痫发作和药物副作用';

  @override
  String get patternsChartMonthSummary => '一个月内出现多次发作和抽搐。';

  @override
  String get patternsChartDayPartTitle => '时段';

  @override
  String get patternsChartDayPartSummary => '按时段记录发作次数。';

  @override
  String get patternsChartWeekdayTitle => '星期几';

  @override
  String get patternsChartWeekdaySummary => '每周的发作次数。';

  @override
  String patternsChartItem(String label, int seizures, int auras) {
    String _temp0 = intl.Intl.pluralLogic(
      seizures,
      locale: localeName,
      other: '危机：$seizures。',
      one: '危机：1.',
    );
    String _temp1 = intl.Intl.pluralLogic(
      auras,
      locale: localeName,
      other: '奥雷：$auras。',
      one: '奥雷：1.',
    );
    return '$label. $_temp0 $_temp1';
  }

  @override
  String get patternsLegendSeizures => '危机 (进度条)';

  @override
  String get patternsLegendAuras => 'Aure (行)';

  @override
  String get patternsFactorsTitle => '与发作日登记因素';

  @override
  String get patternsTherapyTitle => '治疗';

  @override
  String get patternsStatSeizures => '危机';

  @override
  String patternsStatSeizuresSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '危机期：$count。',
      one: '危机期：1.',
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
      other: '在 $count 期间：5。',
      one: '在以下时间段：1.',
    );
    return '$_temp0';
  }

  @override
  String get patternsMedianLabel => '平均两次发作之间的间隔（排除发作）';

  @override
  String get patternsMedianNone => '平均两次发作间隔：无法计算，至少需要记录两次发作。';

  @override
  String patternsMedianSemantics(String interval) {
    return '平均两次发作之间的间隔，排除正常期：$interval。';
  }

  @override
  String get medsTitle => '药物';

  @override
  String get medsAdd => '添加药物';

  @override
  String get medsIntro => '此列表用于提醒和报告。在未与医生商议后，请勿更改治疗剂量或时间。';

  @override
  String get medsTherapyHeader => '治疗';

  @override
  String get medsEmpty => '未添加任何药物。请点击“添加药物”以开始。';

  @override
  String medsHistoryHeader(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '最近$days天',
      one: '最后一天',
    );
    return '$_temp0';
  }

  @override
  String get medsHistoryIntro => '点击一天以查看或更正用药记录。 记录未按时服用的剂量也有助于医生调整治疗方案。';

  @override
  String get medsNoLogs => '目前尚未有任何记录。';

  @override
  String medsDose(String dose) {
    return '剂量：$dose';
  }

  @override
  String get medsNoTimes => '未设置任何时间。';

  @override
  String medsTimes(String times) {
    return '时间：$times';
  }

  @override
  String get medsStatusActive => '在治疗';

  @override
  String get medsStatusSuspended => '悬挂';

  @override
  String medsEditTooltip(String name) {
    return '修改 $name';
  }

  @override
  String medsDeleteTooltip(String name) {
    return '删除 $name';
  }

  @override
  String medsDeleteTitle(String name) {
    return '删除 $name？';
  }

  @override
  String get medsDeleteMessage =>
      '药物已从治疗方案和提醒中移除。已记录的用药记录将保留在历史记录中，并显示其名称。如果您只想暂时停止用药，请关闭“启用”选项。';

  @override
  String get medsSwitchActive => '积极';

  @override
  String get medsActiveSubtitle => '接收提醒，并与今日的剂量进行比较。';

  @override
  String get medsSuspendedSubtitle => '直到您重新启用后，将不会收到提醒。';

  @override
  String medsSummaryTaken(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '前言：$count.',
      one: '前言：1.',
    );
    return '$_temp0';
  }

  @override
  String medsSummaryLate(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '延误：$count。',
      one: '延误：1.',
    );
    return '$_temp0';
  }

  @override
  String medsSummarySkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '未记录：$count。',
      one: '未记录：1.',
    );
    return '$_temp0';
  }

  @override
  String medsSummaryOpen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '需要说明：$count.',
      one: '需要说明：1.',
    );
    return '$_temp0';
  }

  @override
  String get medsToday => '今天';

  @override
  String medsDoseLine(String time, String name) {
    return '$time, $name';
  }

  @override
  String medsDoseSheetTitle(String name, String time) {
    return '$name, $time';
  }

  @override
  String get medsDoseScheduled => '计划中';

  @override
  String get medsDoseNotIndicated => '尚未确定';

  @override
  String get medsTimePickerHelp => '给药时间';

  @override
  String get medsNameRequired => '填写药物名称';

  @override
  String get medsNew => '新的药物';

  @override
  String get medsEdit => '修改药物';

  @override
  String get medsNameLabel => '药物名称';

  @override
  String get medsDoseLabel => '剂量 (请按照您的方式书写)';

  @override
  String get medsDoseHint => '每片 500 毫克，1 胶囊';

  @override
  String get medsTimesHeader => '时间';

  @override
  String get medsNoTimesEditor => '没有时间。如果没有时间，就不会收到提醒。';

  @override
  String medsChangeTime(String time) {
    return '更改时间 $time';
  }

  @override
  String medsRemoveTime(String time) {
    return '删除时间 $time';
  }

  @override
  String get medsAddTime => '添加时间';

  @override
  String get medsActiveNow => '目前正在进行治疗。';

  @override
  String get medsActiveNowSubtitle => '关闭以将其标记为暂停状态。';

  @override
  String get contactsTitle => '联系方式 & 紧急求助';

  @override
  String get contactsOpenSos => '打开紧急求助屏幕';

  @override
  String get contactsCallsNote => '只有当你主动点击时，才能发起电话和消息：该应用程序不会自动通知任何人。';

  @override
  String get contactsHeader => '紧急联系人';

  @override
  String get contactsEmpty => '无联系。 在需要时添加一个可以联系的人。';

  @override
  String get contactsAdd => '添加联系人';

  @override
  String contactsCall(String name) {
    return '拨打 $name';
  }

  @override
  String get contactsCallFailed => '无法启动通话。请检查电话号码。';

  @override
  String contactsEditTooltip(String name) {
    return '修改 $name';
  }

  @override
  String contactsDeleteTooltip(String name) {
    return '删除 $name';
  }

  @override
  String contactsDeleteTitle(String name) {
    return '删除 $name？';
  }

  @override
  String get contactsDeleteMessage => '该联系人将不再出现在 SOS 界面中。';

  @override
  String get contactsNew => '新联系人';

  @override
  String get contactsEdit => '修改联系人';

  @override
  String get contactsNameLabel => '姓名';

  @override
  String get contactsPhoneLabel => '电话号码';

  @override
  String get contactsRelationLabel => '关系（可选）';

  @override
  String get contactsRelationHint => '例如：姐妹、同事、邻居';

  @override
  String get contactsNameRequired => '输入姓名';

  @override
  String get contactsPhoneRequired => '输入电话号码';

  @override
  String get contactsInstructionsHeader => '给需要我帮助的人的说明';

  @override
  String get contactsInstructionsIntro =>
      '显示在紧急求助屏幕上，以及当证人使用该应用程序时。仅记录您与医生达成的协议内容。';

  @override
  String get contactsInstructionsHint =>
      '我有一个紧急治疗方案，以及该方案的详细信息；需要通知的对象；在康复期间，我需要什么帮助。';

  @override
  String get contactsInstructionsSaved => '已保存的指令。';

  @override
  String get contactsInstructionsSave => '保存指令';

  @override
  String get settingsTitle => '设置';

  @override
  String get settingsAppearance => '外观';

  @override
  String get settingsThemeSystem => '手机';

  @override
  String get settingsThemeLight => '清晰';

  @override
  String get settingsThemeDark => '黑暗';

  @override
  String get settingsHighContrast => '高对比度';

  @override
  String get settingsHighContrastSubtitle => '更鲜明的颜色，更明显的边缘。';

  @override
  String settingsTextSize(String percent) {
    return '字体大小：$percent';
  }

  @override
  String get settingsPreview => '预览';

  @override
  String get settingsPreviewQuestion => '你现在感觉如何？';

  @override
  String get settingsPreviewSkip => '你可以随时回复“我不记得”。';

  @override
  String get settingsReminders => '提醒';

  @override
  String get settingsRemindersIntro => '仅在手机上发送通知。文本内容中不包含任何药物名称或“发作”一词。';

  @override
  String get settingsNotificationsDenied =>
      'Aura 不允许发送通知。 您可以在手机的设置中启用它们，然后再次尝试。';

  @override
  String get settingsMorningCheckIn => '早上登记';

  @override
  String get settingsMorningCheckInSubtitle => '一个提醒，用于记录昨晚的情况。';

  @override
  String get settingsCheckInTime => '登记时间';

  @override
  String get settingsMedReminders => '药物提醒';

  @override
  String get settingsMedRemindersSubtitle => '在“药物”中填写的用药时间，用于正在服用的药物。';

  @override
  String get settingsPrivacy => '隐私';

  @override
  String get settingsPrivacyLocal => '日记、药物、就诊记录和联系方式仅存储在手机上，并以加密形式保存。';

  @override
  String get settingsPrivacyOffline =>
      '该应用程序不使用互联网：它没有服务器、账户或使用统计信息，并且不会将您的数据发送给任何人。';

  @override
  String get settingsPrivacySos => '按下 SOS 按钮，或创建一条消息，仅供您自己发送给联系人。不会自动发送。';

  @override
  String get settingsPrivacyPdf =>
      '您可以通过PDF文件，在您想的时间和与您想分享的人之间，将该文件分享给医生。 一旦分享，该文件不再加密：接收者可以阅读。';

  @override
  String get settingsLanguage => '语言';

  @override
  String get settingsAppLanguage => '应用的语言';

  @override
  String get settingsReportLanguage => '医生报告的语言';

  @override
  String get settingsReportBengaliUnavailable => '英语报告不可用：请选择另一种语言供医生使用';

  @override
  String get moreTitle => '其他';

  @override
  String get moreMeds => '药物';

  @override
  String get moreMedsSubtitle => '治疗方案、用药时间和剂量';

  @override
  String get moreContacts => '联系方式 & 紧急求助';

  @override
  String get moreContactsSubtitle => '紧急联系方式及求助指南';

  @override
  String get moreReport => '医生报告';

  @override
  String get moreReportSubtitle => '事件列表和可共享的 PDF';

  @override
  String get moreSettings => '设置';

  @override
  String get moreSettingsSubtitle => '主题、文本、提醒、隐私';

  @override
  String get reportTitle => '医生报告';

  @override
  String get reportExportTooltip => '导出 PDF 给医生';

  @override
  String get reportNothingToExport => '此期间无内容可导出。';

  @override
  String get reportPdfFailed => '无法创建 PDF。请重试。';

  @override
  String get reportPeriodLabel => '报告期间';

  @override
  String get reportPeriodAll => '全部';

  @override
  String get reportPdfLanguage => '医生使用的 PDF 语言';

  @override
  String get reportCreatePdf => '创建医生使用的 PDF';

  @override
  String get reportNoEvents => '在此期间未记录任何事件。';

  @override
  String get reportCareTitle => '治疗方案和用药';

  @override
  String get reportNoMeds => '未添加任何药物。您可以从“其他”或“药物”类别中添加。';

  @override
  String reportDose(String dose) {
    return '剂量：$dose';
  }

  @override
  String reportTimes(String times) {
    return '时间：$times';
  }

  @override
  String get reportMedActive => '在治疗中。';

  @override
  String get reportMedSuspended => '悬停。';

  @override
  String get reportPatternsTitle => '进展';

  @override
  String get reportPatternsNotEnough => '目前的数据不足以描述这段时间的趋势。';

  @override
  String get reportDraft => '待完成的草稿';

  @override
  String get reportInsufficient => '资料不完整';

  @override
  String get reportFieldSeparator => ':';

  @override
  String get reportFieldReporter => '由';

  @override
  String get reportReporterWitness => '一名证人';

  @override
  String get reportReporterSelf => '本人';

  @override
  String get reportFieldContext => '背景因素';

  @override
  String get reportFieldMood => '情绪状态';

  @override
  String get reportFieldMeds => '药物';

  @override
  String get reportFieldMissedDoses => '多西未服用';

  @override
  String get reportFieldDuration => '持续时间';

  @override
  String get reportFieldConfusion => '困惑';

  @override
  String get reportFieldSymptoms => '症状';

  @override
  String get reportFieldNote => '备注';

  @override
  String get reportDeleteEvent => '删除此事件';

  @override
  String get reportStatEvents => '在此期间的事件';

  @override
  String get reportStatThisMonth => '本月';

  @override
  String get reportStatDrafts => '待完成';

  @override
  String reportStatSemantics(String label, String value) {
    return '$label：$value';
  }
}
