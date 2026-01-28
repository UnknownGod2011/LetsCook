import 'dart:io';

/// Simple script to clear app data directories on Windows
/// This will reset the subscription to free version
Future<void> main() async {
  try {
    print('Clearing app data to reset subscription...');
    
    // Get the user's app data directory
    final appDataPath = Platform.environment['APPDATA'];
    if (appDataPath == null) {
      print('❌ Could not find APPDATA directory');
      return;
    }
    
    // Common Flutter app data locations
    final flutterDataPaths = [
      '$appDataPath\\com.example.letscook',
      '$appDataPath\\letscook',
      '$appDataPath\\flutter_app',
    ];
    
    // Also check local app data
    final localAppDataPath = Platform.environment['LOCALAPPDATA'];
    if (localAppDataPath != null) {
      flutterDataPaths.addAll([
        '$localAppDataPath\\com.example.letscook',
        '$localAppDataPath\\letscook',
        '$localAppDataPath\\flutter_app',
      ]);
    }
    
    bool foundData = false;
    
    for (final path in flutterDataPaths) {
      final dir = Directory(path);
      if (await dir.exists()) {
        print('Found app data directory: $path');
        try {
          await dir.delete(recursive: true);
          print('✅ Deleted: $path');
          foundData = true;
        } catch (e) {
          print('⚠️  Could not delete $path: $e');
        }
      }
    }
    
    // Also try to clear SharedPreferences registry entries (Windows specific)
    try {
      final result = await Process.run('reg', [
        'delete',
        'HKEY_CURRENT_USER\\Software\\Flutter',
        '/f'
      ]);
      if (result.exitCode == 0) {
        print('✅ Cleared Flutter registry entries');
        foundData = true;
      }
    } catch (e) {
      print('⚠️  Could not clear registry: $e');
    }
    
    if (foundData) {
      print('✅ Successfully cleared app data!');
      print('✅ Subscription reset to free version');
      print('✅ AI generation counter reset');
      print('🔄 Please restart the app to see changes');
    } else {
      print('ℹ️  No app data found to clear');
      print('ℹ️  App is likely already in free state');
    }
    
  } catch (e) {
    print('❌ Error clearing app data: $e');
    exit(1);
  }
}