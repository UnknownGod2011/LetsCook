import 'package:letscook/core/services/gemini_service.dart';

void main() async {
  final geminiService = GeminiService();
  
  try {
    print('Testing Gemini service...');
    final recipe = await geminiService.generateRecipeFromText(
      prompt: 'A simple pasta recipe with tomatoes',
    );
    
    print('✅ Gemini service working!');
    print('Generated recipe: ${recipe.name}');
    print('Description: ${recipe.description}');
    print('Ingredients: ${recipe.ingredients.length} items');
    print('Steps: ${recipe.steps.length} steps');
  } catch (e) {
    print('❌ Gemini service error: $e');
  }
}