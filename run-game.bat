@echo off
setlocal EnableDelayedExpansion

set "JAVA_HOME=C:\Program Files\Android\Android Studio\jbr"
set "SDK=C:\Users\Erdi\AppData\Local\Android\Sdk"
set "ADB=%SDK%\platform-tools\adb.exe"
set "EMULATOR=%SDK%\emulator\emulator.exe"
cd /d "%~dp0"

echo.
echo === Orb Link Launcher ===
echo.

if not exist "%ADB%" (
    echo ERROR: adb not found at %ADB%
    echo Install Android Studio SDK Platform-Tools first.
    pause
    exit /b 1
)

"%ADB%" devices 2>nul | findstr /R "device$" >nul
if %errorlevel%==0 goto install

echo No phone/emulator detected.
if not exist "%EMULATOR%" (
    echo ERROR: emulator not found at %EMULATOR%
    echo Start Pixel 8 from Android Studio: Tools -^> Device Manager
    pause
    exit /b 1
)

echo Starting Pixel 8 emulator...
start "Pixel 8" "%EMULATOR%" -avd Pixel_8
echo Waiting for emulator to boot (about 1-2 minutes)...
"%ADB%" wait-for-device

:wait_boot
set "BOOT="
for /f "delims=" %%i in ('"%ADB%" shell getprop sys.boot_completed 2^>nul') do set "BOOT=%%i"
if not "!BOOT!"=="1" (
    ping -n 4 127.0.0.1 >nul
    goto wait_boot
)
echo Emulator is ready.

:install
echo Building, installing, and opening Orb Link...
call gradlew.bat :app:installAndRunDebug --no-daemon
if errorlevel 1 (
    echo.
    echo Build or install failed. Read the error above.
    pause
    exit /b 1
)

echo.
echo Done. Orb Link should be open on your device.
pause
