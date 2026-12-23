/// Testo libero → descrittori (e fattori di contesto) **suggeriti**.
///
/// Motore deterministico in Dart puro: nessuna rete, nessun modello statistico.
/// Confronta il testo dell'utente (o del testimone) con i `synonyms` curati a
/// mano in `descriptor_catalog.dart` / `context_factors.dart`. Il risultato è
/// solo una lista di proposte: l'utente conferma sempre, il matcher non
/// seleziona nulla da solo e non classifica.
///
/// Passi:
/// 1. normalizzazione: minuscole, accenti tolti, apostrofi/trattini come spazi;
///    la punteggiatura forte delimita le frasi (serve alla negazione);
/// 2. parole vuote (articoli, preposizioni, ausiliari) ignorate, radice leggera
///    (vocale finale tolta) per coprire maschile/femminile/plurale;
/// 3. sinonimi multi-parola cercati in sequenza, tollerando una parola in mezzo;
/// 4. a parità di testo vince l'espressione più lunga ("prima irrigidito poi
///    scosse" assorbe "irrigidito" e "scosse");
/// 5. negazioni semplici ("non", "senza", "nessun", "mai"…) poco prima della
///    corrispondenza escludono il descrittore ("non ho perso conoscenza").
///
/// **Lingue.** Sinonimi, negazioni e parole vuote vengono da
/// `domainStringsFor(languageCode)`. Le regole di normalizzazione dipendono
/// dalla lingua dei testi effettivamente usati (`DomainStrings.languageCode`):
/// - `it`: le regole sopra, invariate (radice leggera, accenti latini tolti);
/// - `zh`: niente spazi, ogni ideogramma è un token e il confronto è per
///   sottostringa esatta (nessuna parola in mezzo);
/// - `ar`: via harakat e tatweel; alef أ إ آ ٱ → ا, ى → ي, ة → ه;
/// - `uk`: minuscole, ґ → г, apostrofi tolti (unificati);
/// - `bn`: via i segni a larghezza zero (ZWJ, ZWNJ…);
/// - le altre lingue: minuscole e accenti latini tolti, senza radice.
/// Le chiavi proposte e la classificazione non cambiano con la lingua.
library;

import '../data/context_factors.dart';
import '../data/descriptor_catalog.dart';
import '../i18n/domain_strings.dart';

/// Un descrittore proposto a partire dal testo libero.
class MatchSuggestion {
  final String descriptorKey;

  /// 0..1: quanto la corrispondenza è specifica (espressioni lunghe pesano di
  /// più). Non è una probabilità e non dice nulla sulla diagnosi.
  final double score;

  /// Il frammento del testo dell'utente che ha prodotto la proposta.
  final String matchedTerm;

  const MatchSuggestion({
    required this.descriptorKey,
    required this.score,
    required this.matchedTerm,
  });

  @override
  String toString() =>
      'MatchSuggestion($descriptorKey, ${score.toStringAsFixed(2)}, "$matchedTerm")';
}

/// Un fattore di contesto proposto a partire dal testo libero.
class ContextSuggestion {
  final String factorKey;
  final double score;
  final String matchedTerm;

  const ContextSuggestion({
    required this.factorKey,
    required this.score,
    required this.matchedTerm,
  });

  @override
  String toString() =>
      'ContextSuggestion($factorKey, ${score.toStringAsFixed(2)}, "$matchedTerm")';
}

class DescriptorMatcher {
  /// [languageCode]: lingua del testo libero (default italiano).
  /// [strings]: testi di dominio da usare al posto di
  /// `domainStringsFor(languageCode)` (per i test o per lingue di prova).
  const DescriptorMatcher({this.languageCode = 'it', this.strings});

  final String languageCode;
  final DomainStrings? strings;

  _Engines get _engines =>
      _Engines.of(strings ?? domainStringsFor(languageCode));

  /// Descrittori suggeriti per [text], ordinati per punteggio decrescente
  /// (a parità: ordine di comparsa nel testo). [families], se dato, limita la
  /// ricerca a quelle famiglie del catalogo (es. solo 'Corpo' e 'Coscienza').
  List<MatchSuggestion> match(
    String text, {
    int limit = 8,
    Set<String>? families,
  }) {
    if (limit <= 0) return const [];
    final hits = _engines.descriptors.run(text, families: families);
    return [
      for (final h in hits.take(limit))
        MatchSuggestion(
          descriptorKey: h.key,
          score: h.score,
          matchedTerm: h.matchedTerm,
        ),
    ];
  }

