#!/usr/bin/env bash
set -euo pipefail

# Requires JDK 17+, Android SDK platform 35, and Android build-tools 35.0.0.
ROOT="$(cd "$(dirname "$0")" && pwd)"
SDK="${ANDROID_HOME:-${ANDROID_SDK_ROOT:-}}"
: "${SDK:?Set ANDROID_HOME to your Android SDK directory}"
TOOLS="$SDK/build-tools/35.0.0"
PLATFORM="$SDK/platforms/android-35/android.jar"
OUT="${APK_BUILD_DIR:-$ROOT/build}"
KEYSTORE="${ANDROID_DEBUG_KEYSTORE:-$HOME/.android/debug.keystore}"
mkdir -p "$OUT/compiled" "$OUT/generated" "$OUT/classes" "$OUT/dex" "$(dirname "$KEYSTORE")"

"$TOOLS/aapt2" compile --dir "$ROOT/res" -o "$OUT/compiled/resources.zip"
"$TOOLS/aapt2" link -o "$OUT/resources.apk" -I "$PLATFORM" \
    --manifest "$ROOT/AndroidManifest.xml" --java "$OUT/generated" "$OUT/compiled/resources.zip"
mapfile -t SOURCES < <(find "$ROOT/src" "$OUT/generated" -name '*.java' -type f)
javac --release 8 -classpath "$PLATFORM" -d "$OUT/classes" "${SOURCES[@]}"
jar cf "$OUT/classes.jar" -C "$OUT/classes" .
"$TOOLS/d8" --lib "$PLATFORM" --min-api 23 --output "$OUT/dex" "$OUT/classes.jar"
cp "$OUT/resources.apk" "$OUT/unsigned.apk"
(cd "$OUT/dex" && zip -q "$OUT/unsigned.apk" classes*.dex)
"$TOOLS/zipalign" -f -p 4 "$OUT/unsigned.apk" "$OUT/aligned.apk"
if ! test -f "$KEYSTORE"; then
    keytool -genkeypair -keystore "$KEYSTORE" -storepass android -keypass android \
        -alias androiddebugkey -keyalg RSA -keysize 2048 -validity 10000 \
        -dname 'CN=Android Debug,O=Android,C=US' >/dev/null 2>&1
fi
"$TOOLS/apksigner" sign --ks "$KEYSTORE" --ks-key-alias androiddebugkey \
    --ks-pass pass:android --key-pass pass:android --out "$OUT/SAFESPAN-AI.apk" "$OUT/aligned.apk"
"$TOOLS/apksigner" verify --verbose "$OUT/SAFESPAN-AI.apk"
"$TOOLS/aapt2" dump badging "$OUT/SAFESPAN-AI.apk"
printf '\nAPK ready: %s\n' "$OUT/SAFESPAN-AI.apk"