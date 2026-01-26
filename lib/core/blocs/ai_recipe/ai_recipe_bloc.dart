import 'dart:async';
import 'dart:io';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';
import '../../repositories/ai_recipe_repository.dart';
import '../../services/gemini_service.dart';
import '../../services/youtube_service.dart';
import '../../models/ai_recipe_model.dart';
import 'ai_recipe_event.dart';
import 'ai_recipe_state.dart';

class AIRecipeBloc extends Bloc<AIRecipeEvent, AIRecipeState> {
  final AIRecipeRepository _repository;
  final GeminiService _geminiService;
  final YoutubeService _youtubeService;
  final String _userId;
  final _uuid = const Uuid();

  AIRecipeBloc({
    required AIRecipeRepository repository,
    required GeminiService geminiService,
    required YoutubeService youtubeService,
    required String userId,
  })  : _repository = repository,
        _geminiService = geminiService,
        _youtubeService = youtubeService,
        _userId = userId,
        super(const AIRecipeInitial()) {
    
    on<AIRecipeGenerateFromText>(_onGenerateFromText);
    on<AIRecipeGenerateFromImage>(_onGenerateFromImage);
    on<AIRecipeGenerateFromYoutube>(_onGenerateFromYoutube);
    on<AIRecipeLoadHistory>(_onLoadHistory);
    on<AIRecipeCheckUsageLimit>(_onCheckUsageLimit);
    on<AIRecipeUpdateUsageLimit>(_onUpdateUsageLimit);
    on<AIRecipeCancelGeneration>(_onCancelGeneration);
    on<AIRecipeRetryGeneration>(_onRetryGeneration);
    on<AIRecipeDeleteFromHistory>(_onDeleteFromHistory);
    on<AIRecipeSaveGenerated>(_onSaveGenerated);
    on<AIRecipeShareGenerated>(_onShareGenerated);
  }

  Future<void> _onGenerateFromText(
    AIRecipeGenerateFromText event,
    Emitter<AIRecipeState> emit,
  ) async {
    try {
      // Check usage limit first
      final usageLimit = await _repository.getUserUsageLimit(_userId);
      if (!usageLimit.canMakeRequest) {
        emit(AIRecipeUsageLimitExceeded(
          usageLimit: usageLimit,
          message: 'Daily or monthly limit exceeded. Upgrade to premium for unlimited access.',
        ));
        return;
      }

      // Create request
      final request = AIRecipeRequest(
        id: _uuid.v4(),
        userId: _userId,
        type: AIRequestType.text,
        textPrompt: event.prompt,
        preferences: event.preferences,
        createdAt: DateTime.now(),
      );

      emit(AIRecipeGenerating(
        request: request,
        currentStep: 'Processing your request...',
        progress: 0.1,
      ));

      // Save request
      await _repository.saveRequest(request);

      emit(AIRecipeGenerating(
        request: request,
        currentStep: 'Generating recipe with AI...',
        progress: 0.3,
      ));

      // Generate recipe with grocery list using Gemini
      final result = await _geminiService.generateRecipeWithGroceryList(
        prompt: event.prompt,
        preferences: event.preferences,
      );

      emit(AIRecipeGenerating(
        request: request,
        currentStep: 'Finalizing recipe...',
        progress: 0.8,
      ));

      // Create response
      final response = AIRecipeResponse(
        id: _uuid.v4(),
        requestId: request.id,
        recipe: result['recipe'],
        groceryList: result['groceryList'],
        status: AIResponseStatus.completed,
        createdAt: DateTime.now(),
      );

      // Save response
      await _repository.saveResponse(response);

      // Update usage limit
      await _repository.incrementUsage(_userId);

      // Emit success with updated usage info
      final updatedUsageLimit = await _repository.getUserUsageLimit(_userId);
      emit(AIRecipeGenerated(
        response: response, 
        request: request,
        usageLimit: updatedUsageLimit,
      ));
    } catch (e) {
      emit(AIRecipeError(
        message: e.toString(),
        isRetryable: true,
      ));
    }
  }

