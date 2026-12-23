import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:path_provider/path_provider.dart';

/// Il plugin `printing` scrive il PDF da condividere in `<cache>/share/` e
/// non lo cancella. Il report contiene dati sanitari in chiaro: lo togliamo
/// appena possibile (al ritorno nell'app dopo la condivisione) e, per
/// sicurezza, a ogni avvio. Solo file locali, nessuna rete.
class SharedPdfCleanup {
  const SharedPdfCleanup._();

  /// Sottocartella della cache usata da `Printing.sharePdf` su Android.
  static const shareSubdir = 'share';

  /// Cancella i PDF rimasti nella cartella di condivisione. Non lancia mai.
  static Future<void> purge() async {
    if (kIsWeb) return;
    try {
      final cache = await getTemporaryDirectory();
      await purgeIn(Directory('${cache.path}/$shareSubdir'));
    } catch (e) {
      debugPrint('Aura: pulizia PDF condivisi non riuscita (${e.runtimeType})');
    }
  }

  static AppLifecycleListener? _pending;

  /// Da chiamare subito dopo `Printing.sharePdf`: la condivisione apre
  /// un'altra app; quando si torna in Aura il PDF è già stato passato e si
  /// cancella.
  static void purgeOnNextResume() {
    if (kIsWeb || _pending != null) return;
    _pending = AppLifecycleListener(onResume: () {
      _pending?.dispose();
      _pending = null;
      purge();
    });
  }

  /// Cancella i `.pdf` in [dir] (testabile senza plugin).
  @visibleForTesting
  static Future<int> purgeIn(Directory dir) async {
    if (!await dir.exists()) return 0;
    var removed = 0;
    await for (final f in dir.list()) {
      if (f is File && f.path.toLowerCase().endsWith('.pdf')) {
        await f.delete();
        removed++;
      }
    }
    return removed;
  }
}
