@echo off
setlocal
cd /d "%~dp0"
echo =====================================
echo       StreamHub IPTV APK Builder
echo =====================================
where java >nul 2>nul || (echo Java is required. Install Android Studio and its bundled JDK.& pause& exit /b 1)
where gradle >nul 2>nul || (echo Gradle was not found. Open this project in Android Studio and let it install the Gradle build tools.& pause& exit /b 1)
gradle assembleDebug
if errorlevel 1 (echo Build failed. Open this folder in Android Studio and review the Gradle error.& pause& exit /b 1)
echo.
echo APK created at:
echo %CD%\app\build\outputs\apk\debug\app-debug.apk
pause
