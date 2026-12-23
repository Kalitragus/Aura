import 'package:flutter_test/flutter_test.dart';
import 'package:aura/data/context_factors.dart';
import 'package:aura/data/descriptor_catalog.dart';
import 'package:aura/engine/text_matcher.dart';
import 'package:aura/i18n/domain_it.dart';

void main() {
  const matcher = DescriptorMatcher();
  List<String> keys(String text, {Set<String>? families}) => matcher
      .match(text, families: families)
      .map((s) => s.descriptorKey)
      .toList();

  group('catalogo', () {
    test('ogni descrittore ha almeno un sinonimo', () {
      for (final d in descriptorCatalog) {
        expect(d.synonyms, isNotEmpty, reason: d.key);
      }
    });

    test('ogni sinonimo, scritto da solo, propone il proprio descrittore', () {
      for (final d in descriptorCatalog) {
        for (final s in d.synonyms) {
          expect(keys(s, families: {d.family}), contains(d.key),
              reason: '"$s" → ${d.key}');
        }
      }
    });

    test('fattori di contesto: almeno 10, chiavi uniche, lookup', () {
      expect(contextFactorCatalog.length, greaterThanOrEqualTo(10));
      final ks = contextFactorCatalog.map((f) => f.key).toSet();
      expect(ks.length, contextFactorCatalog.length);
      expect(contextFactorByKey('sleep_short')?.label, 'Ho dormito poco');
      expect(contextFactorByKey('non_esiste'), isNull);
    });

    test('ogni sinonimo di contesto propone il proprio fattore', () {
      for (final f in contextFactorCatalog) {
        for (final s in f.synonyms) {
          expect(
              matcher.matchContextFactors(s, limit: 20).map((c) => c.factorKey),
              contains(f.key),
              reason: '"$s" → ${f.key}');
        }
      }
    });
  });

  group('degradazione', () {
    test('input vuoto o solo punteggiatura → nessun suggerimento', () {
      expect(matcher.match(''), isEmpty);
      expect(matcher.match('   '), isEmpty);
      expect(matcher.match('... ?! ,,'), isEmpty);
      expect(matcher.match('il la di e'), isEmpty);
      expect(matcher.matchContextFactors(''), isEmpty);
    });

    test('limit rispettato, limit 0 → vuoto', () {
      const text = 'odore strano, déjà vu, paura, formicolio, luci, fischio, '
          'confuso, morso la lingua, bagnato, si è irrigidito';
      expect(matcher.match(text, limit: 3).length, 3);
      expect(matcher.match(text, limit: 0), isEmpty);
    });

    test('deterministico: stesso testo, stesso risultato', () {
      const text = 'si è irrigidito, fissava il vuoto e poi era confuso';
      expect(matcher.match(text).toString(), matcher.match(text).toString());
    });
  });

  group('normalizzazione', () {
    test('accenti, maiuscole e apostrofi', () {
      expect(
          DescriptorMatcher.normalize("Déjà-VU, c'è  PIÙ"), 'deja vu c e piu');
      expect(keys('DÉJÀ VU'), contains('deja_vu'));
      expect(keys('deja vu'), contains('deja_vu'));
      expect(keys("Un po' confuso"), contains('confusion_mild'));
    });

    test('maschile / femminile / plurale', () {
      expect(keys('si è irrigidita'), contains('stiffening'));
      expect(keys('erano irrigiditi'), contains('stiffening'));
      expect(keys('sono svenuta'), contains('fainted'));
    });

    test('matchedTerm riporta le parole dell\'utente', () {
      final s = matcher.match('Ieri sera si è IRRIGIDITO tutto').first;
      expect(s.descriptorKey, 'stiffening');
      expect(s.matchedTerm, 'IRRIGIDITO');
    });
  });

  group('negazione', () {
    test('"non ho perso conoscenza" esclude fainted', () {
      expect(keys('non ho perso conoscenza'), isNot(contains('fainted')));
      expect(matcher.negatedKeys('non ho perso conoscenza'), {'fainted'});
      expect(keys('ho perso conoscenza'), contains('fainted'));
    });

    test('senza / nessuna / mai', () {
      expect(keys('è caduto senza irrigidirsi'), isNot(contains('stiffening')));
      expect(keys('nessuna scossa'), isNot(contains('jerking_rhythmic')));
      expect(keys('non si è mai irrigidito'), isNot(contains('stiffening')));
    });

    test('la negazione non oltrepassa la frase', () {
      final k = keys('Non ha perso conoscenza. Poi si è irrigidito');
      expect(k, contains('stiffening'));
      expect(k, isNot(contains('fainted')));
      final k2 = keys('non tremava ma era rigido');
      expect(k2, contains('stiffening'));
      expect(k2, isNot(contains('jerking_rhythmic')));
    });

    test('"non rispondeva" è un segno, non una negazione del seguito', () {
      final k = keys('non rispondeva e si è irrigidito');
      expect(k, containsAll(['unresponsive_to_name', 'stiffening']));
    });

    test('"non ricordo se…" non propone ciò che è incerto', () {
      final k = keys('non ricordo se mi sono morso la lingua');
      expect(k, contains('confusion_memory_gap'));
      expect(k, isNot(contains('tongue_bite')));
    });
  });

  group('frasi da testimone', () {
    test('racconto in terza persona', () {
      final k = keys('Fissava il vuoto, non rispondeva se lo chiamavo, '
          'masticava e toccava i vestiti. Dopo era confuso.');
      expect(
          k,
          containsAll([
            'staring_blank',
            'unresponsive_to_name',
            'automatisms',
            'post_confusion',
          ]));
    });

    test('tonico-clonica: l\'espressione lunga assorbe le parti', () {
      final k = keys('si è irrigidito e poi ha avuto scosse, '
          'si è morso la lingua');
      expect(k.first, 'stiffen_then_jerk');
      expect(k, contains('tongue_bite'));
      expect(k, isNot(contains('stiffening')));
      expect(k, isNot(contains('jerking_rhythmic')));
    });

    test('filtro per famiglia', () {
      final k = keys('era confusa dopo', families: {'Dopo'});
      expect(k, ['post_confusion']);
    });

    test('punteggi in 0..1 e ordinati', () {
      final s = matcher.match('si è irrigidito poi scosse, morso la lingua, '
          'odore strano, confuso');
      for (final m in s) {
        expect(m.score, inInclusiveRange(0.0, 1.0));
      }
      for (var i = 1; i < s.length; i++) {
        expect(s[i - 1].score, greaterThanOrEqualTo(s[i].score));
      }
    });
  });

  group('fattori di contesto', () {
    test('frase libera → fattori', () {
      final f = matcher
          .matchContextFactors('avevo dormito poco e saltato il pranzo, '
              'poi un po\' di vino')
          .map((c) => c.factorKey);
      expect(f, containsAll(['sleep_short', 'missed_meal', 'alcohol']));
    });

    test('negazione anche sul contesto', () {
      final f = matcher
          .matchContextFactors('non ho bevuto alcolici')
          .map((c) => c.factorKey);
      expect(f, isNot(contains('alcohol')));
    });
  });

  group('lingue', () {
    List<String> keysIn(DescriptorMatcher m, String text) =>
        m.match(text).map((s) => s.descriptorKey).toList();

    test('default italiano: stesso risultato con languageCode esplicito', () {
      const text = 'non ho perso conoscenza ma tremavo tutto, poi confuso';
      expect(const DescriptorMatcher(languageCode: 'it').match(text).toString(),
          matcher.match(text).toString());
      // Lingua senza testi: si usano quelli italiani, con le regole italiane.
      expect(const DescriptorMatcher(languageCode: 'xx').match(text).toString(),
          matcher.match(text).toString());
    });

    group('cinese (testi di prova)', () {
      const zh = DescriptorMatcher(languageCode: 'zh', strings: _FakeZh());

      test('confronto per sottostringa, senza spazi', () {
        expect(keysIn(zh, '我晕倒了'), contains('fainted'));
        expect(keysIn(zh, '突然身体僵硬'), contains('stiffening'));
        expect(zh.match('他晕倒了').single.matchedTerm, '晕倒');
      });

      test('parole vuote saltate dentro l\'espressione', () {
        expect(keysIn(zh, '我失去了意识'), contains('fainted'));
      });

      test('nessuna parola in mezzo: solo sottostringhe esatte', () {
        expect(keysIn(zh, '失去很多意识'), isNot(contains('fainted')));
      });

      test('negazioni di uno o più caratteri', () {
        expect(zh.negatedKeys('我没有失去意识'), contains('fainted'));
        expect(keysIn(zh, '我没有失去意识'), isNot(contains('fainted')));
        expect(zh.negatedKeys('不抽搐'), contains('jerking_rhythmic'));
        // La punteggiatura cinese chiude la frase e la negazione.
        expect(keysIn(zh, '我没有晕倒，但是身体僵硬'), contains('stiffening'));
        expect(zh.negatedKeys('我没有晕倒，身体僵硬'), {'fainted'});
      });

      test('fattori di contesto', () {
        expect(zh.matchContextFactors('昨晚睡得少').map((c) => c.factorKey),
            contains('sleep_short'));
      });
    });

    group('arabo (testi di prova)', () {
      const ar = DescriptorMatcher(languageCode: 'ar', strings: _FakeAr());

      test('harakat e tatweel ignorati', () {
        expect(keysIn(ar, 'فَقَدْتُ الوَعْيَ'), contains('fainted'));
        expect(keysIn(ar, 'فقـــدت الوعي'), contains('fainted'));
      });

      test('alef, alef maqsura e ta marbuta unificati', () {
        // sinonimo "إغماء", testo con alef semplice
        expect(keysIn(ar, 'اغماء'), contains('fainted'));
        // sinonimo "رعشة قوية", testo con ha finale
        expect(keysIn(ar, 'رعشه قويه'), contains('jerking_rhythmic'));
        // sinonimo "تصلب على", testo con ya
        expect(keysIn(ar, 'تصلب علي'), contains('stiffening'));
      });

      test('negazione e punteggiatura araba', () {
        expect(ar.negatedKeys('ما فقدت الوعي'), contains('fainted'));
        expect(keysIn(ar, 'ما فقدت الوعي، رعشة قوية'), ['jerking_rhythmic']);
      });

      test('nessuna radice italiana: la vocale finale latina conta', () {
        expect(DescriptorMatcher.normalizeFor('Test', 'ar'), 'test');
      });
    });

    group('normalizzazione per lingua', () {
      test('arabo', () {
        expect(DescriptorMatcher.normalizeFor('أَإِآ ـــى ة', 'ar'), 'ااا ي ه');
      });

      test('ucraino: minuscole, ґ → г, apostrofi unificati', () {
        expect(DescriptorMatcher.normalizeFor('Ґанок М’ЯКИЙ', 'uk'),
            'ганок мякий');
        expect(DescriptorMatcher.normalizeFor("м'який", 'uk'),
            DescriptorMatcher.normalizeFor('мʼякий', 'uk'));
      });

      test('bengalese: segni a larghezza zero tolti', () {
        expect(DescriptorMatcher.normalizeFor('ক\u200Dষ\u200Cা', 'bn'), 'কষা');
      });

      test('cinese: un token per ideogramma, punteggiatura come confine', () {
        expect(DescriptorMatcher.normalizeFor('晕倒。头痛', 'zh'), '晕 倒 头 痛');
      });

      test('italiano invariato', () {
        expect(DescriptorMatcher.normalizeFor("Déjà-VU, c'è", 'it'),
            DescriptorMatcher.normalize("Déjà-VU, c'è"));
      });
    });
  });
}

