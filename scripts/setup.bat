@echo off
setlocal enabledelayedexpansion

echo 🍳 Welcome to LetsCook Setup!
echo ================================

REM Check if Flutter is installed
flutter --version >nul 2>&1
if errorlevel 1 (
    echo ❌ Flutter is not installed. Please install Flutter first:
    echo    https://docs.flutter.dev/get-started/install
    pause
    exit /b 1
)

echo ✅ Flutter found
flutter --version | findstr /C:"Flutter"

REM Install dependencies
echo.
echo 📦 Installing dependencies...
flutter pub get

REM Generate code
echo.
echo 🔧 Generating code...
flutter packages pub run build_runner build --delete-conflicting-outputs

REM Check for API keys
echo.
echo 🔑 Checking API key configuration...

if "%GEMINI_API_KEY%"=="" (
    echo ⚠️  GEMINI_API_KEY not found in environment variables
    echo    AI features will be disabled
    echo    Get your key at: https://makersuite.google.com/app/apikey
) else (
    echo ✅ Gemini API key configured
)

if "%REVENUE_CAT_API_KEY%"=="" (
    echo ⚠️  REVENUE_CAT_API_KEY not found in environment variables
    echo    Subscription features will be disabled
    echo    Get your key at: https://www.revenuecat.com/
) else (
    echo ✅ RevenueCat API key configured
)

if "%FIREBASE_API_KEY%"=="" (
    echo ⚠️  FIREBASE_API_KEY not found in environment variables
    echo    Using mock authentication
    echo    Set up Firebase at: https://console.firebase.google.com/
) else (
    echo ✅ Firebase API key configured
)

REM Create .env template if it doesn't exist
if not exist ".env.example" (
    echo.
    echo 📝 Creating .env.example template...
    (
        echo # LetsCook Environment Variables
        echo # Copy this file to .env and fill in your actual API keys
        echo.
        echo # Google Gemini AI API Key
        echo # Get it from: https://makersuite.google.com/app/apikey
        echo GEMINI_API_KEY=your_gemini_api_key_here
        echo.
        echo # RevenueCat API Key
        echo # Get it from: https://www.revenuecat.com/
        echo REVENUE_CAT_API_KEY=your_revenue_cat_api_key_here
        echo.
        echo # Firebase API Key ^(Optional^)
        echo # Get it from: https://console.firebase.google.com/
        echo FIREBASE_API_KEY=your_firebase_api_key_here
        echo.
        echo # Environment ^(development, staging, production^)
        echo ENVIRONMENT=development
    ) > .env.example
    echo ✅ Created .env.example template
)

REM Check if devices are available
echo.
echo 📱 Checking available devices...
flutter devices

echo.
echo 🎉 Setup complete!
echo.
echo Next steps:
echo 1. Set up your API keys ^(see .env.example^)
echo 2. Run the app with: flutter run
echo 3. For production builds, use: flutter build apk --release
echo.
echo For more information, see README.md
echo.
echo Happy cooking! 👨‍🍳👩‍🍳
echo.
pause