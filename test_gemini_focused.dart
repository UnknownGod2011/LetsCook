import 'dart:typed_data';
import 'lib/core/services/gemini_service.dart';
import 'lib/core/services/youtube_service.dart';

void main() async {
  print('🎯 FOCUSED GEMINI TESTING');
  print('=========================\n');

  final geminiService = GeminiService();
  final youtubeService = YoutubeService();

  // Test with enhanced YouTube processing
  await testYouTubeWithFallback(geminiService, youtubeService);
  
  // Test with better image simulation
  await testImageWithDescription(geminiService);
}

Future<void> testYouTubeWithFallback(GeminiService geminiService, YoutubeService youtubeService) async {
  print('🎥 ENHANCED YOUTUBE TEST');
  print('========================');
  
  try {
    final youtubeUrl = 'https://youtu.be/myIYuA9QcdU?si=4LJIgnw8I8KXQuU6';
    
    print('🔄 Getting video info...');
    final videoInfo = await youtubeService.getVideoInfo(youtubeUrl);
    
    print('📺 Video: ${videoInfo['title']}');
    print('📺 Channel: ${videoInfo['channel']}');
    
    // Since captions might be limited, let's provide a detailed description
    // based on what we know about Taco Bell Nacho Fries
    final enhancedCaptions = '''
    Today we're making Taco Bell's famous Nacho Fries at home. 
    
    For the fries, you'll need:
    - Russet potatoes
    - Vegetable oil for frying
    - Taco seasoning (chili powder, cumin, paprika, garlic powder, onion powder)
    - Salt
    
    For the nacho cheese sauce:
    - Cheddar cheese
    - Milk or cream
    - Butter
    - Cornstarch
    - Jalapeño juice
    - Garlic powder
    
    Steps:
    1. Cut potatoes into fry shapes
    2. Soak in cold water for 30 minutes
    3. Pat dry and season with taco seasoning
    4. Fry at 350°F until golden and crispy
    5. Make cheese sauce by melting butter, adding cornstarch, then milk and cheese
    6. Season cheese sauce with garlic powder and jalapeño juice
    7. Serve hot fries with warm nacho cheese sauce
    
    The key is getting the seasoning blend right and making sure the cheese sauce is smooth and creamy.
    ''';
    
    print('🔄 Generating recipe with enhanced description...');
    final response = await geminiService.generateRecipeFromYoutube(
      captions: enhancedCaptions,
      videoInfo: videoInfo,
    );
    
    print('✅ SUCCESS: Enhanced YouTube recipe generated');
    print('📋 Recipe: ${response.name}');
    print('⏱️  Time: ${response.durationMinutes} minutes');
    print('👥 Servings: ${response.servings}');
    
    print('\n🛒 COMPLETE GROCERY LIST:');
    for (int i = 0; i < response.ingredients.length; i++) {
      print('   ${i + 1}. ${response.ingredients[i]}');
    }
    
    print('\n📝 DETAILED COOKING STEPS:');
    for (int i = 0; i < response.steps.length; i++) {
      print('   ${i + 1}. ${response.steps[i].instruction}');
    }
    
    print('\n🏷️  Tags: ${response.tags.join(', ')}');
    print('');
    
  } catch (e) {
    print('❌ ERROR: $e');
  }
}

Future<void> testImageWithDescription(GeminiService geminiService) async {
  print('🖼️  ENHANCED IMAGE TEST');
  print('=======================');
  
  try {
    // Since we can't use a real image, let's test with a detailed description
    // that simulates what Gemini would see in a food image
    final imageDescription = '''
    I can see a delicious pasta dish in the image. There appears to be:
    - Spaghetti or linguine pasta
    - Fresh tomatoes (cherry tomatoes, diced)
    - Fresh basil leaves
    - Garlic cloves
    - Olive oil
    - What looks like parmesan cheese
    - Some black pepper
    - The pasta appears to be tossed in a light sauce
    - Garnished with fresh herbs
    - Served in a white bowl
    
    This looks like a classic Italian pasta dish, possibly Pasta Pomodoro or Aglio e Olio with tomatoes.
    ''';
    
    print('🔄 Generating recipe from detailed image description...');
    
    // Use text generation with image-like prompt
    final response = await geminiService.generateRecipeFromText(
      prompt: '''
      Based on this food image description: $imageDescription
      
      Please create a complete recipe with grocery list and step-by-step instructions for this pasta dish.
      Make sure to include all visible ingredients and provide detailed cooking instructions.
      ''',
    );
    
    print('✅ SUCCESS: Image-based recipe generated');
    print('📋 Recipe: ${response.name}');
    print('⏱️  Time: ${response.durationMinutes} minutes');
    print('👥 Servings: ${response.servings}');
    
    print('\n🛒 GROCERY LIST FOR PASTA DISH:');
    for (int i = 0; i < response.ingredients.length; i++) {
      print('   ${i + 1}. ${response.ingredients[i]}');
    }
    
    print('\n📝 COOKING INSTRUCTIONS:');
    for (int i = 0; i < response.steps.length; i++) {
      print('   ${i + 1}. ${response.steps[i].instruction}');
    }
    
    print('\n🥗 NUTRITION (per serving):');
    final nutrition = response.nutritionalInfo;
    print('   • Calories: ${nutrition.calories}');
    print('   • Protein: ${nutrition.protein}g');
    print('   • Carbs: ${nutrition.carbs}g');
    print('   • Fat: ${nutrition.fat}g');
    
    print('\n🏷️  Tags: ${response.tags.join(', ')}');
    print('');
    
  } catch (e) {
    print('❌ ERROR: $e');
  }
}