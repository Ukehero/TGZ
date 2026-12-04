@echo off
chcp 65001 >nul
echo ======================================================
echo   위대한 짐바브웨(TGZ) 안드로이드 APK 자동 빌드
echo ======================================================
call npm install
if errorlevel 1 goto :error
if not exist "android" (
  call npx cap add android
)
call npx cap sync android
if errorlevel 1 goto :error
cd android
call gradlew.bat assembleDebug
if errorlevel 1 goto :error
echo 완료! android\app\build\outputs\apk\debug\app-debug.apk
pause
exit /b 0
:error
echo 빌드 실패. Node.js 20+ 및 Android SDK를 확인하거나 GitHub Actions를 이용하세요.
pause
exit /b 1
