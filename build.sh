#!/usr/bin/env sh
# Build Frosted HD Dark 2 without Gradle, using aapt2/d8/apksigner.
# Requires: aapt2, d8, apksigner, javac (17+), keytool, python3 and an Android SDK.
set -e
cd "$(dirname "$0")"

VERSION_CODE="${VERSION_CODE:-6}"
VERSION_NAME="${VERSION_NAME:-2.0.4}"
MIN_SDK="${MIN_SDK:-24}"
TARGET_SDK="${TARGET_SDK:-34}"

SDK="${ANDROID_SDK_ROOT:-${ANDROID_HOME:-/data/user/0/ai.antigem/files/usr/var/lib/proot-distro/containers/ubuntu/rootfs/root/android-sdk}}"
ANDROID_JAR="${ANDROID_JAR:-$SDK/platforms/android-35/android.jar}"

if [ ! -f "$ANDROID_JAR" ]; then
    echo "android.jar not found: $ANDROID_JAR" >&2
    echo "Set ANDROID_SDK_ROOT or ANDROID_JAR to a valid Android SDK." >&2
    exit 1
fi
for tool in aapt2 d8 apksigner javac keytool python3; do
    command -v "$tool" >/dev/null 2>&1 || { echo "Missing tool: $tool" >&2; exit 1; }
done

SRC=app/src/main
OUT=build
rm -rf "$OUT"
mkdir -p "$OUT/compiled" "$OUT/gen" "$OUT/classes" "$OUT/dex"

# aapt2 needs a package attribute (AGP normally injects it).
sed 's|<manifest xmlns:android="http://schemas.android.com/apk/res/android">|<manifest xmlns:android="http://schemas.android.com/apk/res/android" package="com.frostglass.dark108">|' \
    "$SRC/AndroidManifest.xml" > "$OUT/AndroidManifest.xml"

aapt2 compile --dir "$SRC/res" -o "$OUT/compiled/res.zip"
aapt2 link -o "$OUT/base.apk" -I "$ANDROID_JAR" \
    --manifest "$OUT/AndroidManifest.xml" -A "$SRC/assets" \
    --java "$OUT/gen" --min-sdk-version "$MIN_SDK" --target-sdk-version "$TARGET_SDK" \
    --version-code "$VERSION_CODE" --version-name "$VERSION_NAME" "$OUT/compiled/res.zip"

javac -source 17 -target 17 -cp "$ANDROID_JAR" -d "$OUT/classes" \
    "$OUT/gen/com/frostglass/dark108/R.java" \
    "$SRC/java/com/frostglass/dark108/MainActivity.java"

d8 --lib "$ANDROID_JAR" --min-api "$MIN_SDK" --output "$OUT/dex" $(find "$OUT/classes" -name '*.class')
(cd "$OUT/dex" && zip -X -0 ../base.apk classes.dex)

python3 zipalign.py "$OUT/base.apk" "$OUT/aligned.apk"

if [ ! -f debug.keystore ]; then
    echo "debug.keystore not found; generating one (the resulting APK will have a new signature)." >&2
    keytool -genkeypair -keystore debug.keystore -storepass android \
        -alias androiddebugkey -keypass android -keyalg RSA -keysize 2048 \
        -validity 10000 -dname "CN=Android Debug,O=Android,C=US" -noprompt
fi

APK="$OUT/Frosted HD Dark 2 IconPack from G1itched.apk"
apksigner sign --ks debug.keystore --ks-pass pass:android --key-pass pass:android \
    --v4-signing-enabled false --min-sdk-version "$MIN_SDK" --out "$APK" "$OUT/aligned.apk"
apksigner verify "$APK"
echo "Built $APK"
