#!/usr/bin/env bash
set -euo pipefail
shopt -s nullglob

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$ROOT"

MODE="${1:-release}"
case "$MODE" in
  debug)   EXTRA=(--debuggable); SUFFIX="-debug" ;;
  release) EXTRA=();             SUFFIX="" ;;
  *) echo "Uso: $0 [debug|release]" >&2; exit 2 ;;
esac

VERSION="$(awk '/versionName:/{print $2}' apk/apktool.yml | tr -d "'\"")"
VERSION="${VERSION:-2.3}"

# --- Android SDK -----------------------------------------------------------
SDK="${ANDROID_HOME:-${ANDROID_SDK_ROOT:-}}"
if [ -z "$SDK" ]; then
  for dir in "$HOME/android-sdk" /opt/android-sdk; do
    if [ -d "$dir/platforms" ]; then SDK="$dir"; break; fi
  done
fi
[ -n "$SDK" ] || { echo "Android SDK no encontrado (exporta ANDROID_HOME)" >&2; exit 1; }

if [ -z "${PLATFORM_JAR:-}" ]; then
  for dir in "$SDK"/platforms/android-36 "$SDK"/platforms/android-*; do
    [ -f "$dir/android.jar" ] && PLATFORM_JAR="$dir/android.jar" && break
  done
fi
[ -f "${PLATFORM_JAR:-}" ] || { echo "android.jar no encontrado" >&2; exit 1; }

if [ -z "${BUILD_TOOLS:-}" ]; then
  for dir in $(ls -d "$SDK"/build-tools/* 2>/dev/null | sort -Vr); do
    BUILD_TOOLS="$dir"; break
  done
fi
[ -d "${BUILD_TOOLS:-}" ] || { echo "build-tools no encontrado" >&2; exit 1; }

D8="${D8:-$BUILD_TOOLS/d8}"
AAPT2="${AAPT2:-}"
if [ -z "$AAPT2" ]; then
  for dir in $(ls -d "$SDK"/build-tools/* 2>/dev/null | sort -Vr); do
    if [ -x "$dir/aapt2" ] && "$dir/aapt2" version >/dev/null 2>&1; then
      AAPT2="$dir/aapt2"; break
    fi
  done
fi
[ -n "$AAPT2" ] || { echo "aapt2 no encontrado (exporta AAPT2=/ruta/a/aapt2)" >&2; exit 1; }

ZIPALIGN="${ZIPALIGN:-$(command -v zipalign || echo "$BUILD_TOOLS/zipalign")}"
APKSIGNER="${APKSIGNER:-$(command -v apksigner || echo "$BUILD_TOOLS/apksigner")}"
BAKSMALI="${BAKSMALI:-$(command -v baksmali || true)}"
[ -n "$BAKSMALI" ] || { echo "baksmali no encontrado" >&2; exit 1; }

if [ -n "${APKTOOL_JAR:-}" ]; then
  APKTOOL=(java -jar "$APKTOOL_JAR")
elif [ -f "$HOME/apktool_3.0.3.jar" ]; then
  APKTOOL=(java -jar "$HOME/apktool_3.0.3.jar")
else
  APKTOOL=(apktool)
fi

# --- Compile widget sources to smali --------------------------------------
BUILD="$ROOT/build"
rm -rf "$BUILD/classes" "$BUILD/classes-dex" "$BUILD/dex" "$BUILD/smali-out" "$BUILD/gen"
mkdir -p "$BUILD/classes" "$BUILD/classes-dex/com/focus/launcher" "$BUILD/dex" "$BUILD/gen"

python3 tools/gen_r.py

javac -source 8 -target 8 -Xlint:-options \
  -classpath "$PLATFORM_JAR" \
  -d "$BUILD/classes" \
  src/com/focus/launcher/*.java \
  stubs/com/focus/launcher/*.java \
  "$BUILD/gen/com/focus/launcher/R.java"

for cls in FocusWidgetHost WidgetsStore WidgetsTool WidgetPickerActivity WidgetLongPressLayout; do
  cp "$BUILD/classes/com/focus/launcher/$cls.class" "$BUILD/classes-dex/com/focus/launcher/"
  for inner in "$BUILD/classes/com/focus/launcher/$cls"\$*.class; do
    cp "$inner" "$BUILD/classes-dex/com/focus/launcher/"
  done
done

"$D8" --min-api 26 --lib "$PLATFORM_JAR" --output "$BUILD/dex" \
  $(find "$BUILD/classes-dex" -name '*.class')
"$BAKSMALI" d "$BUILD/dex/classes.dex" -o "$BUILD/smali-out"

SMALI_DIR="$ROOT/apk/smali/com/focus/launcher"
rm -f "$SMALI_DIR"/FocusWidgetHost*.smali \
      "$SMALI_DIR"/WidgetsStore*.smali \
      "$SMALI_DIR"/WidgetsTool*.smali \
      "$SMALI_DIR"/WidgetPickerActivity*.smali \
      "$SMALI_DIR"/WidgetLongPressLayout*.smali
cp "$BUILD/smali-out/com/focus/launcher/"*.smali "$SMALI_DIR/"

# --- Assemble and sign -----------------------------------------------------
"${APKTOOL[@]}" b apk -o "$BUILD/Focus-$VERSION$SUFFIX-unaligned.apk" \
  --aapt "$AAPT2" "${EXTRA[@]}" -f > "$BUILD/build-$MODE.log" 2>&1
"$ZIPALIGN" -p -f 4 "$BUILD/Focus-$VERSION$SUFFIX-unaligned.apk" \
  "$BUILD/Focus-$VERSION$SUFFIX-aligned.apk"

KEYSTORE="${KEYSTORE:-$ROOT/keystore/focus.keystore}"
KS_PASS="${KS_PASS:-android}"
KEY_ALIAS="${KEY_ALIAS:-androiddebugkey}"
KEY_PASS="${KEY_PASS:-android}"
if [ ! -f "$KEYSTORE" ]; then
  mkdir -p "$(dirname "$KEYSTORE")"
  keytool -genkeypair -keystore "$KEYSTORE" -storepass "$KS_PASS" \
    -alias "$KEY_ALIAS" -keypass "$KEY_PASS" -keyalg RSA -keysize 2048 \
    -validity 10000 -dname "CN=Android Debug,O=Android,C=US" >/dev/null 2>&1
fi

DIST="$ROOT/dist"
mkdir -p "$DIST"
OUT="$DIST/Focus-$VERSION$SUFFIX.apk"
"$APKSIGNER" sign --ks "$KEYSTORE" --ks-key-alias "$KEY_ALIAS" \
  --ks-pass "pass:$KS_PASS" --key-pass "pass:$KEY_PASS" \
  --out "$OUT" "$BUILD/Focus-$VERSION$SUFFIX-aligned.apk"
"$APKSIGNER" verify --print-certs "$OUT" | head -4
ls -lh "$OUT"
