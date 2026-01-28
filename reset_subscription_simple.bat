@echo off
echo Resetting subscription to free version...

REM Clear Flutter app data directories
echo Clearing Flutter app data...

REM Clear common Windows app data locations
if exist "%APPDATA%\com.example.letscook" (
    echo Found app data in APPDATA, deleting...
    rmdir /s /q "%APPDATA%\com.example.letscook"
    echo ✅ Cleared APPDATA directory
)

if exist "%LOCALAPPDATA%\com.example.letscook" (
    echo Found app data in LOCALAPPDATA, deleting...
    rmdir /s /q "%LOCALAPPDATA%\com.example.letscook"
    echo ✅ Cleared LOCALAPPDATA directory
)

REM Clear Flutter specific directories
if exist "%APPDATA%\letscook" (
    echo Found letscook data in APPDATA, deleting...
    rmdir /s /q "%APPDATA%\letscook"
    echo ✅ Cleared letscook APPDATA directory
)

if exist "%LOCALAPPDATA%\letscook" (
    echo Found letscook data in LOCALAPPDATA, deleting...
    rmdir /s /q "%LOCALAPPDATA%\letscook"
    echo ✅ Cleared letscook LOCALAPPDATA directory
)

REM Clear registry entries
echo Clearing Flutter registry entries...
reg delete "HKEY_CURRENT_USER\Software\Flutter" /f >nul 2>&1
if %errorlevel% equ 0 (
    echo ✅ Cleared Flutter registry entries
) else (
    echo ℹ️  No Flutter registry entries found
)

echo.
echo ✅ Subscription reset complete!
echo ✅ You can now test the purchase flow
echo 🔄 Please restart the app to see the free state
echo.
pause