  /// Chiavi dei descrittori che il testo **nega** esplicitamente ("non ho
  /// perso conoscenza" → {'fainted'}). Utile alla UI per non preselezionarli.
  Set<String> negatedKeys(String text, {Set<String>? families}) =>
      _engines.descriptors.negated(text, families: families);

  /// Fattori di contesto suggeriti per [text] ("avevo dormito poco" →
  /// 'sleep_short'). Stesse regole di [match].
  List<ContextSuggestion> matchContextFactors(String text, {int limit = 5}) {
    if (limit <= 0) return const [];
    final hits = _engines.context.run(text);
    return [
      for (final h in hits.take(limit))
        ContextSuggestion(
          factorKey: h.key,
          score: h.score,
          matchedTerm: h.matchedTerm,
        ),
    ];
  }

  /// Normalizzazione italiana esposta per i test e per la UI
  /// (evidenziazione): minuscole, accenti tolti, solo lettere/cifre separate
  /// da uno spazio.
  static String normalize(String text) => normalizeFor(text, 'it');

  /// Come [normalize], con le regole della lingua [languageCode] (vedi
  /// l'intestazione del file). In `zh` gli ideogrammi restano separati da
  /// uno spazio, uno per token.
  static String normalizeFor(String text, String languageCode) {
    final lang =
        _LangRules.of(domainStringsFor(languageCode), rulesCode: languageCode);
    return lang
        .tokenize(text)
        .where((t) => !t.isBoundary)
        .map((t) => t.norm)
        .join(' ');
  }
}

// ---------------------------------------------------------------------------
// Implementazione

/// Motori compilati per un insieme di testi di dominio (uno per lingua),
/// costruiti alla prima richiesta e poi riusati.
class _Engines {
  final _MatchEngine descriptors;
  final _MatchEngine context;
  _Engines(this.descriptors, this.context);

  static final Map<DomainStrings, _Engines> _cache = {};

  static _Engines of(DomainStrings s) => _cache.putIfAbsent(s, () {
        final lang = _LangRules.of(s);
        return _Engines(
          _MatchEngine(lang, [
            for (final d in descriptorCatalog)
              _Source(d.key, d.family, s.descriptorSynonyms(d.key)),
          ]),
          _MatchEngine(lang, [
            for (final f in contextFactorCatalog)
              _Source(f.key, f.family, s.contextSynonyms(f.key)),
          ]),
        );
      });
}

/// Quante parole di contenuto, al massimo, fra la negazione e l'espressione.
const int _negationWindow = 3;

/// In `zh` i token sono ideogrammi: la finestra si misura in caratteri.
const int _negationWindowChars = 6;

const Map<String, String> _fold = {
  'à': 'a', 'á': 'a', 'â': 'a', 'ä': 'a', 'ã': 'a', 'å': 'a', //
  'è': 'e', 'é': 'e', 'ê': 'e', 'ë': 'e', //
  'ì': 'i', 'í': 'i', 'î': 'i', 'ï': 'i', //
  'ò': 'o', 'ó': 'o', 'ô': 'o', 'ö': 'o', 'õ': 'o', //
  'ù': 'u', 'ú': 'u', 'û': 'u', 'ü': 'u', //
  'ç': 'c', 'ñ': 'n',
};

/// Arabo: alef con hamza/madda/wasla → alef; alef maqsura → ya; ta marbuta →
/// ha. Così "إغماء" e "اغماء" coincidono.
const Map<int, int> _arabicFold = {
  0x0623: 0x0627, 0x0625: 0x0627, 0x0622: 0x0627, 0x0671: 0x0627, //
  0x0649: 0x064A, 0x0629: 0x0647,
};

/// Punteggiatura forte: delimita le frasi (serve alla negazione). Include
/// quella cinese, araba e il danda bengalese.
const String _sentencePunctuationIt = '.,;:!?\n()[]"«»…';
const String _sentencePunctuation = '$_sentencePunctuationIt。，、；：！？（）「」『』،؛؟।॥';