  Future<void> _onGenerateFromImage(
    AIRecipeGenerateFromImage event,
    Emitter<AIRecipeState> emit,
  ) async {
    try {
      // Check usage limit first
      final usageLimit = await _repository.getUserUsageLimit(_userId);
      if (!usageLimit.canMakeRequest) {
        emit(AIRecipeUsageLimitExceeded(
          usageLimit: usageLimit,
          message: 'Daily or monthly limit exceeded. Upgrade to premium for unlimited access.',
        ));
        return;
      }

      // Create request
      final request = AIRecipeRequest(
        id: _uuid.v4(),
        userId: _userId,
        type: AIRequestType.image,
        imageUrl: event.imagePath,
        textPrompt: event.additionalPrompt,
        preferences: event.preferences,
        createdAt: DateTime.now(),
      );

      emit(AIRecipeImageProcessing(
        imagePath: event.imagePath,
        currentStep: 'Analyzing image...',
        progress: 0.1,
      ));

      // Save request
      await _repository.saveRequest(request);

      emit(AIRecipeImageProcessing(
        imagePath: event.imagePath,
        currentStep: 'Identifying ingredients and dishes...',
        progress: 0.3,
      ));

      // Read image file
      final imageFile = File(event.imagePath);
      final imageBytes = await imageFile.readAsBytes();

      emit(AIRecipeImageProcessing(
        imagePath: event.imagePath,
        currentStep: 'Generating recipe from image...',
        progress: 0.6,
      ));

      // Generate recipe using Gemini Vision
      final recipe = await _geminiService.generateRecipeFromImage(
        imageBytes: imageBytes,
        additionalPrompt: event.additionalPrompt,
        preferences: event.preferences,
      );

      emit(AIRecipeImageProcessing(
        imagePath: event.imagePath,
        currentStep: 'Finalizing recipe...',
        progress: 0.9,
      ));

      // Create response
      final response = AIRecipeResponse(
        id: _uuid.v4(),
        requestId: request.id,
        recipe: recipe,
        status: AIResponseStatus.completed,
        createdAt: DateTime.now(),
      );

      // Save response
      await _repository.saveResponse(response);

      // Update usage limit
      await _repository.incrementUsage(_userId);

      emit(AIRecipeGenerated(response: response, request: request));
    } catch (e) {
      emit(AIRecipeError(
        message: e.toString(),
        isRetryable: true,
      ));
    }
  }

