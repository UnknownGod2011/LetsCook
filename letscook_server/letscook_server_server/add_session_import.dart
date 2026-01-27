import 'dart:io';

void main() async {
  print('🔧 Adding Session import to generated files...');
  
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
    
    // Check if file uses Session
    if (content.contains('Session session') && 
        !content.contains("import 'package:serverpod/serverpod.dart' show Session")) {
      
      // Add explicit Session import after the _i1 import
      content = content.replaceFirst(
        "import 'package:serverpod/serverpod.dart' as _i1;",
        "import 'package:serverpod/serverpod.dart' as _i1;\nimport 'package:serverpod/serverpod.dart' show Session, Transaction;",
      );
    }
    
    if (content != originalContent) {
      await file.writeAsString(content);
      print('  ✅ Added Session import: ${file.path}');
      fixedFiles++;
    }
  }
  
  print('📊 Fixed $fixedFiles files');
  print('✅ Session import fix completed!');
}
