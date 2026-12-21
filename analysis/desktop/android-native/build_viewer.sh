#!/bin/bash
# Build, package and install the native desktop viewer APK.
set -euo pipefail
DEV=/home/ahmed/projects/android-native
NDK=$(ls -d "$DEV"/android-ndk-r* | head -1)
TOOL=$NDK/toolchains/llvm/prebuilt/linux-x86_64/bin
GLUE=$NDK/sources/android/native_app_glue
BT=$(find "$DEV" -maxdepth 3 -name aapt2 -printf '%h\n' | head -1)
FRAMEWORK=$DEV/framework-res.apk
cd "$DEV"

rm -rf out
mkdir -p out/apk/lib/armeabi-v7a

"$TOOL/armv7a-linux-androideabi21-clang" -shared -fPIC -O2 \
    -o out/apk/lib/armeabi-v7a/libdesktopview.so \
    viewer/main.c "$GLUE/android_native_app_glue.c" -I"$GLUE" \
    -landroid -lEGL -lGLESv2 -llog -u ANativeActivity_onCreate

"$BT/aapt2" link -o out/base.apk -I "$FRAMEWORK" \
    --manifest viewer/AndroidManifest.xml \
    --min-sdk-version 21 --target-sdk-version 30
(cd out/apk && zip -q -r ../base.apk lib)
"$BT/zipalign" -f 4 out/base.apk out/aligned.apk
"$BT/apksigner" sign --ks "$DEV/debug.keystore" --ks-pass pass:android \
    --key-pass pass:android --ks-key-alias androiddebugkey \
    --out out/desktopview.apk out/aligned.apk
adb install -r out/desktopview.apk
echo "packaged and installed"
