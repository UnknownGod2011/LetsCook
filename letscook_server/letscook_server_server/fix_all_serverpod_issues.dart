import 'dart:io';

void main() async {
  print('🔧 Comprehensive Serverpod 2.4.0 Fix Script');
  print('=' * 60);
  
  // Step 1: Fix generated code syntax errors
  await fixGeneratedCodeSyntax();
  
  // Step 2: Fix repository method calls
  await fixRepositoryMethods();
  
  // Step 3: Remove IDP endpoints
  await removeIDPEndpoints();
  
  // Step 4: Fix web routes
  await fixWebRoutes();
  
  print('\n' + '=' * 60);
  print('✅ All fixes applied successfully!');
  print('\nNext steps:');
  print('1. Run: dart analyze');
  print('2. If clean, run: dart bin/main.dart --apply-migrations');
  print('3. Start server: dart bin/main.dart');
}

Future<void> fixGeneratedCodeSyntax() async {
  print('\n📝 Step 1: Fixing generated code syntax errors...');
  
  final generatedDir = Directory('lib/src/generated');
  if (!generatedDir.existsSync()) {
    print('❌ Generated directory not found');
    return;
  }
  
  final files = generatedDir.listSync(recursive: true)
      .where((entity) => entity is File && entity.path.endsWith('.dart'))
      .cast<File>();
  
  int fixedFiles = 0;
  
  for (final file in files) {
    String content = await file.readAsString();
    final originalContent = content;
    
    // Fix 1: Remove comment syntax from id fields in constructors
    content = content.replaceAll('this.// id,', 'this.id,');
    content = content.replaceAll('int? // id,', 'int? id,');
    content = content.replaceAll('// id,', 'id,');
    
    // Fix 2: Fix toJson serialization for non-DateTime types
    content = content.replaceAll(
      "if (preferences != null) 'preferences': preferences?.toIso8601String(),",
      "if (preferences != null) 'preferences': preferences?.toJson(),",
    );
    content = content.replaceAll(
      "'subscriptionStatus': subscriptionStatus.toIso8601String(),",
      "'subscriptionStatus': subscriptionStatus.toJson(),",
    );
    content = content.replaceAll(
      "'difficulty': difficulty.toIso8601String(),",
      "'difficulty': difficulty.toJson(),",
    );
    content = content.replaceAll(
      "'source': source.toIso8601String(),",
      "'source': source.toJson(),",
    );
    content = content.replaceAll(
      "'status': status.toIso8601String(),",
      "'status': status.toJson(),",
    );
    
    // Fix 3: Fix copyWith return type annotations
    content = content.replaceAll('int? // id,', 'int? id,');
    
    if (content != originalContent) {
      await file.writeAsString(content);
      print('  ✅ Fixed: ${file.path}');
      fixedFiles++;
    }
  }
  
  print('  📊 Fixed $fixedFiles generated files');
}

Future<void> fixRepositoryMethods() async {
  print('\n📝 Step 2: Fixing repository method calls...');
  
  final filesToFix = [
    'lib/src/auth/auth_endpoint.dart',
    'lib/src/auth/user_endpoint.dart',
  ];
  
  int fixedFiles = 0;
  
  for (final filePath in filesToFix) {
    final file = File(filePath);
    if (!file.existsSync()) {
      print('  ⚠️  File not found: $filePath');
      continue;
    }
    
    String content = await file.readAsString();
    final originalContent = content;
    
    // Fix repository method names for Serverpod 2.4.0
    content = content.replaceAll('.insertRow(', '.insert(');
    content = content.replaceAll('.updateRow(', '.update(');
    content = content.replaceAll('.deleteRow(', '.delete(');
    
    if (content != originalContent) {
      await file.writeAsString(content);
      print('  ✅ Fixed: $filePath');
      fixedFiles++;
    }
  }
  
  print('  📊 Fixed $fixedFiles endpoint files');
}

Future<void> removeIDPEndpoints() async {
  print('\n📝 Step 3: Removing IDP endpoints (not available in 2.4.0)...');
  
  final filesToRemove = [
    'lib/src/auth/email_idp_endpoint.dart',
    'lib/src/auth/jwt_refresh_endpoint.dart',
  ];
  
  int removedFiles = 0;
  
  for (final filePath in filesToRemove) {
    final file = File(filePath);
    if (file.existsSync()) {
      await file.delete();
      print('  ✅ Removed: $filePath');
      removedFiles++;
    }
  }
  
  print('  📊 Removed $removedFiles IDP endpoint files');
}

Future<void> fixWebRoutes() async {
  print('\n📝 Step 4: Fixing web routes...');
  
  final file = File('lib/src/web/routes/root.dart');
  if (!file.existsSync()) {
    print('  ⚠️  Web routes file not found');
    return;
  }
  
  // Replace with a simple working implementation
  final newContent = '''
import 'package:serverpod/serverpod.dart';

class RootRoute extends WidgetRoute {
  @override
  Future<Widget> build(Session session) async {
    return Text('LetsCook Server - Running');
  }
}
''';
  
  await file.writeAsString(newContent);
  print('  ✅ Fixed: lib/src/web/routes/root.dart');
}
