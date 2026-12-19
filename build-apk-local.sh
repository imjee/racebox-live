#!/usr/bin/env bash
set -e
echo "=== RaceBox LIVE v3.0 — Build APK Lokal ==="
npm install --no-audit --no-fund
if [ ! -d "android" ]; then
  npx cap add android
fi
if [ -n "$ANDROID_HOME" ]; then
  echo "sdk.dir=$ANDROID_HOME" > android/local.properties
fi
cp android-config/AndroidManifest.xml android/app/src/main/AndroidManifest.xml
mkdir -p android/app/src/main/java/com/jeesssiixx/raceboxlive
cp android-config/MainActivity.java android/app/src/main/java/com/jeesssiixx/raceboxlive/MainActivity.java
for d in mipmap-mdpi mipmap-hdpi mipmap-xhdpi mipmap-xxhdpi mipmap-xxxhdpi; do
  if [ -d "android/app/src/main/res/$d" ]; then
    cp www/icon-512.png "android/app/src/main/res/$d/ic_launcher.png"
    cp www/icon-512.png "android/app/src/main/res/$d/ic_launcher_round.png"
    cp www/icon-maskable-512.png "android/app/src/main/res/$d/ic_launcher_foreground.png"
  fi
done
if [ -f "android/app/src/main/res/values/ic_launcher_background.xml" ]; then
  sed -i 's/#FFFFFF/#070709/gi' android/app/src/main/res/values/ic_launcher_background.xml
fi
npx cap sync android
cd android && chmod +x gradlew && ./gradlew assembleDebug
echo "=== SELESAI! APK: android/app/build/outputs/apk/debug/app-debug.apk ==="