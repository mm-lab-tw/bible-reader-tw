#!/bin/bash
# Build the Bible Reader APK without Gradle, using only the Android
# SDK build-tools (aapt2, d8, zipalign, apksigner) and a JDK.
#
# Required environment:
#   ANDROID_SDK_ROOT (or ANDROID_HOME)  path to your Android SDK
# Optional environment:
#   JAVA_HOME            path to a JDK (javac/keytool); PATH is used otherwise
#   BUILD_TOOLS_VERSION  build-tools version (default: 34.0.0)
#   ANDROID_PLATFORM     platform to compile against (default: android-34)
#   KEYSTORE             path to your own signing keystore
#   KEYSTORE_PASSWORD    keystore password (only read from the environment)
#   KEY_ALIAS            key alias inside the keystore (default: bible-reader)
#   KEY_PASSWORD         key password (default: same as KEYSTORE_PASSWORD)
#
# If KEYSTORE is not set, an unsigned APK is produced at
# build/bible-reader-unsigned.apk. Bring your own keystore to sign;
# never commit a keystore or passwords to the repository.
set -euo pipefail

PROJ="$(cd "$(dirname "$0")" && pwd)"
BUILD="$PROJ/build"

SDK="${ANDROID_SDK_ROOT:-${ANDROID_HOME:-}}"
if [ -z "$SDK" ]; then
  echo "error: set ANDROID_SDK_ROOT (or ANDROID_HOME) to your Android SDK path" >&2
  exit 1
fi
BT="$SDK/build-tools/${BUILD_TOOLS_VERSION:-34.0.0}"
ANDROID_JAR="$SDK/platforms/${ANDROID_PLATFORM:-android-34}/android.jar"
if [ -n "${JAVA_HOME:-}" ]; then
  export PATH="$JAVA_HOME/bin:$PATH"
fi

rm -rf "$BUILD"
mkdir -p "$BUILD/compiled" "$BUILD/classes" "$BUILD/dex"

# resources
"$BT/aapt2" compile --dir "$PROJ/res" -o "$BUILD/compiled/res.zip"
"$BT/aapt2" link -o "$BUILD/base.apk" \
  -I "$ANDROID_JAR" \
  --manifest "$PROJ/AndroidManifest.xml" \
  -A "$PROJ/assets" \
  "$BUILD/compiled/res.zip"

# java -> class -> dex
javac -encoding UTF-8 -source 8 -target 8 \
  -bootclasspath "$ANDROID_JAR" \
  -d "$BUILD/classes" \
  "$PROJ/src/app/mm/biblereader/MainActivity.java"
"$BT/d8" --lib "$ANDROID_JAR" --output "$BUILD/dex" \
  $(find "$BUILD/classes" -name "*.class")

# add dex to apk
cp "$BUILD/base.apk" "$BUILD/unsigned.apk"
(cd "$BUILD/dex" && zip -q "$BUILD/unsigned.apk" classes.dex)

# align
"$BT/zipalign" -f 4 "$BUILD/unsigned.apk" "$BUILD/aligned.apk"

if [ -n "${KEYSTORE:-}" ]; then
  : "${KEYSTORE_PASSWORD:?set KEYSTORE_PASSWORD when KEYSTORE is set}"
  export KEY_PASSWORD="${KEY_PASSWORD:-$KEYSTORE_PASSWORD}"
  "$BT/apksigner" sign \
    --ks "$KEYSTORE" \
    --ks-key-alias "${KEY_ALIAS:-bible-reader}" \
    --ks-pass "env:KEYSTORE_PASSWORD" \
    --key-pass "env:KEY_PASSWORD" \
    --out "$BUILD/bible-reader.apk" \
    "$BUILD/aligned.apk"
  rm -f "$BUILD/bible-reader.apk.idsig"
  echo "Built signed APK: build/bible-reader.apk"
else
  cp "$BUILD/aligned.apk" "$BUILD/bible-reader-unsigned.apk"
  echo "Built unsigned APK: build/bible-reader-unsigned.apk"
  echo "Set KEYSTORE and KEYSTORE_PASSWORD to produce a signed APK."
fi
