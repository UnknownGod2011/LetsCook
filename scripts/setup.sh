#!/bin/bash

# LetsCook Setup Script
# This script helps you set up the LetsCook Flutter app

set -e

echo "🍳 Welcome to LetsCook Setup!"
echo "================================"

# Check if Flutter is installed
if ! command -v flutter &> /dev/null; then
    echo "❌ Flutter is not installed. Please install Flutter first:"
    echo "   https://docs.flutter.dev/get-started/install"
    exit 1
fi

echo "✅ Flutter found: $(flutter --version | head -n 1)"

# Check Flutter version
FLUTTER_VERSION=$(flutter --version | head -n 1 | grep -o '[0-9]\+\.[0-9]\+\.[0-9]\+')
REQUIRED_VERSION="3.10.7"

if [ "$(printf '%s\n' "$REQUIRED_VERSION" "$FLUTTER_VERSION" | sort -V | head -n1)" != "$REQUIRED_VERSION" ]; then
    echo "⚠️  Flutter version $FLUTTER_VERSION found, but $REQUIRED_VERSION or higher is recommended"
fi

# Install dependencies
echo ""
echo "📦 Installing dependencies..."
flutter pub get

# Generate code
echo ""
echo "🔧 Generating code..."
flutter packages pub run build_runner build --delete-conflicting-outputs

# Check for API keys
echo ""
echo "🔑 Checking API key configuration..."

if [ -z "$GEMINI_API_KEY" ]; then
    echo "⚠️  GEMINI_API_KEY not found in environment variables"
    echo "   AI features will be disabled"
    echo "   Get your key at: https://makersuite.google.com/app/apikey"
else
    echo "✅ Gemini API key configured"
fi

if [ -z "$REVENUE_CAT_API_KEY" ]; then
    echo "⚠️  REVENUE_CAT_API_KEY not found in environment variables"
    echo "   Subscription features will be disabled"
    echo "   Get your key at: https://www.revenuecat.com/"
else
    echo "✅ RevenueCat API key configured"
fi

if [ -z "$FIREBASE_API_KEY" ]; then
    echo "⚠️  FIREBASE_API_KEY not found in environment variables"
    echo "   Using mock authentication"
    echo "   Set up Firebase at: https://console.firebase.google.com/"
else
    echo "✅ Firebase API key configured"
fi

# Create .env template if it doesn't exist
if [ ! -f ".env.example" ]; then
    echo ""
    echo "📝 Creating .env.example template..."
    cat > .env.example << EOF
# LetsCook Environment Variables
# Copy this file to .env and fill in your actual API keys

# Google Gemini AI API Key
# Get it from: https://makersuite.google.com/app/apikey
GEMINI_API_KEY=your_gemini_api_key_here

# RevenueCat API Key
# Get it from: https://www.revenuecat.com/
REVENUE_CAT_API_KEY=your_revenue_cat_api_key_here

# Firebase API Key (Optional)
# Get it from: https://console.firebase.google.com/
FIREBASE_API_KEY=your_firebase_api_key_here

# Environment (development, staging, production)
ENVIRONMENT=development
EOF
    echo "✅ Created .env.example template"
fi

# Check if devices are available
echo ""
echo "📱 Checking available devices..."
flutter devices

echo ""
echo "🎉 Setup complete!"
echo ""
echo "Next steps:"
echo "1. Set up your API keys (see .env.example)"
echo "2. Run the app with: flutter run"
echo "3. For production builds, use: flutter build apk --release"
echo ""
echo "For more information, see README.md"
echo ""
echo "Happy cooking! 👨‍🍳👩‍🍳"