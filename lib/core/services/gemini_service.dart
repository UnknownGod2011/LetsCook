import 'dart:typed_data';
import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:uuid/uuid.dart';
import '../models/recipe_model.dart';
import '../config/environment.dart';

class GeminiService {
  late final GenerativeModel _model;
  late final GenerativeModel _visionModel;
  final _uuid = const Uuid();

  GeminiService({String? apiKey}) {
    final key = apiKey ?? Environment.geminiApiKey;
    _model = GenerativeModel(
      model: 'gemini-2.5-flash',
      apiKey: key,
    );
    
    _visionModel = GenerativeModel(
      model: 'gemini-2.5-flash',
      apiKey: key,
    );
  }

  Future<Recipe> generateRecipeFromText({
    required String prompt,
    Map<String, dynamic>? preferences,
  }) async {
    try {
      final enhancedPrompt = _buildTextPrompt(prompt, preferences);
      
      final response = await _model.generateContent([
        Content.text(enhancedPrompt),
      ]);

      return _parseRecipeFromResponse(response.text ?? '');
    } catch (e) {
      throw GeminiException('Failed to generate recipe from text: $e');
    }
  }

  Future<Map<String, dynamic>> generateRecipeWithGroceryList({
    required String prompt,
    Map<String, dynamic>? preferences,
  }) async {
    try {
      final enhancedPrompt = _buildTextPromptWithGroceryList(prompt, preferences);
      
      final response = await _model.generateContent([
        Content.text(enhancedPrompt),
      ]);

      return _parseRecipeWithGroceryListFromResponse(response.text ?? '');
    } catch (e) {
      // Handle quota exceeded error specifically
      if (e.toString().contains('quota') || e.toString().contains('rate limit') || e.toString().contains('exceeded')) {
        throw GeminiException('API quota exceeded. Please try again later or check your billing settings. The API key is working but has reached its usage limit.');
      }
      throw GeminiException('Failed to generate recipe with grocery list from text: $e');
    }
  }

  Future<Recipe> generateRecipeFromImage({
    required Uint8List imageBytes,
    String? additionalPrompt,
    Map<String, dynamic>? preferences,
  }) async {
    try {
      final prompt = _buildImagePrompt(additionalPrompt, preferences);
      
      final response = await _visionModel.generateContent([
        Content.multi([
          TextPart(prompt),
          DataPart('image/jpeg', imageBytes),
        ]),
      ]);

      return _parseRecipeFromResponse(response.text ?? '');
    } catch (e) {
      throw GeminiException('Failed to generate recipe from image: $e');
    }
  }

  Future<Recipe> generateRecipeFromYoutube({
    required String captions,
    required Map<String, dynamic> videoInfo,
    Map<String, dynamic>? preferences,
  }) async {
    try {
      final prompt = _buildYoutubePrompt(captions, videoInfo, preferences);
      
      final response = await _model.generateContent([
        Content.text(prompt),
      ]);

      return _parseRecipeFromResponse(response.text ?? '');
    } catch (e) {
      throw GeminiException('Failed to generate recipe from YouTube: $e');
    }
  }

  String _buildTextPrompt(String userPrompt, Map<String, dynamic>? preferences) {
    final buffer = StringBuffer();
    
    buffer.writeln('Create a detailed recipe based on the following request:');
    buffer.writeln('"$userPrompt"');
    buffer.writeln();
    
    if (preferences != null) {
      buffer.writeln('Please consider these preferences:');
      if (preferences['dietaryRestrictions'] != null) {
        final restrictions = preferences['dietaryRestrictions'] as List<String>;
        buffer.writeln('- Dietary restrictions: ${restrictions.join(', ')}');
      }
      if (preferences['cuisine'] != null) {
        buffer.writeln('- Preferred cuisine: ${preferences['cuisine']}');
      }
      if (preferences['difficulty'] != null) {
        buffer.writeln('- Difficulty level: ${preferences['difficulty']}');
      }
      if (preferences['maxDuration'] != null) {
        buffer.writeln('- Maximum cooking time: ${preferences['maxDuration']} minutes');
      }
      buffer.writeln();
    }
    
    buffer.writeln(_getRecipeFormatInstructions());
    
    return buffer.toString();
  }

