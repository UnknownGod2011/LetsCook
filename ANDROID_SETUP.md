# Android Device Testing Setup

## Prerequisites

1. **Android Studio** installed with Android SDK
2. **Flutter** installed and configured
3. **Android device** with USB debugging enabled

## Setup Steps

### 1. Enable Developer Options on Android Device

1. Go to **Settings** > **About phone**
2. Tap **Build number** 7 times to enable Developer Options
3. Go back to **Settings** > **Developer options**
4. Enable **USB debugging**
5. Enable **Install via USB** (if available)

### 2. Connect Device

1. Connect your Android device via USB cable
2. When prompted on device, allow USB debugging for this computer
3. Verify connection: `flutter devices`

### 3. Run the App

#### Option A: Using Scripts
```bash
# Windows
scripts\run_android.bat

# Linux/Mac
chmod +x scripts/run_android.sh
./scripts/run_android.sh
```

#### Option B: Manual Commands
```bash
# Check devices
flutter devices

# Run in release mode (recommended for testing)
flutter run --release

# Or run in debug mode
flutter run
```

### 4. Build APK for Installation

```bash
# Build release APK
flutter build apk --release

# Install APK manually
flutter install
```

## Troubleshooting

### Device Not Detected
- Ensure USB debugging is enabled
- Try different USB cable/port
- Install device drivers if on Windows
- Run `adb devices` to check ADB connection

### Build Issues
- Run `flutter clean` then `flutter pub get`
- Check `flutter doctor` for any issues
- Ensure Android SDK is properly configured

### RevenueCat Issues on Device
- RevenueCat requires proper app signing for production
- For testing, use debug builds or disable RevenueCat features
- Check network connectivity on device

## Testing Features

### Community Features
1. **Like/Save Posts**: Test that actions sync between Community and Profile screens
2. **Share Functionality**: Test sharing posts via native Android share dialog
3. **Create Posts**: Test creating new posts with images
4. **Comments**: Verify new posts start with 0 comments

### Profile Sync
1. Like a recipe in Community tab
2. Go to Profile > Liked Recipes
3. Verify the recipe appears there
4. Same for saved recipes

### Share Testing
1. Open a community post
2. Tap the Share button
3. Verify Android share dialog opens
4. Test sharing to different apps (WhatsApp, Email, etc.)

## Performance Tips

- Use `--release` mode for better performance
- Test on actual device rather than emulator for real-world performance
- Monitor memory usage during extended use
- Test network connectivity scenarios (WiFi, mobile data, offline)