/// Marche a larghezza zero (ZWSP, ZWNJ, ZWJ, BOM) e segno di direzione.
bool _isZeroWidth(int u) =>
    u == 0x200B ||
    u == 0x200C ||
    u == 0x200D ||
    u == 0xFEFF ||
    u == 0x200E ||
    u == 0x200F;

/// Harakat arabe (fatha, damma, kasra, shadda, sukun, tanwin…), alef
/// sovrascritta e tatweel: si tolgono.
bool _isArabicDiacritic(int u) =>
    (u >= 0x064B && u <= 0x065F) || u == 0x0670 || u == 0x0640;

bool _isApostrophe(int u) =>
    u == 0x27 || u == 0x2019 || u == 0x2018 || u == 0x02BC || u == 0x02BB;

/// Ideogrammi CJK (blocchi principali, estensione A, compatibilità).
bool _isHan(int u) =>
    (u >= 0x4E00 && u <= 0x9FFF) ||
    (u >= 0x3400 && u <= 0x4DBF) ||
    (u >= 0xF900 && u <= 0xFAFF);

/// Lettera o cifra in uno degli alfabeti delle lingue dell'app (senza
/// dipendere dalle categorie Unicode, non disponibili in Dart puro).
bool _isUnicodeWordChar(int u) {
  if ((u >= 0x61 && u <= 0x7a) || (u >= 0x30 && u <= 0x39)) return true;
  if (u >= 0x41 && u <= 0x5a) return true;
  if (u >= 0xC0 && u <= 0x24F) return u != 0xD7 && u != 0xF7; // latino
  if (u >= 0x370 && u <= 0x52F) return true; // greco, cirillico
  if (u >= 0x600 && u <= 0x6FF) {
    // arabo, esclusa la punteggiatura (، ؛ ؟ ٪ ٫ ٬ ٭ ۔)
    return !(u == 0x60C ||
        u == 0x61B ||
        u == 0x61F ||
        (u >= 0x66A && u <= 0x66D) ||
        u == 0x6D4);
  }
  if (u >= 0x750 && u <= 0x77F) return true; // arabo supplementare
  if (u >= 0x8A0 && u <= 0x8FF) return true; // arabo esteso
  if (u >= 0x980 && u <= 0x9FF) return true; // bengalese
  if (_isHan(u)) return true;
  if (u >= 0x3040 && u <= 0x30FF) return true; // kana
  if (u >= 0xAC00 && u <= 0xD7AF) return true; // hangul
  return false;
}

/// Regole di una lingua: normalizzazione e parole funzionali.
class _LangRules {
  /// Regole storiche italiane: solo a-z/0-9 dopo gli accenti, radice leggera.
  final bool italian;

  /// `zh`: ogni ideogramma è un token, confronto per sottostringa.
  final bool hanChars;
  final String code;
  final Set<String> stopWords;
  final Set<String> boundaryWords;
  final Set<String> negationStoppers;
  final Set<String> doubtMarkers;

  /// Negazioni di un solo token.
  final Set<String> negators;

  /// Negazioni di più token (es. "没有" in cinese, "did not"), come
  /// sequenze di forme normalizzate.
  final List<List<String>> multiNegators;

  _LangRules._(
      this.code,
      this.italian,
      this.hanChars,
      this.stopWords,
      this.boundaryWords,
      this.negationStoppers,
      this.doubtMarkers,
      this.negators,
      this.multiNegators);

  static final Map<DomainStrings, _LangRules> _cache = {};

  /// [rulesCode] forza la lingua delle regole (per [DescriptorMatcher.normalizeFor]);
  /// di default si usa quella dei testi.
  static _LangRules of(DomainStrings s, {String? rulesCode}) {
    final code = rulesCode ?? s.languageCode;
    if (rulesCode != null && rulesCode != s.languageCode) {
      return _build(s, code);
    }
    return _cache.putIfAbsent(s, () => _build(s, code));
  }

