/// Cinese semplificato (Cina continentale): testi di dominio.
///
/// Etichette ILAE dal glossario fisso (`lib/l10n/glossary/glossary_zh.json`,
/// terminologia ILAE 2017 in uso in Cina: 局灶性起源, 全面性起源, 知觉保留,
/// 知觉受损…). Le etichette per il testimone sono senza soggetto: in cinese
/// 他/她 marcano il genere, quindi si omettono.
///
/// Matcher: in `zh` ogni ideogramma è un token e i sinonimi si confrontano
/// come sottostringhe esatte (vedi `text_matcher.dart`). Le parole vuote sono
/// quindi singoli caratteri (的, 了, 我…), tolti sia dal testo sia dai
/// sinonimi. Tutti i caratteri stanno nel sottoinsieme GB2312 del font.
library;

import '../engine/seizure_classifier.dart' show ConfidenceLevel, ConflictCode;
import '../model/ilae.dart';
import 'domain_strings.dart';

/// Etichette in prima persona (come il catalogo italiano).
const Map<String, String> _descriptorLabels = {
  // 心情 (Stato d'animo)
  'mood_calm': '我当时很平静',
  'mood_stressed': '我当时有压力 / 压力很大',
  'mood_anxious': '我当时很焦虑 / 坐立不安',
  'mood_tired': '我当时很累 / 睡得很少',
  'mood_sad': '我当时情绪低落',
  'mood_angry': '我当时很生气',
  // 药物 (Farmaci): tono neutro
  'meds_taken_regularly': '没有，按计划服用了',
  'meds_missed_unknown': '不知道 / 不记得',
  'meds_missed_today': '有，今天 / 最近一次计划的剂量',
  'meds_missed_yesterday': '有，昨天',
  'meds_missed_2_3_days': '有，2-3天前',
  'meds_missed_multiple_days': '有，连续多天',
  // 未服剂量 (Dosi saltate)
  'missed_doses_one': '一剂',
  'missed_doses_two': '两剂',
  'missed_doses_more': '超过两剂',
  'missed_doses_unknown': '不知道',
  // 感觉 / 先兆 (Sensi / preavviso)
  'strange_smell': '我闻到一股奇怪的气味',
  'deja_vu': '似曾相识的感觉',
  'rising_stomach': '一种从胃部往上升的感觉',
  'sudden_fear': '无缘无故的突然恐惧',
  'tingling': '身体某个部位发麻',
  'visual_aura': '闪光、斑点或视物异常',
  'sound_aura': '奇怪或失真的声音',
  'speech_aura': '说话困难或找不到词',
  // 意识混乱 (Confusione)
  'confusion_none': '没有，我头脑清醒',
  'confusion_mild': '有点糊涂，但知道自己在哪里',
  'confusion_clear': '糊涂 / 很难辨别自己在哪里',
  'confusion_memory_gap': '我有一段记忆空白',
  // 先兆持续时间 (Durata aura)
  'aura_duration_under_10s': '不到10秒',
  'aura_duration_10_30s': '10-30秒',
  'aura_duration_30s_2m': '30秒 - 2分钟',
  'aura_duration_over_2m_unknown': '超过2分钟 / 不知道',
  // 身体 (Corpo)
  'stiffening': '身体变僵硬了',
  'jerking_rhythmic': '全身有节律地抽搐',
  'stiffen_then_jerk': '先是身体僵硬，然后全身抽搐',
  'single_jerk': '突然猛地一抽（手臂、腿或全身）',
  'limp_fall': '身体变软 / 突然倒下',
  'automatisms': '自动动作（咂嘴、手无目的地摸弄）',
  // 意识 (Coscienza)
  'fainted': '我失去了意识 / 我晕过去了',
  'staring_blank': '我两眼发直，神情恍惚',
  'aware_no_control': '我意识清醒，但控制不了身体',
  'unresponsive_to_name': '叫名字时没有反应（目击者观察到的）',
  // 之后 (Dopo)
  'post_confusion': '发作后意识混乱',
  'deep_sleep': '之后马上沉睡',
  'tongue_bite': '咬到舌头',
  'incontinence': '尿失禁',
  'quick_recovery': '马上恢复，好像什么都没发生',
};