  Future<void> _onGenerateFromYoutube(
    AIRecipeGenerateFromYoutube event,
    Emitter<AIRecipeState> emit,
  ) async {
    try {
      // Check usage limit first
      final usageLimit = await _repository.getUserUsageLimit(_userId);
      if (!usageLimit.canMakeRequest) {
        emit(AIRecipeUsageLimitExceeded(
          usageLimit: usageLimit,
          message: 'Daily or monthly limit exceeded. Upgrade to premium for unlimited access.',
        ));
        return;
      }

      // Create request
      final request = AIRecipeRequest(
        id: _uuid.v4(),
        userId: _userId,
        type: AIRequestType.youtube,
        youtubeUrl: event.youtubeUrl,
        preferences: event.preferences,
        createdAt: DateTime.now(),
      );

      emit(AIRecipeYoutubeProcessing(
        youtubeUrl: event.youtubeUrl,
        currentStep: 'Extracting video information...',
        progress: 0.1,
      ));

      // Save request
      await _repository.saveRequest(request);

      emit(AIRecipeYoutubeProcessing(
        youtubeUrl: event.youtubeUrl,
        currentStep: 'Analyzing video content...',
        progress: 0.3,
      ));

      // Extract captions from YouTube video using the singleton instance
      final captions = await YoutubeService.instance.extractCaptions(event.youtubeUrl);

      emit(AIRecipeYoutubeProcessing(
        youtubeUrl: event.youtubeUrl,
        currentStep: 'Getting video metadata...',
        progress: 0.5,
      ));

      // Get video metadata
      final videoInfo = await YoutubeService.instance.getVideoInfo(event.youtubeUrl);

      emit(AIRecipeYoutubeProcessing(
        youtubeUrl: event.youtubeUrl,
        currentStep: 'Generating recipe from video content...',
        progress: 0.7,
      ));

      // Generate recipe with grocery list using Gemini
      final result = await _geminiService.generateRecipeWithGroceryList(
        prompt: '''
Based on this YouTube cooking video:
Title: ${videoInfo['title']}
Channel: ${videoInfo['channel']}

Video Content Analysis:
$captions

Please create a detailed recipe based on the cooking instructions and techniques shown in this video. Include:
- Complete ingredients list with measurements
- Step-by-step cooking instructions
- Cooking times and temperatures
- Serving size and nutritional highlights
- Any special techniques or tips mentioned

If the video content analysis doesn't provide complete details, please create a comprehensive recipe based on the video title and typical cooking methods for this type of dish.
        ''',
        preferences: event.preferences,
      );

      emit(AIRecipeYoutubeProcessing(
        youtubeUrl: event.youtubeUrl,
        currentStep: 'Finalizing recipe...',
        progress: 0.9,
      ));

      // Create response
      final response = AIRecipeResponse(
        id: _uuid.v4(),
        requestId: request.id,
        recipe: result['recipe'],
        groceryList: result['groceryList'],
        status: AIResponseStatus.completed,
        createdAt: DateTime.now(),
      );

      // Save response
      await _repository.saveResponse(response);

      // Update usage limit
      await _repository.incrementUsage(_userId);

      // Emit success with updated usage info
      final updatedUsageLimit = await _repository.getUserUsageLimit(_userId);
      emit(AIRecipeGenerated(
        response: response, 
        request: request,
        usageLimit: updatedUsageLimit,
      ));
    } catch (e) {
      emit(AIRecipeError(
        message: 'YouTube processing failed: ${e.toString()}',
        isRetryable: true,
      ));
    }
  }

  Future<void> _onLoadHistory(
    AIRecipeLoadHistory event,
    Emitter<AIRecipeState> emit,
  ) async {
    try {
      if (state is! AIRecipeHistoryLoaded) {
        emit(const AIRecipeLoading(message: 'Loading history...'));
      }

      final requests = await _repository.getUserRequests(
        userId: _userId,
        limit: event.limit ?? 20,
        offset: event.offset ?? 0,
      );

      final responses = await _repository.getUserResponses(
        userId: _userId,
        limit: event.limit ?? 20,
        offset: event.offset ?? 0,
      );

      final usageLimit = await _repository.getUserUsageLimit(_userId);

      if (state is AIRecipeHistoryLoaded && event.offset != null && event.offset! > 0) {
        final currentState = state as AIRecipeHistoryLoaded;
        emit(currentState.copyWith(
          requests: [...currentState.requests, ...requests],
          responses: [...currentState.responses, ...responses],
          hasReachedMax: requests.length < (event.limit ?? 20),
          usageLimit: usageLimit,
        ));
      } else {
        emit(AIRecipeHistoryLoaded(
          requests: requests,
          responses: responses,
          hasReachedMax: requests.length < (event.limit ?? 20),
          usageLimit: usageLimit,
        ));
      }
    } catch (e) {
      emit(AIRecipeError(message: e.toString()));
    }
  }

  Future<void> _onCheckUsageLimit(
    AIRecipeCheckUsageLimit event,
    Emitter<AIRecipeState> emit,
  ) async {
    try {
      final usageLimit = await _repository.getUserUsageLimit(_userId);
      emit(AIRecipeUsageLimitLoaded(usageLimit: usageLimit));
    } catch (e) {
      emit(AIRecipeError(message: e.toString()));
    }
  }