  static _LangRules _build(DomainStrings s, String code) {
    final bare = _LangRules._(code, code == 'it', code == 'zh', const {},
        const {}, const {}, const {}, const {}, const []);
    List<String> norms(String w) => [
          for (final t in bare.tokenize(w))
            if (!t.isBoundary) t.norm,
        ];
    Set<String> single(List<String> words) => {
          for (final w in words) ...norms(w),
        };
    final negSingle = <String>{};
    final negMulti = <List<String>>[];
    for (final n in s.negations) {
      final parts = norms(n);
      if (parts.length == 1) {
        negSingle.add(parts.single);
      } else if (parts.length > 1) {
        negMulti.add(parts);
      }
    }
    return _LangRules._(
      code,
      code == 'it',
      code == 'zh',
      single(s.stopWords),
      single(s.boundaryWords),
      single(s.negationStoppers),
      single(s.doubtMarkers),
      negSingle,
      negMulti,
    );
  }

  String _stemOf(String w) => italian ? _stem(w) : w;

  /// Divide il testo in token normalizzati. Gli indici `start`/`end` restano
  /// riferiti al testo originale (servono per `matchedTerm`).
  List<_Token> tokenize(String text) {
    final tokens = <_Token>[];
    final buf = StringBuffer();
    var wordStart = -1;
    var wordEnd = -1;

    void flush() {
      if (buf.isEmpty) return;
      final w = buf.toString();
      buf.clear();
      if (boundaryWords.contains(w)) {
        tokens.add(_Token(w, w, wordStart, wordEnd, isBoundary: true));
      } else {
        tokens.add(_Token(w, _stemOf(w), wordStart, wordEnd,
            isStop: stopWords.contains(w)));
      }
      wordStart = -1;
    }

    if (italian) {
      // Comportamento storico, invariato.
      for (var i = 0; i < text.length; i++) {
        final raw = text[i].toLowerCase();
        final c = _fold[raw] ?? raw;
        if (c.length == 1 && _isWordChar(c)) {
          if (wordStart < 0) wordStart = i;
          wordEnd = i + 1;
          buf.write(c);
        } else {
          flush();
          if (_sentencePunctuationIt.contains(raw)) {
            tokens.add(_Token('', '', i, i + 1, isBoundary: true));
          }
        }
      }
      flush();
    } else {
      var i = 0;
      while (i < text.length) {
        final u = text.codeUnitAt(i);
        // Coppie surrogate: carattere intero.
        final isPair = u >= 0xD800 &&
            u <= 0xDBFF &&
            i + 1 < text.length &&
            text.codeUnitAt(i + 1) >= 0xDC00 &&
            text.codeUnitAt(i + 1) <= 0xDFFF;
        final len = isPair ? 2 : 1;
        final ch = text.substring(i, i + len);
        final next = i + len;
        if (_isZeroWidth(u) ||
            (code == 'ar' && _isArabicDiacritic(u)) ||
            (code == 'uk' && _isApostrophe(u))) {
          // Segni che non separano le parole: si saltano.
          i = next;
          continue;
        }
        var c = ch.toLowerCase();
        c = _fold[c] ?? c;
        if (code == 'ar' && c.length == 1) {
          final f = _arabicFold[c.codeUnitAt(0)];
          if (f != null) c = String.fromCharCode(f);
        }
        if (code == 'uk' && c == 'ґ') c = 'г';
        final cu = c.codeUnitAt(0);
        if (hanChars && _isHan(cu)) {
          // Ideogramma: token a sé.
          flush();
          tokens.add(_Token(c, c, i, next, isStop: stopWords.contains(c)));
        } else if (isPair || _isUnicodeWordChar(cu)) {
          if (wordStart < 0) wordStart = i;
          wordEnd = next;
          buf.write(c);
        } else {
          flush();
          if (_sentencePunctuation.contains(ch)) {
            tokens.add(_Token('', '', i, next, isBoundary: true));
          }
        }
        i = next;
      }
      flush();
    }

    var ci = 0;
    for (final t in tokens) {
      if (!t.isBoundary && !t.isStop) t.contentIndex = ci++;
    }
    return tokens;
  }

  bool isNegator(String norm) => negators.contains(norm);

