import 'dart:io';
import 'dart:typed_data';
import 'lib/core/services/gemini_service.dart';
import 'lib/core/services/youtube_service.dart';

void main() async {
  print('🧪 COMPREHENSIVE GEMINI TESTING');
  print('================================\n');

  final geminiService = GeminiService();
  final youtubeService = YoutubeService();

  // Test 1: Text-only recipe generation
  await testTextOnlyRecipe(geminiService);
  
  // Test 2: Image + Text recipe generation
  await testImageTextRecipe(geminiService);
  
  // Test 3: YouTube video recipe generation
  await testYouTubeRecipe(geminiService, youtubeService);
  
  print('\n🏁 ALL TESTS COMPLETED');
}

Future<void> testTextOnlyRecipe(GeminiService geminiService) async {
  print('📝 TEST 1: Text-Only Recipe Generation');
  print('=====================================');
  
  try {
    final prompt = "I want to make chocolate chip cookies. Please provide a detailed recipe with grocery list and step-by-step instructions.";
    
    print('🔄 Generating recipe from text prompt...');
    final response = await geminiService.generateRecipeFromText(prompt: prompt);
    
    print('✅ SUCCESS: Text-only recipe generated');
    print('📋 Recipe Title: ${response.name}');
    print('⏱️  Total Time: ${response.durationMinutes} minutes');
    print('👥 Servings: ${response.servings}');
    print('🛒 Ingredients (${response.ingredients.length} items):');
    for (int i = 0; i < response.ingredients.length && i < 5; i++) {
      print('   ${i + 1}. ${response.ingredients[i]}');
    }
    if (response.ingredients.length > 5) {
      print('   ... and ${response.ingredients.length - 5} more ingredients');
    }
    print('📝 Instructions (${response.steps.length} steps):');
    for (int i = 0; i < response.steps.length && i < 3; i++) {
      print('   ${i + 1}. ${response.steps[i].instruction}');
    }
    if (response.steps.length > 3) {
      print('   ... and ${response.steps.length - 3} more steps');
    }
    print('🏷️  Tags: ${response.tags.join(', ')}');
    print('');
  } catch (e) {
    print('❌ ERROR: $e');
  }
}

Future<void> testImageTextRecipe(GeminiService geminiService) async {
  print('🖼️  TEST 2: Image + Text Recipe Generation');
  print('=========================================');
  
  try {
    // Create a simple test image (minimal JPEG header for testing)
    final testImageBytes = Uint8List.fromList([
      0xFF, 0xD8, 0xFF, 0xE0, 0x00, 0x10, 0x4A, 0x46, 0x49, 0x46, 0x00, 0x01,
      0x01, 0x01, 0x00, 0x48, 0x00, 0x48, 0x00, 0x00, 0xFF, 0xDB, 0x00, 0x43,
      0x00, 0x08, 0x06, 0x06, 0x07, 0x06, 0x05, 0x08, 0x07, 0x07, 0x07, 0x09,
      0x09, 0x08, 0x0A, 0x0C, 0x14, 0x0D, 0x0C, 0x0B, 0x0B, 0x0C, 0x19, 0x12,
      0x13, 0x0F, 0x14, 0x1D, 0x1A, 0x1F, 0x1E, 0x1D, 0x1A, 0x1C, 0x1C, 0x20,
      0x24, 0x2E, 0x27, 0x20, 0x22, 0x2C, 0x23, 0x1C, 0x1C, 0x28, 0x37, 0x29,
      0x2C, 0x30, 0x31, 0x34, 0x34, 0x34, 0x1F, 0x27, 0x39, 0x3D, 0x38, 0x32,
      0x3C, 0x2E, 0x33, 0x34, 0x32, 0xFF, 0xD9
    ]);
    
    final prompt = "What recipe can I make with the ingredients shown in this image? Please provide grocery list and cooking instructions.";
    
    print('🔄 Generating recipe from image + text...');
    final response = await geminiService.generateRecipeFromImage(
      imageBytes: testImageBytes,
      additionalPrompt: prompt,
    );
    
    print('✅ SUCCESS: Image + text recipe generated');
    print('📋 Recipe Title: ${response.name}');
    print('⏱️  Total Time: ${response.durationMinutes} minutes');
    print('👥 Servings: ${response.servings}');
    print('🛒 Ingredients: ${response.ingredients.length} items');
    print('📝 Instructions: ${response.steps.length} steps');
    print('🏷️  Tags: ${response.tags.join(', ')}');
    print('');
    
  } catch (e) {
    print('❌ ERROR: $e');
  }
}

Future<void> testYouTubeRecipe(GeminiService geminiService, YoutubeService youtubeService) async {
  print('🎥 TEST 3: YouTube Video Recipe Generation');
  print('==========================================');
  
  try {
    final youtubeUrl = 'https://youtu.be/myIYuA9QcdU?si=4LJIgnw8I8KXQuU6';
    
    print('🔄 Extracting video information...');
    final videoInfo = await youtubeService.getVideoInfo(youtubeUrl);
    
    print('📺 Video Title: ${videoInfo['title']}');
    print('📺 Channel: ${videoInfo['channel']}');
    print('⏱️  Duration: ${videoInfo['duration']}');
    
    print('🔄 Extracting captions...');
    final captions = await youtubeService.extractCaptions(youtubeUrl);
    print('📝 Captions extracted: ${captions.length} characters');
    
    print('🔄 Generating recipe from video content...');
    final response = await geminiService.generateRecipeFromYoutube(
      captions: captions,
      videoInfo: videoInfo,
    );
    
    print('✅ SUCCESS: YouTube video recipe generated');
    print('📋 Recipe Title: ${response.name}');
    print('📖 Description: ${response.description}');
    print('⏱️  Total Time: ${response.durationMinutes} minutes');
    print('👥 Servings: ${response.servings}');
    print('🍽️  Cuisine: ${response.cuisine}');
    print('📊 Difficulty: ${response.difficulty.name}');
    
    print('\n🛒 GROCERY LIST (${response.ingredients.length} items):');
    for (int i = 0; i < response.ingredients.length; i++) {
      print('   ${i + 1}. ${response.ingredients[i]}');
    }
    
    print('\n📝 STEP-BY-STEP INSTRUCTIONS (${response.steps.length} steps):');
    for (int i = 0; i < response.steps.length; i++) {
      print('   ${i + 1}. ${response.steps[i].instruction}');
    }
    
    print('\n🥗 NUTRITIONAL INFO (per serving):');
    final nutrition = response.nutritionalInfo;
    print('   • Calories: ${nutrition.calories}');
    print('   • Protein: ${nutrition.protein}g');
    print('   • Carbs: ${nutrition.carbs}g');
    print('   • Fat: ${nutrition.fat}g');
    print('   • Fiber: ${nutrition.fiber}g');
    print('   • Sugar: ${nutrition.sugar}g');
    print('   • Sodium: ${nutrition.sodium}mg');
    
    print('\n🏷️  TAGS: ${response.tags.join(', ')}');
    print('');
    
  } catch (e) {
    print('❌ ERROR: $e');
    print('ℹ️  Note: YouTube API might require authentication or the video might not have captions available.');
  }
}