  String _buildTextPromptWithGroceryList(String userPrompt, Map<String, dynamic>? preferences) {
    final buffer = StringBuffer();
    
    buffer.writeln('Create a detailed recipe based on the following request:');
    buffer.writeln('"$userPrompt"');
    buffer.writeln();
    
    if (preferences != null) {
      buffer.writeln('Please consider these preferences:');
      if (preferences['dietaryRestrictions'] != null) {
        final restrictions = preferences['dietaryRestrictions'] as List<String>;
        buffer.writeln('- Dietary restrictions: ${restrictions.join(', ')}');
      }
      if (preferences['cuisine'] != null) {
        buffer.writeln('- Preferred cuisine: ${preferences['cuisine']}');
      }
      if (preferences['difficulty'] != null) {
        buffer.writeln('- Difficulty level: ${preferences['difficulty']}');
      }
      if (preferences['maxDuration'] != null) {
        buffer.writeln('- Maximum cooking time: ${preferences['maxDuration']} minutes');
      }
      buffer.writeln();
    }
    
    buffer.writeln(_getRecipeFormatInstructionsWithGroceryList());
    
    return buffer.toString();
  }

  String _buildImagePrompt(String? additionalPrompt, Map<String, dynamic>? preferences) {
    final buffer = StringBuffer();
    
    buffer.writeln('Analyze this image and create a detailed recipe for the dish(es) shown.');
    
    if (additionalPrompt != null && additionalPrompt.isNotEmpty) {
      buffer.writeln('Additional context: $additionalPrompt');
    }
    
    buffer.writeln();
    buffer.writeln('Please identify:');
    buffer.writeln('- The main dish or dishes in the image');
    buffer.writeln('- Visible ingredients');
    buffer.writeln('- Cooking method based on visual cues');
    buffer.writeln('- Estimated serving size');
    buffer.writeln();
    
    if (preferences != null) {
      buffer.writeln('Please consider these preferences:');
      if (preferences['dietaryRestrictions'] != null) {
        final restrictions = preferences['dietaryRestrictions'] as List<String>;
        buffer.writeln('- Dietary restrictions: ${restrictions.join(', ')}');
      }
      buffer.writeln();
    }
    
    buffer.writeln(_getRecipeFormatInstructions());
    
    return buffer.toString();
  }

  String _buildYoutubePrompt(
    String captions, 
    Map<String, dynamic> videoInfo, 
    Map<String, dynamic>? preferences,
  ) {
    final buffer = StringBuffer();
    
    buffer.writeln('Create a detailed recipe based on this cooking video:');
    buffer.writeln();
    buffer.writeln('Video Title: ${videoInfo['title'] ?? 'Unknown'}');
    buffer.writeln('Channel: ${videoInfo['channel'] ?? 'Unknown'}');
    buffer.writeln('Duration: ${videoInfo['duration'] ?? 'Unknown'}');
    buffer.writeln();
    buffer.writeln('Video Captions/Transcript:');
    buffer.writeln(captions);
    buffer.writeln();
    
    buffer.writeln('Please extract:');
    buffer.writeln('- Complete ingredient list with quantities');
    buffer.writeln('- Step-by-step cooking instructions');
    buffer.writeln('- Cooking times and temperatures mentioned');
    buffer.writeln('- Serving size and nutritional information if available');
    buffer.writeln();
    
    if (preferences != null) {
      buffer.writeln('Please consider these preferences:');
      if (preferences['dietaryRestrictions'] != null) {
        final restrictions = preferences['dietaryRestrictions'] as List<String>;
        buffer.writeln('- Dietary restrictions: ${restrictions.join(', ')}');
      }
      buffer.writeln();
    }
    
    buffer.writeln(_getRecipeFormatInstructions());
    
    return buffer.toString();
  }

