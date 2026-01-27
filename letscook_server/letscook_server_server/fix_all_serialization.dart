import 'dart:io';

void main() async {
  print('🔧 Fixing ALL serialization issues in generated files...');
  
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
    
    // Fix 1: Enum types should use toJson() not toIso8601String()
    content = content.replaceAllMapped(
      RegExp(r"'(difficulty|status|source|subscriptionStatus|interactionType|targetType)': (\w+)\?\.toIso8601String\(\),"),
      (match) => "'${match.group(1)}': ${match.group(2)}?.toJson(),",
    );
    content = content.replaceAllMapped(
      RegExp(r"'(difficulty|status|source|subscriptionStatus|interactionType|targetType)': (\w+)\.toIso8601String\(\),"),
      (match) => "'${match.group(1)}': ${match.group(2)}.toJson(),",
    );
    
    // Fix 2: Complex objects should use toJsonForProtocol() not toIso8601String()
    content = content.replaceAllMapped(
      RegExp(r"'(user|generatedRecipe|recipe|preferences|nutritionalInfo)': (\w+)\?\.toIso8601String\(\),"),
      (match) => "'${match.group(1)}': ${match.group(2)}?.toJsonForProtocol(),",
    );
    
    // Fix 3: Duration should use inMicroseconds not toIso8601String()
    content = content.replaceAllMapped(
      RegExp(r"'(cookingTime|duration)': (\w+)\?\.toIso8601String\(\),"),
      (match) => "'${match.group(1)}': ${match.group(2)}?.inMicroseconds,",
    );
    
    // Fix 4: Lists should not have toIso8601String()
    content = content.replaceAllMapped(
      RegExp(r"'(equipment|tags|ingredients|steps|dietaryRestrictions|favoritesCuisines|allergies|preferredMealTypes)': (\w+)\?\.toIso8601String\(\),"),
      (match) => "'${match.group(1)}': ${match.group(2)},",
    );
    content = content.replaceAllMapped(
      RegExp(r"'(equipment|tags|ingredients|steps|dietaryRestrictions|favoritesCuisines|allergies|preferredMealTypes)': (\w+)\.toIso8601String\(\),"),
      (match) => "'${match.group(1)}': ${match.group(2)},",
    );
    
    if (content != originalContent) {
      await file.writeAsString(content);
      print('  ✅ Fixed serialization: ${file.path}');
      fixedFiles++;
    }
  }
  
  print('📊 Fixed $fixedFiles files');
  print('✅ Serialization fix completed!');
}