/// Testi di dominio di prova in cinese: solo per il matcher, non sono
/// traduzioni dell'app.
class _FakeZh extends DomainStringsIt {
  const _FakeZh();

  @override
  String get languageCode => 'zh';

  static const _syn = {
    'fainted': ['失去意识', '晕倒'],
    'stiffening': ['身体僵硬'],
    'jerking_rhythmic': ['抽搐'],
  };

  @override
  List<String> descriptorSynonyms(String key) => _syn[key] ?? const [];

  @override
  List<String> contextSynonyms(String key) =>
      key == 'sleep_short' ? const ['睡得少'] : const [];

  @override
  List<String> get negations => const ['不', '没有', '没'];

  @override
  List<String> get stopWords => const ['了', '我', '他'];

  @override
  List<String> get boundaryWords => const [];

  @override
  List<String> get negationStoppers => const [];

  @override
  List<String> get doubtMarkers => const [];
}

/// Testi di dominio di prova in arabo: solo per il matcher.
class _FakeAr extends DomainStringsIt {
  const _FakeAr();

  @override
  String get languageCode => 'ar';

  static const _syn = {
    'fainted': ['فقدت الوعي', 'إغماء'],
    'jerking_rhythmic': ['رعشة قوية'],
    'stiffening': ['تصلب على'],
  };

  @override
  List<String> descriptorSynonyms(String key) => _syn[key] ?? const [];

  @override
  List<String> contextSynonyms(String key) => const [];

  @override
  List<String> get negations => const ['ما', 'لم', 'لا'];

  @override
  List<String> get stopWords => const [];

  @override
  List<String> get boundaryWords => const ['لكن'];

  @override
  List<String> get negationStoppers => const ['ثم'];

  @override
  List<String> get doubtMarkers => const [];
}