  Future<void> _onUpdateUsageLimit(
    AIRecipeUpdateUsageLimit event,
    Emitter<AIRecipeState> emit,
  ) async {
    try {
      await _repository.updateUsageLimit(event.usageLimit);
      emit(AIRecipeUsageLimitLoaded(usageLimit: event.usageLimit));
    } catch (e) {
      emit(AIRecipeError(message: e.toString()));
    }
  }

  Future<void> _onCancelGeneration(
    AIRecipeCancelGeneration event,
    Emitter<AIRecipeState> emit,
  ) async {
    try {
      await _repository.cancelRequest(event.requestId);
      emit(const AIRecipeOperationSuccess(
        message: 'Generation cancelled',
        operationType: 'cancel',
      ));
    } catch (e) {
      emit(AIRecipeError(message: e.toString()));
    }
  }

  Future<void> _onRetryGeneration(
    AIRecipeRetryGeneration event,
    Emitter<AIRecipeState> emit,
  ) async {
    try {
      final originalRequest = await _repository.getRequest(event.requestId);
      
      switch (originalRequest.type) {
        case AIRequestType.text:
          add(AIRecipeGenerateFromText(
            prompt: originalRequest.textPrompt!,
            preferences: originalRequest.preferences,
          ));
          break;
        case AIRequestType.image:
          add(AIRecipeGenerateFromImage(
            imagePath: originalRequest.imageUrl!,
            additionalPrompt: originalRequest.textPrompt,
            preferences: originalRequest.preferences,
          ));
          break;
        case AIRequestType.youtube:
          add(AIRecipeGenerateFromYoutube(
            youtubeUrl: originalRequest.youtubeUrl!,
            preferences: originalRequest.preferences,
          ));
          break;
      }
    } catch (e) {
      emit(AIRecipeError(message: e.toString()));
    }
  }

  Future<void> _onDeleteFromHistory(
    AIRecipeDeleteFromHistory event,
    Emitter<AIRecipeState> emit,
  ) async {
    try {
      await _repository.deleteRequest(event.requestId);
      
      if (state is AIRecipeHistoryLoaded) {
        final currentState = state as AIRecipeHistoryLoaded;
        final updatedRequests = currentState.requests
            .where((request) => request.id != event.requestId)
            .toList();
        final updatedResponses = currentState.responses
            .where((response) => response.requestId != event.requestId)
            .toList();
        
        emit(currentState.copyWith(
          requests: updatedRequests,
          responses: updatedResponses,
        ));
      }

      emit(const AIRecipeOperationSuccess(
        message: 'Deleted from history',
        operationType: 'delete',
      ));
    } catch (e) {
      emit(AIRecipeError(message: e.toString()));
    }
  }

  Future<void> _onSaveGenerated(
    AIRecipeSaveGenerated event,
    Emitter<AIRecipeState> emit,
  ) async {
    try {
      await _repository.saveGeneratedRecipe(event.responseId, event.saveToProfile);
      
      emit(const AIRecipeOperationSuccess(
        message: 'Recipe saved successfully',
        operationType: 'save',
      ));
    } catch (e) {
      emit(AIRecipeError(message: e.toString()));
    }
  }

  Future<void> _onShareGenerated(
    AIRecipeShareGenerated event,
    Emitter<AIRecipeState> emit,
  ) async {
    try {
      await _repository.shareGeneratedRecipe(event.responseId, event.shareToCommunity);
      
      emit(AIRecipeOperationSuccess(
        message: event.shareToCommunity 
            ? 'Recipe shared to community' 
            : 'Recipe shared successfully',
        operationType: 'share',
      ));
    } catch (e) {
      emit(AIRecipeError(message: e.toString()));
    }
  }
}