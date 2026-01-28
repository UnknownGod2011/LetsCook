import 'dart:io';

/// Script to reset Android app data to free subscription
/// This clears the app's data directory on Android emulator
Future<void> main() async {
  try {
    print('Resetting Android app subscription to free version...');
    
    // For Android emulator, we can use adb to clear app data
    final result = await Process.run('adb', [
      'shell',
      'pm',
      'clear',
      'com.example.letscook'
    ]);
    
    if (result.exitCode == 0) {
      print('✅ Successfully cleared Android app data!');
      print('✅ Subscription reset to free version');
      print('✅ AI generation counter reset');
      print('🔄 App will restart with fresh data');
    } else {
      print('⚠️  Could not clear app data: ${result.stderr}');
      print('ℹ️  This is normal if the app is not installed yet');
    }
    
    // Alternative: Clear specific SharedPreferences files
    final clearPrefsResult = await Process.run('adb', [
      'shell',
      'rm',
      '-rf',
      '/data/data/com.example.letscook/shared_prefs/'
    ]);
    
    if (clearPrefsResult.exitCode == 0) {
      print('✅ Cleared SharedPreferences data');
    }
    
  } catch (e) {
    print('❌ Error resetting subscription: $e');
    print('ℹ️  Make sure Android emulator is running and adb is available');
    exit(1);
  }
}