/// Etichette per il testimone: senza soggetto, neutre rispetto al genere.
/// Le chiavi assenti usano l'etichetta in prima persona (già senza soggetto).
const Map<String, String> _witnessDescriptorLabels = {
  'mood_calm': '很平静',
  'mood_stressed': '有压力 / 压力很大',
  'mood_anxious': '很焦虑 / 坐立不安',
  'mood_tired': '很累 / 之前睡得很少',
  'mood_sad': '情绪低落',
  'mood_angry': '很生气',
  'meds_missed_unknown': '不知道',
  'strange_smell': '一股奇怪的气味',
  'sudden_fear': '突然感到恐惧',
  'confusion_none': '没有，头脑清醒',
  'confusion_mild': '有点糊涂，但知道自己在哪里',
  'confusion_clear': '糊涂 / 很难辨别自己在哪里',
  'confusion_memory_gap': '不记得发生了什么',
  'fainted': '失去了意识 / 晕过去了',
  'staring_blank': '两眼发直，神情恍惚',
  'aware_no_control': '看起来意识清醒，但控制不了身体（事后再问本人）',
  'unresponsive_to_name': '叫名字时没有反应',
};

const Map<String, String> _contextLabels = {
  'sleep_short': '我睡得很少',
  'sleep_irregular': '睡眠时间和平时不一样',
  'stress': '压力很大的一天',
  'strong_emotion': '强烈的情绪（好的或坏的）',
  'fever_illness': '发烧或生病',
  'menstrual': '月经期',
  'intense_exercise': '剧烈的体力活动',
  'missed_meal': '少吃一顿饭或空腹',
  'alcohol': '我喝了酒',
  'heat_dehydration': '天热或喝水少',
  'flashing_lights': '闪烁的灯光或屏幕',
  'travel_jetlag': '旅行或时差变化',
  'dose_missed_recent': '有一剂药未服或延迟服用（昨天）',
  'therapy_change': '治疗方案或剂量有变化',
};

const Map<String, String> _witnessContextLabels = {
  'sleep_short': '睡得很少',
  'alcohol': '喝了酒',
};

const Map<String, String> _familyLabels = {
  "Stato d'animo": '心情',
  'Farmaci': '药物',
  'Dosi saltate': '未服的剂量',
  'Sensi / preavviso': '感觉 / 先兆',
  'Confusione': '意识混乱',
  'Durata aura': '先兆持续时间',
  'Corpo': '身体',
  'Coscienza': '意识',
  'Dopo': '之后',
  'Sonno': '睡眠',
  'Emozioni': '情绪',
  'Salute': '健康',
  'Alimentazione': '饮食',
  'Ambiente': '环境',
  'Terapia': '治疗',
};