  /// Vero se una negazione di più token termina al token [r].
  bool multiNegationEndsAt(List<_Token> tokens, int r) {
    for (final n in multiNegators) {
      if (r - n.length + 1 < 0) continue;
      var ok = true;
      for (var k = 0; k < n.length; k++) {
        final t = tokens[r - n.length + 1 + k];
        if (t.isBoundary || t.norm != n[k]) {
          ok = false;
          break;
        }
      }
      if (ok) return true;
    }
    return false;
  }

  int get negationWindow => hanChars ? _negationWindowChars : _negationWindow;
}

bool _isWordChar(String c) {
  final u = c.codeUnitAt(0);
  return (u >= 0x61 && u <= 0x7a) || (u >= 0x30 && u <= 0x39);
}

/// Radice leggera (solo italiano): toglie la vocale finale alle parole di
/// almeno 4 lettere, così "irrigidito/irrigidita/irrigiditi" coincidono.
String _stem(String w) {
  if (w.length < 4) return w;
  const vowels = 'aeiou';
  return vowels.contains(w[w.length - 1]) ? w.substring(0, w.length - 1) : w;
}

class _Token {
  final String norm;
  final String stem;
  final int start;
  final int end;
  final bool isBoundary;
  final bool isStop;

  /// Indice fra i soli token di contenuto, -1 se non è contenuto.
  int contentIndex = -1;

  _Token(this.norm, this.stem, this.start, this.end,
      {this.isBoundary = false, this.isStop = false});
}

class _Source {
  final String key;
  final String family;
  final List<String> synonyms;
  const _Source(this.key, this.family, this.synonyms);
}

class _Pattern {
  final String key;
  final String family;
  final List<String> stems;
  final int order;
  const _Pattern(this.key, this.family, this.stems, this.order);
}

class _Candidate {
  final _Pattern pattern;

  /// Estremi (inclusi) fra i token di contenuto.
  final int from;
  final int to;
  final int gaps;
  bool negated = false;
  _Candidate(this.pattern, this.from, this.to, this.gaps);

  int get length => pattern.stems.length;

  double get score =>
      (0.5 + 0.12 * (length > 4 ? 4 : length) - 0.08 * gaps).clamp(0.1, 1.0);

  bool strictlyContains(_Candidate o) =>
      length > o.length && from <= o.from && to >= o.to;
}

class _Hit {
  final String key;
  final double score;
  final String matchedTerm;
  final int firstPosition;
  final int order;
  const _Hit(
      this.key, this.score, this.matchedTerm, this.firstPosition, this.order);
}

class _MatchEngine {
  final List<_Pattern> _patterns;

  final _LangRules _lang;

  _MatchEngine(this._lang, List<_Source> sources)
      : _patterns = _compile(_lang, sources);

  static List<_Pattern> _compile(_LangRules lang, List<_Source> sources) {
    final out = <_Pattern>[];
    final seen = <String>{};
    var order = 0;
    for (final s in sources) {
      for (final syn in s.synonyms) {
        final stems = [
          for (final t in lang.tokenize(syn))
            if (t.contentIndex >= 0) t.stem,
        ];
        if (stems.isEmpty) continue;
        if (!seen.add('${s.key}|${stems.join(' ')}')) continue;
        out.add(_Pattern(s.key, s.family, stems, order));
      }
      order++;
    }
    return out;
  }

