#!/usr/bin/env dart

/// Development environment setup script for LetsCook
/// 
/// This script helps developers set up their local development environment
/// with proper API keys and configuration.

import 'dart:io';

void main() async {
  print('🚀 LetsCook Development Environment Setup');
  print('=========================================\n');
  
  // Check Flutter installation
  await checkFlutterInstallation();
  
  // Check dependencies
  await checkDependencies();
  
  // Setup API keys
  await setupApiKeys();
  
  // Run initial build
  await runInitialBuild();
  
  print('\n✅ Environment setup complete!');
  print('📱 You can now run: flutter run');
}

Future<void> checkFlutterInstallation() async {
  print('🔍 Checking Flutter installation...');
  
  try {
    final result = await Process.run('flutter', ['--version']);
    if (result.exitCode == 0) {
      print('✅ Flutter is installed');
    } else {
      print('❌ Flutter not found. Please install Flutter first.');
      exit(1);
    }
  } catch (e) {
    print('❌ Flutter not found. Please install Flutter first.');
    exit(1);
  }
}

Future<void> checkDependencies() async {
  print('📦 Installing dependencies...');
  
  final result = await Process.run('flutter', ['pub', 'get']);
  if (result.exitCode == 0) {
    print('✅ Dependencies installed');
  } else {
    print('❌ Failed to install dependencies');
    print(result.stderr);
    exit(1);
  }
}

Future<void> setupApiKeys() async {
  print('🔑 Setting up API keys...');
  
  final envFile = File('lib/core/config/environment.dart');
  if (await envFile.exists()) {
    final content = await envFile.readAsString();
    
    if (content.contains('your-gemini-api-key-here')) {
      print('⚠️  Please update API keys in lib/core/config/environment.dart');
      print('   - Gemini AI API key');
      print('   - YouTube Data API key');
      print('   - RevenueCat API key');
      print('   - Serverpod backend URL');
    } else {
      print('✅ API keys configured');
    }
  }
}

Future<void> runInitialBuild() async {
  print('🔨 Running initial build check...');
  
  final result = await Process.run('flutter', ['analyze']);
  if (result.exitCode == 0) {
    print('✅ Code analysis passed');
  } else {
    print('⚠️  Code analysis found issues (non-critical)');
  }
}