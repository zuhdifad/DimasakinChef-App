#!/bin/sh
# Re-decode the original APK into 01-rebuildable-project (smali + res + manifest).
# WARNING: overwrites 01-rebuildable-project, so any edits there are lost.
set -e
. "$(dirname "$0")/env.sh"
"$JAVA" -jar "$APKTOOL" d "$ORIGINAL_APK" -o "$PROJECT_DIR" -f
echo "Decoded to $PROJECT_DIR"
