import 'dart:io';
import 'dart:typed_data';
import 'package:google_generative_ai/google_generative_ai.dart';

void main() async {
  print('🤖 Testing Gemini AI API directly...\n');
  
  // Use the API key from the config
  const apiKey = 'AIzaSyAojIky0CJ0GtjYo7Ixt4rlZsK3Z4gKbrg';
  
  try {
    // Test 1: Text-based generation
    print('📝 Test 1: Text-based recipe generation');
    final model = GenerativeModel(
      model: 'gemini-1.5-flash',
      apiKey: apiKey,
    );
    
    final prompt = '''
Create a simple recipe for a healthy quinoa salad. Please format the response as:

TITLE: [Recipe name]
DESCRIPTION: [Brief description]
INGREDIENTS:
- [Ingredient 1]
- [Ingredient 2]
INSTRUCTIONS:
1. [Step 1]
2. [Step 2]
''';
    
    final response = await model.generateContent([Content.text(prompt)]);
    
    if (response.text != null) {
      print('✅ Text generation successful!');
      print('Response length: ${response.text!.length} characters');
      print('First 200 characters:');
      print(response.text!.substring(0, response.text!.length > 200 ? 200 : response.text!.length));
      print('...\n');
    } else {
      print('❌ No text response received');
    }
    
    // Test 2: Image-based generation
    print('🖼️ Test 2: Image-based recipe generation');
    final visionModel = GenerativeModel(
      model: 'gemini-1.5-flash',
      apiKey: apiKey,
    );
    
    // Create a simple test image (1x1 pixel PNG)
    final testImageBytes = Uint8List.fromList([
      0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A, // PNG signature
      0x00, 0x00, 0x00, 0x0D, 0x49, 0x48, 0x44, 0x52, // IHDR chunk
      0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x01, // 1x1 dimensions
      0x08, 0x02, 0x00, 0x00, 0x00, 0x90, 0x77, 0x53,
      0xDE, 0x00, 0x00, 0x00, 0x0C, 0x49, 0x44, 0x41, // IDAT chunk
      0x54, 0x08, 0xD7, 0x63, 0xF8, 0x00, 0x00, 0x00,
      0x00, 0x01, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, // Image data
      0x49, 0x45, 0x4E, 0x44, 0xAE, 0x42, 0x60, 0x82  // IEND chunk
    ]);
    
    final imagePrompt = '''
Analyze this image and create a recipe. Format the response as:

TITLE: [Recipe name]
DESCRIPTION: [Brief description based on the image]
INGREDIENTS:
- [Ingredient 1]
- [Ingredient 2]
INSTRUCTIONS:
1. [Step 1]
2. [Step 2]
''';
    
    final imageResponse = await visionModel.generateContent([
      Content.multi([
        TextPart(imagePrompt),
        DataPart('image/png', testImageBytes),
      ]),
    ]);
    
    if (imageResponse.text != null) {
      print('✅ Image generation successful!');
      print('Response length: ${imageResponse.text!.length} characters');
      print('First 200 characters:');
      print(imageResponse.text!.substring(0, imageResponse.text!.length > 200 ? 200 : imageResponse.text!.length));
      print('...\n');
    } else {
      print('❌ No image response received');
    }
    
    print('🎉 All Gemini API tests completed successfully!');
    
  } catch (e) {
    print('❌ Gemini API error: $e');
    print('🔍 Error type: ${e.runtimeType}');
    
    if (e.toString().contains('API_KEY_INVALID')) {
      print('💡 The API key appears to be invalid');
    } else if (e.toString().contains('quota')) {
      print('💡 API quota may be exceeded');
    } else if (e.toString().contains('403')) {
      print('💡 Access forbidden - check API key permissions');
    } else if (e.toString().contains('404')) {
      print('💡 Model not found - check model name');
    } else if (e.toString().contains('network') || e.toString().contains('connection')) {
      print('💡 Network connection issue');
    }
  }
}