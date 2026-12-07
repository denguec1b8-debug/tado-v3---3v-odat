@echo off
title Generatore APK Android - tado Energy Cockpit v3
echo ========================================================
echo   Generazione progetto Android Capacitor per APK
echo ========================================================
where node >nul 2>nul
if %errorlevel% neq 0 (
    echo [ERRORE] Node.js non trovato. Installalo da https://nodejs.org/
    echo Oppure carica questa cartella su GitHub per compilare l'APK online senza installare nulla!
    pause
    exit /b
)
call npm install
call npx cap add android
call npx cap sync android
cd android
call gradlew.bat assembleDebug
if exist app\build\outputs\apk\debug\app-debug.apk (
    copy app\build\outputs\apk\debug\app-debug.apk ..\TadoEnergyCockpit_v3.apk
    echo.
    echo [OK] APK creato con successo: TadoEnergyCockpit_v3.apk
) else (
    echo [!] Per compilare localmente serve Android SDK / Android Studio, oppure usa GitHub Actions incluso nello ZIP.
)
pause