  /// Corrispondenze accettate (dopo la regola "vince la più lunga"), con il
  /// flag di negazione già calcolato.
  (List<_Token>, List<_Token>, List<_Candidate>) _resolve(String text,
      {Set<String>? families}) {
    final tokens = _lang.tokenize(text);
    final content = [
      for (final t in tokens)
        if (t.contentIndex >= 0) t,
    ];
    if (content.isEmpty) return (tokens, content, const []);

    // 1. Tutte le corrispondenze possibili.
    final candidates = <_Candidate>[];
    for (final p in _patterns) {
      if (families != null && !families.contains(p.family)) continue;
      for (var i = 0; i < content.length; i++) {
        if (content[i].stem != p.stems.first) continue;
        var j = i;
        var gaps = 0;
        var ok = true;
        for (var k = 1; k < p.stems.length; k++) {
          if (j + 1 < content.length && content[j + 1].stem == p.stems[k]) {
            j += 1;
          } else if (!_lang.hanChars &&
              j + 2 < content.length &&
              !_lang.isNegator(content[j + 1].norm) &&
              content[j + 2].stem == p.stems[k]) {
            j += 2;
            gaps++;
          } else {
            ok = false;
            break;
          }
        }
        if (ok) candidates.add(_Candidate(p, i, j, gaps));
      }
    }
    if (candidates.isEmpty) return (tokens, content, const []);

    // 2. Vince l'espressione più lunga che contiene le altre.
    candidates.sort((a, b) {
      var c = b.length.compareTo(a.length);
      if (c != 0) return c;
      c = a.gaps.compareTo(b.gaps);
      if (c != 0) return c;
      c = a.from.compareTo(b.from);
      if (c != 0) return c;
      return a.pattern.order.compareTo(b.pattern.order);
    });
    final accepted = <_Candidate>[];
    for (final c in candidates) {
      if (accepted.any((a) => a.strictlyContains(c))) continue;
      if (accepted.any((a) =>
          a.pattern.key == c.pattern.key && a.from <= c.from && a.to >= c.to)) {
        continue;
      }
      accepted.add(c);
    }

    // 3. Negazione: guarda indietro, nella stessa frase, fino a
    //    `negationWindow` parole di contenuto (caratteri in cinese).
    final coveredBy =
        List<List<_Candidate>>.generate(content.length, (_) => []);
    for (final a in accepted) {
      for (var i = a.from; i <= a.to; i++) {
        coveredBy[i].add(a);
      }
    }
    for (final a in accepted) {
      final startRaw = tokens.indexOf(content[a.from]);
      var seen = 0;
      var seenWhether = false; // "non ricordo SE…" → incertezza
      for (var r = startRaw - 1; r >= 0; r--) {
        final t = tokens[r];
        if (t.isBoundary) break;
        if (t.isStop) {
          if (_lang.doubtMarkers.contains(t.norm)) seenWhether = true;
          continue;
        }
        if (_lang.negationStoppers.contains(t.norm)) break;
        final others = coveredBy[t.contentIndex].where((o) => o != a);
        if (others.isNotEmpty) {
          // La parola appartiene a un'altra espressione ("non rispondeva"):
          // la negazione è già sua, salvo un "se" dubitativo in mezzo.
          a.negated = seenWhether;
          break;
        }
        if (_lang.isNegator(t.norm) || _lang.multiNegationEndsAt(tokens, r)) {
          a.negated = true;
          break;
        }
        if (++seen >= _lang.negationWindow) break;
      }
    }
    return (tokens, content, accepted);
  }

  List<_Hit> run(String text, {Set<String>? families}) {
    final (_, content, accepted) = _resolve(text, families: families);
    if (accepted.isEmpty) return const [];

    final negatedKeys = {
      for (final a in accepted)
        if (a.negated) a.pattern.key,
    };
    final byKey = <String, List<_Candidate>>{};
    for (final a in accepted) {
      if (negatedKeys.contains(a.pattern.key)) continue;
      byKey.putIfAbsent(a.pattern.key, () => []).add(a);
    }

    final hits = <_Hit>[];
    byKey.forEach((key, list) {
      list.sort((a, b) {
        final c = b.score.compareTo(a.score);
        return c != 0 ? c : a.from.compareTo(b.from);
      });
      final best = list.first;
      final mentions = {for (final c in list) c.from}.length;
      final score = (best.score + 0.05 * (mentions - 1)).clamp(0.0, 1.0);
      final first = list.map((c) => c.from).reduce((x, y) => x < y ? x : y);
      final term =
          text.substring(content[best.from].start, content[best.to].end);
      hits.add(_Hit(key, score, term, first, best.pattern.order));
    });
    hits.sort((a, b) {
      var c = b.score.compareTo(a.score);
      if (c != 0) return c;
      c = a.firstPosition.compareTo(b.firstPosition);
      if (c != 0) return c;
      return a.order.compareTo(b.order);
    });
    return hits;
  }

  Set<String> negated(String text, {Set<String>? families}) {
    final (_, _, accepted) = _resolve(text, families: families);
    return {
      for (final a in accepted)
        if (a.negated) a.pattern.key,
    };
  }
}
