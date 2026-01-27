import 'dart:io';

void main() async {
  print('🔧 Fixing List serialization in generated files...');
  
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
    
    // Fix List<String> serialization - Lists don't have toIso8601String()
    content = content.replaceAllMapped(
      RegExp(r"'(\w+)': (\w+)\?\.toIso8601String\(\),"),
      (match) {
        final fieldName = match.group(1);
        final varName = match.group(2);
        // Check if this looks like a list field
        if (fieldName!.contains('Restrictions') || 
            fieldName.contains('Cuisines') || 
            fieldName.contains('allergies') ||
            fieldName.contains('MealTypes') ||
            fieldName.contains('tags') ||
            fieldName.contains('ingredients')) {
          return "'$fieldName': $varName,";
        }
        return match.group(0)!;
      },
    );
    
    // Also fix cases without the null-safety operator
    content = content.replaceAllMapped(
      RegExp(r"'(\w+)': (\w+)\.toIso8601String\(\),"),
      (match) {
        final fieldName = match.group(1);
        final varName = match.group(2);
        // Check if this looks like a list field
        if (fieldName!.contains('Restrictions') || 
            fieldName.contains('Cuisines') || 
            fieldName.contains('allergies') ||
            fieldName.contains('MealTypes') ||
            fieldName.contains('tags') ||
            fieldName.contains('ingredients')) {
          return "'$fieldName': $varName,";
        }
        return match.group(0)!;
      },
    );
    
    if (content != originalContent) {
      await file.writeAsString(content);
      print('  ✅ Fixed List serialization: ${file.path}');
      fixedFiles++;
    }
  }
  
  print('📊 Fixed $fixedFiles files');
  print('✅ List serialization fix completed!');
}
