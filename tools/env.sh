#!/bin/sh
# Shared paths for the Dimasakin Chef V2 decompiled project.
# Source this from other scripts: . "$(dirname "$0")/env.sh"
PROJ="$(cd "$(dirname "$0")/.." && pwd)"
export PROJ
export JAVA_HOME="$PROJ/tools/jdk/jdk-17.0.21.1+2/Contents/Home"
export JAVA="$JAVA_HOME/bin/java"
export APKTOOL="$PROJ/tools/apktool.jar"
export APKSIGNER="$PROJ/tools/apksigner.jar"
export JADX="$PROJ/tools/jadx/bin/jadx"
export KEYSTORE="$PROJ/tools/keys/dimasakin.keystore"
export KEY_ALIAS="dimasakin"
export KEY_PASS="dimasakin"
export ORIGINAL_APK="$PROJ/00-original-apk/DimasakinChef-V2-original.apk"
export PROJECT_DIR="$PROJ/01-rebuildable-project"
