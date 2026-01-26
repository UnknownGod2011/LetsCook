import 'package:flutter/material.dart';
import 'lib/core/services/youtube_service.dart';
import 'lib/core/services/gemini_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  print('🎥 Testing YouTube Generation System...\n');
  
  // Test YouTube URL
  final testUrl = 'https://www.youtube.com/watch?v=dQw4w9WgXcQ'; // Rick Roll as test
  
  try {
    print('📹 Testing YouTube Service...');
    final youtubeService = YoutubeService.instance;
    
    // Test video info extraction
    print('Getting video info...');
    final videoInfo = await youtubeService.getVideoInfo(testUrl);
    print('✅ Video Title: ${videoInfo['title']}');
    print('✅ Channel: ${videoInfo['channel']}');
    
    // Test content extraction
    print('\nExtracting video content...');
    final content = await youtubeService.extractCaptions(testUrl);
    print('✅ Content extracted (${content.length} characters)');
    print('Preview: ${content.substring(0, content.length > 200 ? 200 : content.length)}...\n');
    
    print('🤖 Testing Gemini Integration...');
    final geminiService = GeminiService.instance;
    
    // Test recipe generation from YouTube content
    final prompt = '''
Based on this YouTube video:
Title: ${videoInfo['title']}
Channel: ${videoInfo['channel']}

Video Content:
$content

Please create a simple recipe based on this content.
    ''';
    
    print('Generating recipe from YouTube content...');
    final result = await geminiService.generateRecipeWithGroceryList(
      prompt: prompt,
      preferences: {},
    );
    
    if (result['recipe'] != null) {
      print('✅ Recipe generated successfully!');
      print('Recipe Name: ${result['recipe'].name}');
      print('Description: ${result['recipe'].description}');
      print('Ingredients: ${result['recipe'].ingredients.length} items');
      print('Steps: ${result['recipe'].steps.length} steps');
      
      if (result['groceryList'] != null && result['groceryList'].isNotEmpty) {
        print('Grocery List: ${result['groceryList'].length} items');
      }
    } else {
      print('❌ Recipe generation failed');
    }
    
    print('\n🎉 YouTube Generation Test Complete!');
    
  } catch (e) {
    print('❌ Test failed with error: $e');
  }
}