  String _getRecipeFormatInstructions() {
    return '''
Please format the response as a structured recipe with the following sections:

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
- Calories: [estimated calories - be specific, e.g., 320]
- Protein: [grams - be specific, e.g., 25.5]
- Carbs: [grams - be specific, e.g., 35.2]
- Fat: [grams - be specific, e.g., 12.8]
- Fiber: [grams - be specific, e.g., 6.3]
- Sugar: [grams - be specific, e.g., 8.1]
- Sodium: [mg - be specific, e.g., 450]

TAGS: [comma-separated tags like vegetarian, gluten-free, etc.]

IMPORTANT: Please provide realistic nutritional values based on the ingredients and portions. Do not use zeros or placeholder values.
Please ensure all measurements are clear and cooking instructions are detailed enough for a beginner to follow.
''';
  }

  String _getRecipeFormatInstructionsWithGroceryList() {
    return '''
Please format the response as a structured recipe with the following sections:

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

GROCERY_LIST:
- [Grocery item 1 - simplified for shopping]
- [Grocery item 2 - simplified for shopping]
[Continue for all grocery items needed]

INSTRUCTIONS:
1. [Step 1 with detailed instructions]
2. [Step 2 with detailed instructions]
[Continue for all steps]

NUTRITION (per serving):
- Calories: [estimated calories - be specific, e.g., 320]
- Protein: [grams - be specific, e.g., 25.5]
- Carbs: [grams - be specific, e.g., 35.2]
- Fat: [grams - be specific, e.g., 12.8]
- Fiber: [grams - be specific, e.g., 6.3]
- Sugar: [grams - be specific, e.g., 8.1]
- Sodium: [mg - be specific, e.g., 450]

TAGS: [comma-separated tags like vegetarian, gluten-free, etc.]

IMPORTANT: Please provide realistic nutritional values based on the ingredients and portions. Do not use zeros or placeholder values.
Please ensure all measurements are clear and cooking instructions are detailed enough for a beginner to follow.
The grocery list should contain simplified ingredient names suitable for shopping (e.g., "2 lbs chicken breast" becomes "Chicken breast").
''';
  }

