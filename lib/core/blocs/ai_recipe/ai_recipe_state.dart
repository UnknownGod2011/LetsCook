import 'package:equatable/equatable.dart';
import '../../models/ai_recipe_model.dart';

abstract class AIRecipeState extends Equatable {
  const AIRecipeState();

  @override
  List<Object?> get props => [];
}

class AIRecipeInitial extends AIRecipeState {
  const AIRecipeInitial();
}

class AIRecipeLoading extends AIRecipeState {
  final String? message;
  final double? progress;

  const AIRecipeLoading({
    this.message,
    this.progress,
  });

  @override
  List<Object?> get props => [message, progress];
}

class AIRecipeGenerating extends AIRecipeState {
  final AIRecipeRequest request;
  final String? currentStep;
  final double? progress;

  const AIRecipeGenerating({
    required this.request,
    this.currentStep,
    this.progress,
  });

  @override
  List<Object?> get props => [request, currentStep, progress];
}

class AIRecipeGenerated extends AIRecipeState {
  final AIRecipeResponse response;
  final AIRecipeRequest request;
  final AIUsageLimit? usageLimit;

  const AIRecipeGenerated({
    required this.response,
    required this.request,
    this.usageLimit,
  });

  @override
  List<Object?> get props => [response, request, usageLimit];
}

class AIRecipeHistoryLoaded extends AIRecipeState {
  final List<AIRecipeRequest> requests;
  final List<AIRecipeResponse> responses;
  final bool hasReachedMax;
  final AIUsageLimit? usageLimit;

  const AIRecipeHistoryLoaded({
    required this.requests,
    required this.responses,
    this.hasReachedMax = false,
    this.usageLimit,
  });

  AIRecipeHistoryLoaded copyWith({
    List<AIRecipeRequest>? requests,
    List<AIRecipeResponse>? responses,
    bool? hasReachedMax,
    AIUsageLimit? usageLimit,
  }) {
    return AIRecipeHistoryLoaded(
      requests: requests ?? this.requests,
      responses: responses ?? this.responses,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      usageLimit: usageLimit ?? this.usageLimit,
    );
  }

  AIRecipeResponse? getResponseForRequest(String requestId) {
    try {
      return responses.firstWhere((response) => response.requestId == requestId);
    } catch (e) {
      return null;
    }
  }

  @override
  List<Object?> get props => [requests, responses, hasReachedMax, usageLimit];
}

class AIRecipeUsageLimitLoaded extends AIRecipeState {
  final AIUsageLimit usageLimit;

  const AIRecipeUsageLimitLoaded({required this.usageLimit});

  @override
  List<Object?> get props => [usageLimit];
}

class AIRecipeUsageLimitExceeded extends AIRecipeState {
  final AIUsageLimit usageLimit;
  final String message;

  const AIRecipeUsageLimitExceeded({
    required this.usageLimit,
    required this.message,
  });

  @override
  List<Object?> get props => [usageLimit, message];
}

class AIRecipeError extends AIRecipeState {
  final String message;
  final String? errorCode;
  final AIRecipeRequest? failedRequest;
  final bool isRetryable;

  const AIRecipeError({
    required this.message,
    this.errorCode,
    this.failedRequest,
    this.isRetryable = true,
  });

  @override
  List<Object?> get props => [message, errorCode, failedRequest, isRetryable];
}

class AIRecipeOperationSuccess extends AIRecipeState {
  final String message;
  final String? operationType;
  final Map<String, dynamic>? data;

  const AIRecipeOperationSuccess({
    required this.message,
    this.operationType,
    this.data,
  });

  @override
  List<Object?> get props => [message, operationType, data];
}

class AIRecipeYoutubeProcessing extends AIRecipeState {
  final String youtubeUrl;
  final String currentStep;
  final double? progress;

  const AIRecipeYoutubeProcessing({
    required this.youtubeUrl,
    required this.currentStep,
    this.progress,
  });

  @override
  List<Object?> get props => [youtubeUrl, currentStep, progress];
}

class AIRecipeImageProcessing extends AIRecipeState {
  final String imagePath;
  final String currentStep;
  final double? progress;

  const AIRecipeImageProcessing({
    required this.imagePath,
    required this.currentStep,
    this.progress,
  });

  @override
  List<Object?> get props => [imagePath, currentStep, progress];
}