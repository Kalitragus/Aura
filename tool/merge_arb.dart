// Unisce i frammenti italiani lib/l10n/src/*_it.arb in lib/l10n/app_it.arb
// (template di gen-l10n). Ogni area della UI ha il suo frammento, così più
// persone/agenti possono estrarre testi in parallelo senza conflitti.
// Uso: dart run tool/merge_arb.dart   (meglio: tool/l10n.sh)
import 'dart:convert';
import 'dart:io';

void main() {
  final dir = Directory('lib/l10n/src');
  final files = dir
      .listSync()
      .whereType<File>()
      .where((f) => f.path.endsWith('_it.arb'))
      .toList()
    ..sort((a, b) => a.path.compareTo(b.path));
  final out = <String, dynamic>{'@@locale': 'it'};
  final owner = <String, String>{};
  var failed = false;
  for (final f in files) {
    final Map<String, dynamic> m;
    try {
      m = jsonDecode(f.readAsStringSync()) as Map<String, dynamic>;
    } on FormatException catch (e) {
      stderr.writeln('JSON non valido in ${f.path}: ${e.message}');
      failed = true;
      continue;
    }
    for (final e in m.entries) {
      if (e.key.startsWith('@@')) continue;
      if (owner.containsKey(e.key)) {
        stderr.writeln('Chiave duplicata "${e.key}" in ${f.path} '
            '(già in ${owner[e.key]})');
        failed = true;
        continue;
      }
      owner[e.key] = f.path;
      out[e.key] = e.value;
    }
  }
  if (failed) exit(1);
  File('lib/l10n/app_it.arb').writeAsStringSync(
      '${const JsonEncoder.withIndent('  ').convert(out)}\n');
  stdout.writeln('app_it.arb: ${owner.length} chiavi da ${files.length} file');
}