  Recipe _parseRecipeFromResponse(String response) {
    try {
      final lines = response.split('\n');
      
      String title = 'Generated Recipe';
      String description = '';
      int servings = 4;
      int prepTime = 0;
      int cookTime = 0;
      String difficulty = 'medium';
      String cuisine = 'International';
      List<String> ingredients = [];
      List<CookingStep> steps = [];
      
      // Initialize with default values instead of zeros
      int calories = 250;
      double protein = 15.0;
      double carbs = 30.0;
      double fat = 8.0;
      double fiber = 5.0;
      double sugar = 5.0;
      double sodium = 300.0;
      
      List<String> tags = [];

      String currentSection = '';
      int stepNumber = 1;

      for (String line in lines) {
        final trimmedLine = line.trim();
        
        if (trimmedLine.startsWith('TITLE:')) {
          title = trimmedLine.substring(6).trim();
        } else if (trimmedLine.startsWith('DESCRIPTION:')) {
          description = trimmedLine.substring(12).trim();
        } else if (trimmedLine.startsWith('SERVINGS:')) {
          servings = int.tryParse(trimmedLine.substring(9).trim()) ?? 4;
        } else if (trimmedLine.startsWith('PREP_TIME:')) {
          prepTime = int.tryParse(trimmedLine.substring(10).trim().replaceAll(RegExp(r'[^\d]'), '')) ?? 0;
        } else if (trimmedLine.startsWith('COOK_TIME:')) {
          cookTime = int.tryParse(trimmedLine.substring(10).trim().replaceAll(RegExp(r'[^\d]'), '')) ?? 0;
        } else if (trimmedLine.startsWith('DIFFICULTY:')) {
          difficulty = trimmedLine.substring(11).trim().toLowerCase();
        } else if (trimmedLine.startsWith('CUISINE:')) {
          cuisine = trimmedLine.substring(8).trim();
        } else if (trimmedLine == 'INGREDIENTS:') {
          currentSection = 'ingredients';
        } else if (trimmedLine == 'INSTRUCTIONS:') {
          currentSection = 'instructions';
        } else if (trimmedLine.startsWith('NUTRITION')) {
          currentSection = 'nutrition';
        } else if (trimmedLine.startsWith('TAGS:')) {
          tags = trimmedLine.substring(5).trim().split(',').map((tag) => tag.trim()).toList();
        } else if (currentSection == 'ingredients' && trimmedLine.startsWith('-')) {
          ingredients.add(trimmedLine.substring(1).trim());
        } else if (currentSection == 'instructions' && RegExp(r'^\d+\.').hasMatch(trimmedLine)) {
          final instruction = trimmedLine.replaceFirst(RegExp(r'^\d+\.\s*'), '');
          steps.add(CookingStep(
            stepNumber: stepNumber++,
            instruction: instruction,
            cookingTime: Duration(minutes: 5), // Default cooking time
          ));
        } else if (currentSection == 'nutrition' && trimmedLine.contains(':')) {
          final parts = trimmedLine.split(':');
          if (parts.length == 2) {
            final key = parts[0].trim().toLowerCase();
            final value = parts[1].trim().replaceAll(RegExp(r'[^\d.]'), '');
            final numValue = double.tryParse(value);
            
            if (numValue != null && numValue > 0) {
              switch (key) {
                case 'calories':
                  calories = numValue.toInt();
                  break;
                case 'protein':
                  protein = numValue;
                  break;
                case 'carbs':
                case 'carbohydrates':
                  carbs = numValue;
                  break;
                case 'fat':
                  fat = numValue;
                  break;
                case 'fiber':
                  fiber = numValue;
                  break;
                case 'sugar':
                  sugar = numValue;
                  break;
                case 'sodium':
                  sodium = numValue;
                  break;
              }
            }
          }
        }
      }

      // If no nutritional info was parsed, estimate based on ingredients
      if (calories == 250 && protein == 15.0) {
        final estimatedNutrition = _estimateNutritionFromIngredients(ingredients, servings);
        calories = (estimatedNutrition['calories'] ?? calories.toDouble()).toInt();
        protein = estimatedNutrition['protein'] ?? protein;
        carbs = estimatedNutrition['carbs'] ?? carbs;
        fat = estimatedNutrition['fat'] ?? fat;
        fiber = estimatedNutrition['fiber'] ?? fiber;
      }

      final nutritionalInfo = NutritionalInfo(
        calories: calories,
        protein: protein,
        carbs: carbs,
        fat: fat,
        fiber: fiber,
        highlights: _generateNutritionalHighlights(calories, protein, carbs, fat, fiber),
        sugar: sugar,
        sodium: sodium,
      );

      return Recipe(
        id: _uuid.v4(),
        name: title,
        description: description,
        imageUrl: '', // Will be set later if needed
        rating: 0.0,
        durationMinutes: prepTime + cookTime,
        servings: servings,
        ingredients: ingredients,
        steps: steps,
        authorName: 'AI Chef',
        createdAt: DateTime.now(),
        nutritionalInfo: nutritionalInfo,
        tags: tags,
        cuisine: cuisine,
        difficulty: DifficultyLevel.values.firstWhere(
          (d) => d.name == difficulty,
          orElse: () => DifficultyLevel.medium,
        ),
        source: RecipeSource.ai,
      );
    } catch (e) {
      throw GeminiException('Failed to parse recipe from AI response: $e');
    }
  }

