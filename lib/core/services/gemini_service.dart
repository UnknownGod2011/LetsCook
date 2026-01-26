import 'dart:typed_data';
import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:uuid/uuid.dart';
import '../models/recipe_model.dart';

class GeminiService {
  late final GenerativeModel _model;
  late final GenerativeModel _visionModel;
  final _uuid = const Uuid();

  GeminiService({String? apiKey}) {
    final key = apiKey ?? 'AIzaSyAojIky0CJ0GtjYo7Ixt4rlZsK3Z4gKbrg';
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
- Calories: [estimated calories]
- Protein: [grams]
- Carbs: [grams]
- Fat: [grams]
- Fiber: [grams]
- Sugar: [grams]
- Sodium: [mg]

TAGS: [comma-separated tags like vegetarian, gluten-free, etc.]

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
- Calories: [estimated calories]
- Protein: [grams]
- Carbs: [grams]
- Fat: [grams]
- Fiber: [grams]
- Sugar: [grams]
- Sodium: [mg]

TAGS: [comma-separated tags like vegetarian, gluten-free, etc.]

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
      NutritionalInfo nutritionalInfo = const NutritionalInfo(
        calories: 0,
        protein: 0,
        carbs: 0,
        fat: 0,
        fiber: 0,
        highlights: [],
        sugar: 0,
        sodium: 0,
      );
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
            final numValue = double.tryParse(value) ?? 0.0;
            
            switch (key) {
              case 'calories':
                nutritionalInfo = nutritionalInfo.copyWith(calories: numValue.toInt());
                break;
              case 'protein':
                nutritionalInfo = nutritionalInfo.copyWith(protein: numValue);
                break;
              case 'carbs':
                nutritionalInfo = nutritionalInfo.copyWith(carbs: numValue);
                break;
              case 'fat':
                nutritionalInfo = nutritionalInfo.copyWith(fat: numValue);
                break;
              case 'fiber':
                nutritionalInfo = nutritionalInfo.copyWith(fiber: numValue);
                break;
              case 'sugar':
                nutritionalInfo = nutritionalInfo.copyWith(sugar: numValue);
                break;
              case 'sodium':
                nutritionalInfo = nutritionalInfo.copyWith(sodium: numValue);
                break;
            }
          }
        }
      }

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
      NutritionalInfo nutritionalInfo = const NutritionalInfo(
        calories: 0,
        protein: 0,
        carbs: 0,
        fat: 0,
        fiber: 0,
        highlights: [],
        sugar: 0,
        sodium: 0,
      );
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
            final numValue = double.tryParse(value) ?? 0.0;
            
            switch (key) {
              case 'calories':
                nutritionalInfo = nutritionalInfo.copyWith(calories: numValue.toInt());
                break;
              case 'protein':
                nutritionalInfo = nutritionalInfo.copyWith(protein: numValue);
                break;
              case 'carbs':
                nutritionalInfo = nutritionalInfo.copyWith(carbs: numValue);
                break;
              case 'fat':
                nutritionalInfo = nutritionalInfo.copyWith(fat: numValue);
                break;
              case 'fiber':
                nutritionalInfo = nutritionalInfo.copyWith(fiber: numValue);
                break;
              case 'sugar':
                nutritionalInfo = nutritionalInfo.copyWith(sugar: numValue);
                break;
              case 'sodium':
                nutritionalInfo = nutritionalInfo.copyWith(sodium: numValue);
                break;
            }
          }
        }
      }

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
}

class GeminiException implements Exception {
  final String message;
  
  const GeminiException(this.message);
  
  @override
  String toString() => 'GeminiException: $message';
}