#!/bin/sh
# Rebuild 01-rebuildable-project into a signed, installable APK.
#
#   ./tools/build.sh    ->  build/DimasakinChef-V2-mod.apk
#
# Edit res/layout/*.xml, res/values/*.xml or smali/**/*.smali first, then run this.
set -e
. "$(dirname "$0")/env.sh"
cd "$PROJ"
mkdir -p build

echo "[1/3] Building with apktool..."
"$JAVA" -jar "$APKTOOL" b "$PROJECT_DIR" -o build/unsigned.apk

echo "[2/3] Signing with apksigner (v1 + v2)..."
"$JAVA" -jar "$APKSIGNER" sign \
  --ks "$KEYSTORE" \
  --ks-pass "pass:$KEY_PASS" \
  --key-pass "pass:$KEY_PASS" \
  --ks-key-alias "$KEY_ALIAS" \
  --out build/DimasakinChef-V2-mod.apk \
  build/unsigned.apk

echo "[3/3] Verifying signature..."
"$JAVA" -jar "$APKSIGNER" verify --print-certs build/DimasakinChef-V2-mod.apk

echo
echo "Done: $PROJ/build/DimasakinChef-V2-mod.apk"
echo "Install with: adb install -r build/DimasakinChef-V2-mod.apk"
