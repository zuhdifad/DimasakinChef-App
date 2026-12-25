#!/bin/sh
# Recreate readable Java sources from the original APK using jadx.
# Writes to a fresh folder so the curated 02-java-source is never overwritten.
set -e
. "$(dirname "$0")/env.sh"
cd "$PROJ"
OUT="02-java-source-rerun"
rm -rf "$OUT"
"$JADX" -d "$OUT" -j 4 "$ORIGINAL_APK"
echo "Java sources written to $PROJ/$OUT"
