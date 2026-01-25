import 'package:equatable/equatable.dart';
import '../../models/ai_recipe_model.dart';

abstract class AIRecipeEvent extends Equatable {
  const AIRecipeEvent();

  @override
  List<Object?> get props => [];
}

class AIRecipeGenerateFromText extends AIRecipeEvent {
  final String prompt;
  final Map<String, dynamic>? preferences;

  const AIRecipeGenerateFromText({
    required this.prompt,
    this.preferences,
  });

  @override
  List<Object?> get props => [prompt, preferences];
}

class AIRecipeGenerateFromImage extends AIRecipeEvent {
  final String imagePath;
  final String? additionalPrompt;
  final Map<String, dynamic>? preferences;

  const AIRecipeGenerateFromImage({
    required this.imagePath,
    this.additionalPrompt,
    this.preferences,
  });

  @override
  List<Object?> get props => [imagePath, additionalPrompt, preferences];
}

class AIRecipeGenerateFromYoutube extends AIRecipeEvent {
  final String youtubeUrl;
  final Map<String, dynamic>? preferences;

  const AIRecipeGenerateFromYoutube({
    required this.youtubeUrl,
    this.preferences,
  });

  @override
  List<Object?> get props => [youtubeUrl, preferences];
}

class AIRecipeLoadHistory extends AIRecipeEvent {
  final int? limit;
  final int? offset;

  const AIRecipeLoadHistory({
    this.limit,
    this.offset,
  });

  @override
  List<Object?> get props => [limit, offset];
}

class AIRecipeCheckUsageLimit extends AIRecipeEvent {
  const AIRecipeCheckUsageLimit();
}

class AIRecipeUpdateUsageLimit extends AIRecipeEvent {
  final AIUsageLimit usageLimit;

  const AIRecipeUpdateUsageLimit({required this.usageLimit});

  @override
  List<Object?> get props => [usageLimit];
}

class AIRecipeCancelGeneration extends AIRecipeEvent {
  final String requestId;

  const AIRecipeCancelGeneration({required this.requestId});

  @override
  List<Object?> get props => [requestId];
}

class AIRecipeRetryGeneration extends AIRecipeEvent {
  final String requestId;

  const AIRecipeRetryGeneration({required this.requestId});

  @override
  List<Object?> get props => [requestId];
}

class AIRecipeDeleteFromHistory extends AIRecipeEvent {
  final String requestId;

  const AIRecipeDeleteFromHistory({required this.requestId});

  @override
  List<Object?> get props => [requestId];
}

class AIRecipeSaveGenerated extends AIRecipeEvent {
  final String responseId;
  final bool saveToProfile;

  const AIRecipeSaveGenerated({
    required this.responseId,
    this.saveToProfile = true,
  });

  @override
  List<Object?> get props => [responseId, saveToProfile];
}

class AIRecipeShareGenerated extends AIRecipeEvent {
  final String responseId;
  final bool shareToCommunity;

  const AIRecipeShareGenerated({
    required this.responseId,
    this.shareToCommunity = false,
  });

  @override
  List<Object?> get props => [responseId, shareToCommunity];
}