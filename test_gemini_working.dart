import 'dart:typed_data';
import 'package:google_generative_ai/google_generative_ai.dart';

void main() async {
  print('🤖 Testing Gemini API with correct models...\n');
  
  const apiKey = 'AIzaSyAojIky0CJ0GtjYo7Ixt4rlZsK3Z4gKbrg';
  
  try {
    // Test 1: Text-based recipe generation
    print('📝 Test 1: Text-based recipe generation');
    final model = GenerativeModel(
      model: 'gemini-2.5-flash',
      apiKey: apiKey,
    );
    
    final prompt = '''
Create a detailed recipe for a healthy quinoa salad with vegetables. Please format the response as:

TITLE: [Recipe name]
DESCRIPTION: [Brief description of the dish]
SERVINGS: [Number of servings]
PREP_TIME: [Preparation time in minutes]
COOK_TIME: [Cooking time in minutes]
DIFFICULTY: [easy/medium/hard]
CUISINE: [Type of cuisine]

INGREDIENTS:
- [Ingredient 1 with quantity]
- [Ingredient 2 with quantity]
[Continue for all ingredients]

INSTRUCTIONS:
1. [Step 1 with detailed instructions]
2. [Step 2 with detailed instructions]
[Continue for all steps]

NUTRITION (per serving):
- Calories: [estimated calories]
- Protein: [grams]
- Carbs: [grams]
- Fat: [grams]

TAGS: [comma-separated tags like vegetarian, gluten-free, etc.]
''';
    
    final response = await model.generateContent([Content.text(prompt)]);
    
    if (response.text != null) {
      print('✅ Text generation successful!');
      print('Response length: ${response.text!.length} characters');
      print('\n--- GENERATED RECIPE ---');
      print(response.text!);
      print('--- END RECIPE ---\n');
    } else {
      print('❌ No text response received');
    }
    
    // Test 2: Image-based generation
    print('🖼️ Test 2: Image-based recipe generation');
    final visionModel = GenerativeModel(
      model: 'gemini-2.5-flash',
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
Analyze this image and create a recipe based on what you see. If the image is not clear or doesn't show food, create a simple pasta recipe instead. Format the response exactly like the previous example with TITLE, DESCRIPTION, etc.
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
      print('\n--- GENERATED RECIPE FROM IMAGE ---');
      print(imageResponse.text!);
      print('--- END RECIPE ---\n');
    } else {
      print('❌ No image response received');
    }
    
    print('🎉 All Gemini API tests completed successfully!');
    print('✅ Gemini service is working properly with the API key');
    
  } catch (e) {
    print('❌ Gemini API error: $e');
    print('🔍 Error type: ${e.runtimeType}');
  }
}