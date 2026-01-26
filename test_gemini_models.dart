import 'dart:io';
import 'package:google_generative_ai/google_generative_ai.dart';

void main() async {
  print('🤖 Testing Gemini API models...\n');
  
  const apiKey = 'AIzaSyAojIky0CJ0GtjYo7Ixt4rlZsK3Z4gKbrg';
  
  // Test different model names
  final modelsToTest = [
    'gemini-pro',
    'gemini-1.0-pro',
    'gemini-1.5-pro',
    'gemini-1.5-flash',
    'gemini-1.5-flash-latest',
    'gemini-1.5-pro-latest',
  ];
  
  for (final modelName in modelsToTest) {
    print('Testing model: $modelName');
    
    try {
      final model = GenerativeModel(
        model: modelName,
        apiKey: apiKey,
      );
      
      final response = await model.generateContent([
        Content.text('Say "Hello, this is $modelName working!" in exactly those words.')
      ]);
      
      if (response.text != null) {
        print('✅ $modelName: SUCCESS');
        print('   Response: ${response.text!.trim()}');
      } else {
        print('❌ $modelName: No response text');
      }
      
    } catch (e) {
      print('❌ $modelName: ERROR - ${e.toString().split('\n').first}');
    }
    
    print('');
  }
  
  // Also test a simple recipe generation with working model
  print('🍳 Testing recipe generation with gemini-pro...');
  try {
    final model = GenerativeModel(
      model: 'gemini-pro',
      apiKey: apiKey,
    );
    
    final response = await model.generateContent([
      Content.text('Create a simple 3-ingredient pasta recipe. Keep it under 100 words.')
    ]);
    
    if (response.text != null) {
      print('✅ Recipe generation successful!');
      print('Recipe: ${response.text!}');
    }
    
  } catch (e) {
    print('❌ Recipe generation failed: $e');
  }
}