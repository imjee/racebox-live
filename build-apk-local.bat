@echo off
echo === RaceBox LIVE v3.0 — Build APK Windows ===
call npm install --no-audit --no-fund || goto :err
if not exist android (call npx cap add android || goto :err)
copy /Y android-config\AndroidManifest.xml android\app\src\main\AndroidManifest.xml
if not exist android\app\src\main\java\com\jeesssiixx\raceboxlive mkdir android\app\src\main\java\com\jeesssiixx\raceboxlive
copy /Y android-config\MainActivity.java android\app\src\main\java\com\jeesssiixx\raceboxlive\MainActivity.java
for %%D in (mipmap-mdpi mipmap-hdpi mipmap-xhdpi mipmap-xxhdpi mipmap-xxxhdpi) do (
  if exist android\app\src\main\res\%%D (
    copy /Y www\icon-512.png android\app\src\main\res\%%D\ic_launcher.png
    copy /Y www\icon-512.png android\app\src\main\res\%%D\ic_launcher_round.png
    copy /Y www\icon-maskable-512.png android\app\src\main\res\%%D\ic_launcher_foreground.png
  )
)
call npx cap sync android || goto :err
cd android
call gradlew.bat assembleDebug || goto :err
echo === SELESAI! APK: android\app\build\outputs\apk\debug\app-debug.apk ===
pause
exit /b 0
:err
echo Build gagal. Pastikan Node.js 20, Java 17, dan Android SDK sudah terpasang.
pause
exit /b 1