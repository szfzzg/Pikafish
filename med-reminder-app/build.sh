#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
SDK="${ANDROID_SDK:-/tmp/android-sdk}"
BT="$SDK/bt34/android-14"
PLATFORM="$SDK/platform34/android-34/android.jar"
APP="$ROOT/app"
BUILD="$ROOT/build"
OUT="$ROOT/MedReminder-v1.2.0.apk"

rm -rf "$BUILD"
mkdir -p "$BUILD/compiled" "$BUILD/classes" "$BUILD/dex" "$BUILD/gen"

echo "== compile resources"
"$BT/aapt2" compile --dir "$APP/res" -o "$BUILD/compiled/resources.zip"

echo "== link resources"
"$BT/aapt2" link \
  -o "$BUILD/base.apk" \
  -I "$PLATFORM" \
  --manifest "$APP/AndroidManifest.xml" \
  --java "$BUILD/gen" \
  --min-sdk-version 26 \
  --target-sdk-version 34 \
  -R "$BUILD/compiled/resources.zip" \
  --auto-add-overlay

echo "== compile java"
find "$APP/src" "$BUILD/gen" -name '*.java' > "$BUILD/sources.txt"
javac --release 8 -g:none -classpath "$PLATFORM" -d "$BUILD/classes" @"$BUILD/sources.txt"

echo "== dex"
find "$BUILD/classes" -name '*.class' > "$BUILD/classes.txt"
java -cp /tmp/r8.jar com.android.tools.r8.D8 \
  --min-api 26 --lib "$PLATFORM" --output "$BUILD/dex" @"$BUILD/classes.txt"

echo "== package"
cd "$BUILD"
cp base.apk unsigned.apk
zip -qj unsigned.apk dex/classes.dex
"$BT/zipalign" -f 4 unsigned.apk aligned.apk
cd "$ROOT"

echo "== sign"
KEYSTORE="$ROOT/keystore.jks"
if [ ! -f "$KEYSTORE" ]; then
  keytool -genkeypair -storetype JKS -keystore "$KEYSTORE" -alias medreminder \
    -keyalg RSA -keysize 2048 -validity 10000 \
    -storepass medreminder123 -keypass medreminder123 \
    -dname "CN=MedReminder,O=Personal,C=CN"
fi
"$BT/apksigner" sign \
  --ks "$KEYSTORE" \
  --ks-key-alias medreminder \
  --ks-pass pass:medreminder123 \
  --key-pass pass:medreminder123 \
  --out "$OUT" \
  "$BUILD/aligned.apk"

echo "== verify"
"$BT/apksigner" verify --print-certs "$OUT"
"$BT/aapt2" dump badging "$OUT" | head -16
ls -lh "$OUT"
