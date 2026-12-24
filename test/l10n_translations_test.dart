// Controlli automatici sulle traduzioni ARB (docs/RIFACIMENTO.md §8.2, §10).
//
// - segnaposto: stessi nomi dell'italiano;
// - testi clinici: ogni numero dell'italiano (112, 5 minuti, dosi…) compare
//   anche nella traduzione (cifre occidentali o arabo-indiche);
// - disclaimer e termini fissi: se il glossario della lingua li definisce,
//   la traduzione li contiene alla lettera;
// - ogni lingua ha tutte le chiavi.
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

const languages = ['en', 'ar', 'uk', 'fr', 'es'];

Map<String, dynamic> readArb(String lang) =>
    jsonDecode(File('lib/l10n/app_$lang.arb').readAsStringSync())
        as Map<String, dynamic>;

Iterable<String> messageKeys(Map<String, dynamic> arb) =>
    arb.keys.where((k) => !k.startsWith('@'));

/// Nomi dei segnaposto, anche dentro i messaggi ICU.
Set<String> placeholders(String msg) {
  final out = <String>{};
  for (final m in RegExp(r'\{\s*([A-Za-z_]\w*)\s*[,}]').allMatches(msg)) {
    out.add(m.group(1)!);
  }
  return out;
}

/// Numeri, con le cifre arabo-indiche (٠-٩) normalizzate.
Set<String> numbers(String msg) {
  final buf = StringBuffer();
  for (final r in msg.runes) {
    if (r >= 0x0660 && r <= 0x0669) {
      buf.writeCharCode(0x30 + r - 0x0660);
    } else if (r >= 0x06F0 && r <= 0x06F9) {
      buf.writeCharCode(0x30 + r - 0x06F0);
    } else {
      buf.writeCharCode(r);
    }
  }
  // Le parti ICU "=1{" non sono numeri del testo.
  final text = buf.toString().replaceAll(RegExp(r'=\d+\s*\{'), '{');
  return RegExp(r'\d+').allMatches(text).map((m) => m.group(0)!).toSet();
}

void main() {
  final it = readArb('it');
  final clinical = {
    for (final k in messageKeys(it))
      if (((it['@$k'] as Map?)?['description'] as String? ?? '')
          .contains('TESTO CLINICO'))
        k,
  };

  for (final lang in languages) {
    group('traduzioni $lang', () {
      final tr = readArb(lang);

      test('nessuna chiave sconosciuta', () {
        for (final k in messageKeys(tr)) {
          expect(it.containsKey(k), isTrue, reason: '$lang: chiave $k');
        }
      });

      test('nessuna chiave mancante', () {
        expect(messageKeys(it).toSet().difference(messageKeys(tr).toSet()),
            isEmpty);
      });

      test('stessi segnaposto dell\'italiano', () {
        for (final k in messageKeys(tr)) {
          expect(placeholders(tr[k] as String), placeholders(it[k] as String),
              reason: '$lang: $k');
        }
      });

      test('testi clinici: numeri e tempi conservati', () {
        for (final k in messageKeys(tr).where(clinical.contains)) {
          // I rami espliciti `=N{…}` dell'italiano possono diventare forme
          // CLDR con il segnaposto (es. one{{n} …}): le cifre dentro non
          // sono richieste alla lettera.
          final source = (it[k] as String).replaceAll(_explicitBranch, '');
          final missing =
              numbers(source).difference(numbers(tr[k] as String));
          expect(missing, isEmpty, reason: '$lang: $k perde $missing');
        }
      });

      test('nessuna parola rimasta in un\'altra lingua', () {
        for (final k in messageKeys(tr)) {
          // Restano solo le parole mostrate: via ICU e segnaposto.
          final shown = (tr[k] as String)
              .replaceAll(_icuKeyword, ' ')
              .replaceAll(RegExp(r'\{\w+\}'), ' ');
          if (lang == 'uk' || lang == 'ar') {
            final latin = RegExp(r'[A-Za-zÀ-ÿ]+')
                .allMatches(shown)
                .map((m) => m.group(0)!)
                .toSet()
                .difference(const {'Aura', 'SOS', 'SMS', 'PDF', 'OK'});
            expect(latin, isEmpty, reason: '$lang: $k contiene $latin');
          }
          if (lang == 'en') {
            expect(RegExp('[À-ÿ¿¡]').hasMatch(shown), isFalse,
                reason: 'en: $k: $shown');
          }
          // Una frase identica all'italiano non è stata tradotta.
          if (shown.trim().split(RegExp(r'\s+')).length >= 3 &&
              RegExp('[a-z]{4}').hasMatch(shown)) {
            expect(tr[k], isNot(it[k]), reason: '$lang: $k non tradotta');
          }
        }
      });

      test('glossario fisso rispettato', () {
        final f = File('lib/l10n/glossary/glossary_$lang.json');
        if (!f.existsSync()) return;
        final glossary =
            (jsonDecode(f.readAsStringSync()) as Map).cast<String, String>();
        for (final k in messageKeys(tr)) {
          final src = (it[k] as String).toLowerCase();
          for (final e in glossary.entries) {
            if (src.contains(e.key.toLowerCase())) {
              expect(tr[k] as String, contains(e.value),
                  reason: '$lang: $k deve usare "${e.value}"');
            }
          }
        }
      });
    });
  }
}

final _explicitBranch = RegExp(r'=\d+\{(?:[^{}]|\{[^{}]*\})*\}');

final _icuKeyword = RegExp(
    r'\{\w+, plural,|=\d+(?=\{)|\b(?:zero|one|two|few|many|other)(?=\{)');
