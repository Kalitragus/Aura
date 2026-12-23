#!/bin/sh
# Unisce i frammenti ARB italiani e rigenera lib/l10n/gen.
# Usa un lock (mkdir è atomico) perché più agenti possono lanciarlo insieme.
set -e
cd "$(dirname "$0")/.."
LOCK=.dart_tool/l10n.lock
i=0
until mkdir "$LOCK" 2>/dev/null; do
  i=$((i+1)); [ $i -gt 120 ] && { echo "lock $LOCK bloccato: rimuovilo se nessuno sta generando"; exit 1; }
  sleep 1
done
trap 'rmdir "$LOCK"' EXIT
dart run tool/merge_arb.dart
flutter gen-l10n
