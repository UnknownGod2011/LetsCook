import 'dart:io';

void main() async {
  print('🔧 Fixing Serverpod 2.4.0 generated code imports...');
  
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
    
    // Check if file needs the database types
    if (content.contains('WhereExpressionBuilder') || 
        content.contains('ColumnInt') ||
        content.contains('ColumnString') ||
        content.contains('Session session') ||
        content.contains('Table extends')) {
      
      // Check if import already exists
      if (!content.contains("import 'package:serverpod/database.dart'")) {
        // Add the import after the serverpod import
        content = content.replaceFirst(
          "import 'package:serverpod/serverpod.dart' as _i1;",
          "import 'package:serverpod/serverpod.dart' as _i1;\nimport 'package:serverpod/database.dart';\nimport 'package:serverpod/serverpod.dart' show Session, Transaction;",
        );
      }
    }
    
    if (content != originalContent) {
      await file.writeAsString(content);
      print('  ✅ Fixed imports: ${file.path}');
      fixedFiles++;
    }
  }
  
  print('📊 Fixed $fixedFiles files');
  print('✅ Import fix completed!');
}