/// Sinonimi colloquiali scritti a mano: come parla una persona confusa o un
/// familiare. Confronto per sottostringa (dopo aver tolto le parole vuote).
const Map<String, List<String>> _descriptorSynonyms = {
  'mood_calm': ['平静', '心情平静', '挺放松', '很放松', '心情不错', '心情很好'],
  'mood_stressed': ['压力大', '压力很大', '有压力', '压力山大', '事情太多', '忙得焦头烂额'],
  'mood_anxious': ['焦虑', '紧张', '心慌', '坐立不安', '烦躁', '很担心'],
  'mood_tired': ['很累', '太累', '疲劳', '疲惫', '没睡好', '睡得少', '睡眠不足', '熬夜', '困得不行'],
  'mood_sad': ['情绪低落', '心情不好', '难过', '伤心', '郁闷', '不开心', '想哭'],
  'mood_angry': ['生气', '发火', '气死了', '恼火', '火大'],
  'meds_taken_regularly': ['按时吃药', '按时服药', '药都吃了', '都按时吃了', '一顿没落', '没有漏吃药'],
  'meds_missed_unknown': [
    '不记得有没有吃药',
    '不知道吃没吃药',
    '不记得吃没吃',
    '不知道有没有吃药',
    '可能忘了吃药'
  ],
  'meds_missed_today': [
    '今天忘了吃药',
    '今天没吃药',
    '今天漏吃',
    '今天漏服',
    '今早没吃药',
    '今晚没吃药',
    '早上忘了吃药'
  ],
  'meds_missed_yesterday': [
    '昨天忘了吃药',
    '昨天没吃药',
    '昨天漏吃',
    '昨天漏服',
    '昨晚没吃药',
    '昨晚忘了吃药'
  ],
  'meds_missed_2_3_days': ['两天前', '三天前', '2天前', '3天前', '两三天前', '前天'],
  'meds_missed_multiple_days': ['连续几天', '好几天没吃', '一个星期没吃', '一周没吃', '停药', '停了药'],
  'missed_doses_one': ['一剂', '1剂', '一顿药', '一片药', '一粒药', '漏了一次'],
  'missed_doses_two': ['两剂', '2剂', '两顿药', '两片药', '两次药', '漏了两次'],
  'missed_doses_more': ['超过两剂', '三剂', '3剂', '好几顿', '好几次药', '三顿药'],
  'missed_doses_unknown': ['不知道几次', '不记得几次', '不知道漏了几顿', '不知道多少'],
  'strange_smell': ['怪味', '奇怪的味道', '奇怪的气味', '闻到一股味', '烧焦的味道', '臭味'],
  'deja_vu': ['似曾相识', '好像经历过', '好像以前发生过', '熟悉的感觉'],
  'rising_stomach': ['胃里往上翻', '从胃往上涌', '肚子里往上冒', '胃里往上升', '胃里翻腾', '心口往上涌'],
  'sudden_fear': ['无缘无故', '突然害怕', '突然很害怕', '莫名其妙害怕', '无缘无故害怕', '恐惧感', '突然恐惧'],
  'tingling': ['发麻', '麻木', '手麻', '脚麻', '针扎一样', '刺痛', '像蚂蚁爬'],
  'visual_aura': ['眼前有闪光', '看到闪光', '光点', '看东西模糊', '眼花', '视线模糊', '看到斑点', '眼冒金星'],
  'sound_aura': ['奇怪的声音', '耳鸣', '声音变了', '声音很远', '声音失真', '嗡嗡响', '耳朵里有声音'],
  'speech_aura': ['说不出话', '话说不出来', '找不到词', '想不起词', '说话困难', '口齿不清', '说话含糊'],
  'confusion_none': ['清醒', '头脑清楚', '脑子清楚', '意识清楚', '一点都不糊涂'],
  'confusion_mild': ['有点糊涂', '有点迷糊', '有点懵', '有点乱', '有点晕乎'],
  'confusion_clear': [
    '糊涂',
    '糊里糊涂',
    '不清醒',
    '不太清醒',
    '不知道自己在哪',
    '分不清东南西北',
    '认不出人',
    '迷迷糊糊',
    '懵了'
  ],
  'confusion_memory_gap': [
    '不记得',
    '记不起来',
    '什么都不记得',
    '断片',
    '记忆空白',
    '想不起来发生了什么',
    '失忆'
  ],
  'aura_duration_under_10s': ['几秒钟', '几秒', '一瞬间', '一眨眼', '非常短', '5秒', '五秒'],
  'aura_duration_10_30s': [
    '十几秒',
    '10秒',
    '十秒',
    '15秒',
    '十五秒',
    '20秒',
    '二十秒',
    '30秒',
    '三十秒'
  ],
  'aura_duration_30s_2m': [
    '一分钟',
    '1分钟',
    '将近一分钟',
    '半分钟',
    '一两分钟',
    '两分钟',
    '2分钟',
    '一分半'
  ],
  'aura_duration_over_2m_unknown': [
    '好几分钟',
    '很多分钟',
    '五分钟',
    '5分钟',
    '好久',
    '很长时间',
    '不知道多久'
  ],
  'stiffening': ['身体僵硬', '全身僵硬', '变僵硬', '发僵', '绷直', '身体挺直', '硬邦邦', '僵住'],
  'jerking_rhythmic': [
    '抽搐',
    '全身抽搐',
    '抽风',
    '一抽一抽',
    '痉挛',
    '全身抖动',
    '浑身发抖',
    '手脚乱抖'
  ],
  'stiffen_then_jerk': [
    '先僵硬后抽搐',
    '先僵硬然后抽搐',
    '先是僵硬然后抽搐',
    '先绷直再抽搐',
    '先发僵然后抽',
    '僵硬之后抽搐'
  ],
  'single_jerk': ['猛地一抽', '抽了一下', '突然一抖', '抖了一下', '身体一震', '猛地一甩'],
  'limp_fall': ['身体发软', '浑身无力', '瘫软', '软倒', '突然倒下', '腿一软', '摔倒', '栽倒'],
  'automatisms': [
    '咂嘴',
    '吧唧嘴',
    '舔嘴唇',
    '嘴巴乱动',
    '手乱摸',
    '摸来摸去',
    '搓手',
    '拉扯衣服',
    '重复动作',
    '嘴里嚼'
  ],
  'fainted': ['晕倒', '晕过去', '昏过去', '昏倒', '失去意识', '失去知觉', '不省人事', '人事不省', '昏迷'],
  'staring_blank': ['发呆', '发愣', '两眼发直', '眼睛发直', '目光呆滞', '盯着一个地方', '愣住', '眼神空洞'],
  'aware_no_control': [
    '意识清醒但控制不了身体',
    '有意识但动不了',
    '知道但动不了',
    '身体不听使唤',
    '控制不了身体',
    '脑子清楚但身体不听使唤'
  ],
  'unresponsive_to_name': [
    '叫他没反应',
    '叫名字没反应',
    '叫名字没有反应',
    '喊也不应',
    '没反应',
    '没有反应',
    '叫不应'
  ],
  'post_confusion': ['醒来后糊涂', '醒来以后迷糊', '发作后糊涂', '之后迷迷糊糊', '醒了以后懵', '醒来后很乱'],
  'deep_sleep': ['睡得很沉', '睡了很久', '昏睡', '沉睡', '一直睡', '大睡一场'],
  'tongue_bite': ['咬到舌头', '咬了舌头', '咬破舌头', '舌头咬破', '舌头出血', '嘴里有血'],
  'incontinence': ['尿裤子', '尿湿', '小便失禁', '尿失禁', '裤子湿', '失禁'],
  'quick_recovery': [
    '马上就好了',
    '很快就好了',
    '一下就恢复了',
    '马上恢复',
    '像没事一样',
    '好像什么都没发生',
    '立刻恢复正常'
  ],
};