  Map<String, dynamic> _parseRecipeWithGroceryListFromResponse(String response) {
    try {
      final lines = response.split('\n');
      
      String title = 'Generated Recipe';
      String description = '';
      int servings = 4;
      int prepTime = 0;
      int cookTime = 0;
      String difficulty = 'medium';
      String cuisine = 'International';
      List<String> ingredients = [];
      List<String> groceryList = [];
      List<CookingStep> steps = [];
      
      // Initialize with default values instead of zeros
      int calories = 250;
      double protein = 15.0;
      double carbs = 30.0;
      double fat = 8.0;
      double fiber = 5.0;
      double sugar = 5.0;
      double sodium = 300.0;
      
      List<String> tags = [];

      String currentSection = '';
      int stepNumber = 1;

      for (String line in lines) {
        final trimmedLine = line.trim();
        
        if (trimmedLine.startsWith('TITLE:')) {
          title = trimmedLine.substring(6).trim();
        } else if (trimmedLine.startsWith('DESCRIPTION:')) {
          description = trimmedLine.substring(12).trim();
        } else if (trimmedLine.startsWith('SERVINGS:')) {
          servings = int.tryParse(trimmedLine.substring(9).trim()) ?? 4;
        } else if (trimmedLine.startsWith('PREP_TIME:')) {
          prepTime = int.tryParse(trimmedLine.substring(10).trim().replaceAll(RegExp(r'[^\d]'), '')) ?? 0;
        } else if (trimmedLine.startsWith('COOK_TIME:')) {
          cookTime = int.tryParse(trimmedLine.substring(10).trim().replaceAll(RegExp(r'[^\d]'), '')) ?? 0;
        } else if (trimmedLine.startsWith('DIFFICULTY:')) {
          difficulty = trimmedLine.substring(11).trim().toLowerCase();
        } else if (trimmedLine.startsWith('CUISINE:')) {
          cuisine = trimmedLine.substring(8).trim();
        } else if (trimmedLine == 'INGREDIENTS:') {
          currentSection = 'ingredients';
        } else if (trimmedLine == 'GROCERY_LIST:') {
          currentSection = 'grocery_list';
        } else if (trimmedLine == 'INSTRUCTIONS:') {
          currentSection = 'instructions';
        } else if (trimmedLine.startsWith('NUTRITION')) {
          currentSection = 'nutrition';
        } else if (trimmedLine.startsWith('TAGS:')) {
          tags = trimmedLine.substring(5).trim().split(',').map((tag) => tag.trim()).toList();
        } else if (currentSection == 'ingredients' && trimmedLine.startsWith('-')) {
          ingredients.add(trimmedLine.substring(1).trim());
        } else if (currentSection == 'grocery_list' && trimmedLine.startsWith('-')) {
          groceryList.add(trimmedLine.substring(1).trim());
        } else if (currentSection == 'instructions' && RegExp(r'^\d+\.').hasMatch(trimmedLine)) {
          final instruction = trimmedLine.replaceFirst(RegExp(r'^\d+\.\s*'), '');
          steps.add(CookingStep(
            stepNumber: stepNumber++,
            instruction: instruction,
            cookingTime: Duration(minutes: 5), // Default cooking time
          ));
        } else if (currentSection == 'nutrition' && trimmedLine.contains(':')) {
          final parts = trimmedLine.split(':');
          if (parts.length == 2) {
            final key = parts[0].trim().toLowerCase();
            final value = parts[1].trim().replaceAll(RegExp(r'[^\d.]'), '');
            final numValue = double.tryParse(value);
            
            if (numValue != null && numValue > 0) {
              switch (key) {
                case 'calories':
                  calories = numValue.toInt();
                  break;
                case 'protein':
                  protein = numValue;
                  break;
                case 'carbs':
                case 'carbohydrates':
                  carbs = numValue;
                  break;
                case 'fat':
                  fat = numValue;
                  break;
                case 'fiber':
                  fiber = numValue;
                  break;
                case 'sugar':
                  sugar = numValue;
                  break;
                case 'sodium':
                  sodium = numValue;
                  break;
              }
            }
          }
        }
      }

      // If no nutritional info was parsed, estimate based on ingredients
      if (calories == 250 && protein == 15.0) {
        final estimatedNutrition = _estimateNutritionFromIngredients(ingredients, servings);
        calories = (estimatedNutrition['calories'] ?? calories.toDouble()).toInt();
        protein = estimatedNutrition['protein'] ?? protein;
        carbs = estimatedNutrition['carbs'] ?? carbs;
        fat = estimatedNutrition['fat'] ?? fat;
        fiber = estimatedNutrition['fiber'] ?? fiber;
      }

      final nutritionalInfo = NutritionalInfo(
        calories: calories,
        protein: protein,
        carbs: carbs,
        fat: fat,
        fiber: fiber,
        highlights: _generateNutritionalHighlights(calories, protein, carbs, fat, fiber),
        sugar: sugar,
        sodium: sodium,
      );

      final recipe = Recipe(
        id: _uuid.v4(),
        name: title,
        description: description,
        imageUrl: '', // Will be set later if needed
        rating: 0.0,
        durationMinutes: prepTime + cookTime,
        servings: servings,
        ingredients: ingredients,
        steps: steps,
        authorName: 'AI Chef',
        createdAt: DateTime.now(),
        nutritionalInfo: nutritionalInfo,
        tags: tags,
        cuisine: cuisine,
        difficulty: DifficultyLevel.values.firstWhere(
          (d) => d.name == difficulty,
          orElse: () => DifficultyLevel.medium,
        ),
        source: RecipeSource.ai,
      );

      return {
        'recipe': recipe,
        'groceryList': groceryList,
      };
    } catch (e) {
      throw GeminiException('Failed to parse recipe with grocery list from AI response: $e');
    }
  }

