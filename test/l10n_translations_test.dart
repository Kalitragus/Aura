// Controlli automatici sulle traduzioni ARB (docs/RIFACIMENTO.md §8.2, §10).
//
// - segnaposto: stessi nomi dell'italiano;
// - testi clinici: ogni numero dell'italiano (112, 5 minuti, dosi…) compare
//   anche nella traduzione (cifre occidentali o arabo-indiche);
// - disclaimer e termini fissi: se il glossario della lingua li definisce,
//   la traduzione li contiene alla lettera;
// - cinese: ogni carattere è nel font ridotto (sottoinsieme GB2312).
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

const languages = ['en', 'ar', 'uk', 'zh', 'bn'];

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

/// Numeri, con le cifre arabo-indiche (٠-٩) e bengalesi (০-৯) normalizzate.
Set<String> numbers(String msg) {
  final buf = StringBuffer();
  for (final r in msg.runes) {
    if (r >= 0x0660 && r <= 0x0669) {
      buf.writeCharCode(0x30 + r - 0x0660);
    } else if (r >= 0x06F0 && r <= 0x06F9) {
      buf.writeCharCode(0x30 + r - 0x06F0);
    } else if (r >= 0x09E6 && r <= 0x09EF) {
      buf.writeCharCode(0x30 + r - 0x09E6);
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

  test('cinese: ogni carattere è nel font ridotto', () {
    final allowed = File('assets/fonts/NotoSansSC-subset-unicodes.txt')
        .readAsStringSync()
        .split(RegExp(r'[,\s]+'))
        .where((s) => s.startsWith('U+'))
        .map((s) => int.parse(s.substring(2), radix: 16))
        .toSet();
    final zh = readArb('zh');
    for (final k in messageKeys(zh)) {
      for (final r in (zh[k] as String).runes) {
        if (r < 0x2E80) continue; // latino, cifre, segni: font di base
        expect(allowed.contains(r), isTrue,
            reason: 'zh: $k usa U+${r.toRadixString(16)} fuori dal font');
      }
    }
  });
}

final _explicitBranch = RegExp(r'=\d+\{(?:[^{}]|\{[^{}]*\})*\}');