const Map<String, List<String>> _contextSynonyms = {
  'sleep_short': ['睡得少', '没睡够', '没睡好', '熬夜', '失眠', '只睡了几个小时', '睡眠不足', '一夜没睡'],
  'sleep_irregular': ['作息不规律', '作息乱了', '睡觉时间不一样', '晚睡', '倒班', '上夜班', '睡得比平时晚'],
  'stress': ['压力大', '压力很大', '很忙', '紧张的一天', '工作压力', '考试'],
  'strong_emotion': [
    '很激动',
    '情绪激动',
    '特别高兴',
    '很伤心',
    '吵架',
    '受了惊吓',
    '坏消息',
    '好消息',
    '哭了'
  ],
  'fever_illness': ['发烧', '发热', '感冒', '生病', '拉肚子', '呕吐', '发高烧'],
  'menstrual': ['来月经', '月经', '例假', '大姨妈', '经期', '生理期'],
  'intense_exercise': ['剧烈运动', '跑步', '健身', '运动过度', '干重活', '爬山', '打球'],
  'missed_meal': ['没吃饭', '没吃早饭', '没吃午饭', '没吃晚饭', '空腹', '饿着肚子', '禁食', '饿了一天'],
  'alcohol': ['喝酒', '喝了酒', '喝多了', '喝醉', '啤酒', '白酒', '红酒', '酒精'],
  'heat_dehydration': ['天热', '天气热', '太热', '中暑', '喝水少', '没喝水', '没怎么喝水', '脱水'],
  'flashing_lights': ['闪光', '闪烁的灯', '灯一闪一闪', '看手机', '看屏幕', '玩游戏', '看电视', '频闪'],
  'travel_jetlag': ['旅行', '出差', '坐飞机', '倒时差', '时差', '长途旅行'],
  'dose_missed_recent': [
    '昨天没吃药',
    '昨天忘了吃药',
    '吃药晚了',
    '药吃晚了',
    '漏吃药',
    '漏服',
    '忘了吃药',
    '没按时吃药'
  ],
  'therapy_change': ['换药', '换了药', '改了剂量', '加药', '减药', '剂量变了', '调了药', '新药'],
};