  Map<String, double> _estimateNutritionFromIngredients(List<String> ingredients, int servings) {
    // Simple nutrition estimation based on common ingredients
    double calories = 200.0;
    double protein = 12.0;
    double carbs = 25.0;
    double fat = 8.0;
    double fiber = 4.0;

    for (final ingredient in ingredients) {
      final lowerIngredient = ingredient.toLowerCase();
      
      // Protein sources
      if (lowerIngredient.contains('chicken') || lowerIngredient.contains('beef') || 
          lowerIngredient.contains('fish') || lowerIngredient.contains('salmon')) {
        calories += 150;
        protein += 25;
        fat += 5;
      } else if (lowerIngredient.contains('egg')) {
        calories += 70;
        protein += 6;
        fat += 5;
      } else if (lowerIngredient.contains('tofu') || lowerIngredient.contains('beans')) {
        calories += 80;
        protein += 8;
        carbs += 6;
        fiber += 3;
      }
      
      // Carb sources
      else if (lowerIngredient.contains('rice') || lowerIngredient.contains('pasta') || 
               lowerIngredient.contains('bread') || lowerIngredient.contains('quinoa')) {
        calories += 100;
        carbs += 20;
        protein += 3;
        fiber += 2;
      } else if (lowerIngredient.contains('potato')) {
        calories += 80;
        carbs += 18;
        fiber += 2;
      }
      
      // Vegetables
      else if (lowerIngredient.contains('broccoli') || lowerIngredient.contains('spinach') ||
               lowerIngredient.contains('kale') || lowerIngredient.contains('lettuce')) {
        calories += 20;
        carbs += 4;
        fiber += 2;
        protein += 2;
      } else if (lowerIngredient.contains('tomato') || lowerIngredient.contains('onion') ||
                 lowerIngredient.contains('pepper')) {
        calories += 15;
        carbs += 3;
        fiber += 1;
      }
      
      // Fats
      else if (lowerIngredient.contains('oil') || lowerIngredient.contains('butter')) {
        calories += 120;
        fat += 14;
      } else if (lowerIngredient.contains('avocado')) {
        calories += 160;
        fat += 15;
        fiber += 7;
      } else if (lowerIngredient.contains('nuts') || lowerIngredient.contains('seeds')) {
        calories += 100;
        fat += 8;
        protein += 4;
        fiber += 2;
      }
    }

    // Adjust for servings
    return {
      'calories': calories / servings,
      'protein': protein / servings,
      'carbs': carbs / servings,
      'fat': fat / servings,
      'fiber': fiber / servings,
    };
  }

  List<String> _generateNutritionalHighlights(int calories, double protein, double carbs, double fat, double fiber) {
    List<String> highlights = [];
    
    if (protein >= 20) {
      highlights.add('High Protein');
    } else if (protein >= 10) {
      highlights.add('Good Protein Source');
    }
    
    if (fiber >= 5) {
      highlights.add('High Fiber');
    } else if (fiber >= 3) {
      highlights.add('Good Fiber Source');
    }
    
    if (calories <= 300) {
      highlights.add('Low Calorie');
    } else if (calories >= 500) {
      highlights.add('High Energy');
    }
    
    if (fat <= 5) {
      highlights.add('Low Fat');
    }
    
    if (carbs <= 15) {
      highlights.add('Low Carb');
    } else if (carbs >= 40) {
      highlights.add('High Carb');
    }
    
    return highlights;
  }
}

class GeminiException implements Exception {
  final String message;
  
  const GeminiException(this.message);
  
  @override
  String toString() => 'GeminiException: $message';
}