const Map<String, String> _subtypeLabels = {
  'tonic_clonic': '强直-阵挛发作',
  'focal_to_bilateral_tonic_clonic': '局灶性进展为双侧强直-阵挛发作',
  'absence': '失神发作',
  'myoclonic': '肌阵挛发作',
  'atonic': '失张力发作',
  'tonic': '强直发作',
  'clonic': '阵挛发作',
  'focal_aware': '局灶性知觉保留发作',
  'focal_impaired_awareness': '局灶性知觉受损发作',
};

const Map<String, String> _conflicts = {
  ConflictCode.awarenessBoth: '知觉：回答中既有“保留”也有“受损”。',
  ConflictCode.onsetBoth: '起源：既有局灶性也有全面性的迹象（可能是局灶性发作扩散）。',
};

class DomainStringsZh extends DomainStrings {
  const DomainStringsZh();

  @override
  String get languageCode => 'zh';

  @override
  String descriptorLabel(String key, {bool witness = false}) {
    if (witness) {
      final w = _witnessDescriptorLabels[key];
      if (w != null) return w;
    }
    return _descriptorLabels[key] ?? key;
  }

  @override
  String contextLabel(String key, {bool witness = false}) {
    if (witness) {
      final w = _witnessContextLabels[key];
      if (w != null) return w;
    }
    return _contextLabels[key] ?? key;
  }

  @override
  String familyLabel(String family) => _familyLabels[family] ?? family;

  @override
  List<String> descriptorSynonyms(String key) =>
      _descriptorSynonyms[key] ?? const [];

  @override
  List<String> contextSynonyms(String key) => _contextSynonyms[key] ?? const [];

  /// Glossario fisso: "局灶性起源的运动性发作（知觉保留）".
  @override
  String clinicalLabel(IlaeClass c) {
    final st = c.subtype;
    if (st != null) return _subtypeLabels[st] ?? st;
    final onset = switch (c.onset) {
      Onset.focal => '局灶性起源',
      Onset.generalized => '全面性起源',
      Onset.unknown => '起源不明',
    };
    final motor = switch (c.motor) {
      MotorClass.motor => '运动性',
      MotorClass.nonMotor => '非运动性',
      MotorClass.unknown => '',
    };
    final awareness = switch (c.awareness) {
      Awareness.aware => '（知觉保留）',
      Awareness.impaired => '（知觉受损）',
      Awareness.unknown => '',
    };
    return '$onset的$motor发作$awareness';
  }

  @override
  String confidenceLabel(ConfidenceLevel level) => switch (level) {
        ConfidenceLevel.none => '无',
        ConfidenceLevel.low => '低',
        ConfidenceLevel.medium => '中',
        ConfidenceLevel.high => '高',
      };

  @override
  String conflict(String code) => _conflicts[code] ?? code;

  // Regole del matcher. In cinese ogni ideogramma è un token: le parole
  // vuote e le negazioni di un carattere valgono come caratteri singoli.

  @override
  List<String> get negations =>
      const ['不', '没', '没有', '未', '无', '别', '从未', '并没有'];

  @override
  List<String> get stopWords => const [
        '的', '了', '着', '吗', '呢', '吧', '啊', '呀', //
        '我', '他', '她', '它', '很', '就', '都', '也', '是', '否',
      ];

  /// Nota: il tokenizzatore attuale controlla le parole di confine solo
  /// nelle parole alfabetiche, non nei token ideografici: oggi questa voce
  /// non ha effetto (la punteggiatura ，。； separa comunque le frasi).
  /// Solo "但": "但是", "可是", "不过" metterebbero 是/不 fra i confini se
  /// il controllo venisse esteso carattere per carattere.
  @override
  List<String> get boundaryWords => const ['但'];

  @override
  List<String> get negationStoppers => const ['之后', '再'];

  /// "不记得是否…": 是/否 sono parole vuote, quindi segnano il dubbio.
  @override
  List<String> get doubtMarkers => const ['是否'];
}
