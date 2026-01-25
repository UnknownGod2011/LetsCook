import 'package:equatable/equatable.dart';

enum AppTab {
  home,
  aiRecipes,
  community,
  profile,
}

class LoadingState extends Equatable {
  final bool isLoading;
  final String? message;
  final double? progress;

  const LoadingState({
    this.isLoading = false,
    this.message,
    this.progress,
  });

  LoadingState copyWith({
    bool? isLoading,
    String? message,
    double? progress,
  }) {
    return LoadingState(
      isLoading: isLoading ?? this.isLoading,
      message: message ?? this.message,
      progress: progress ?? this.progress,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'isLoading': isLoading,
      'message': message,
      'progress': progress,
    };
  }

  factory LoadingState.fromJson(Map<String, dynamic> json) {
    return LoadingState(
      isLoading: json['isLoading'] ?? false,
      message: json['message'],
      progress: (json['progress'] as num?)?.toDouble(),
    );
  }

  @override
  List<Object?> get props => [isLoading, message, progress];
}

class ErrorState extends Equatable {
  final String message;
  final String? code;
  final DateTime timestamp;
  final Map<String, dynamic>? details;

  const ErrorState({
    required this.message,
    this.code,
    required this.timestamp,
    this.details,
  });

  ErrorState copyWith({
    String? message,
    String? code,
    DateTime? timestamp,
    Map<String, dynamic>? details,
  }) {
    return ErrorState(
      message: message ?? this.message,
      code: code ?? this.code,
      timestamp: timestamp ?? this.timestamp,
      details: details ?? this.details,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'message': message,
      'code': code,
      'timestamp': timestamp.toIso8601String(),
      'details': details,
    };
  }

  factory ErrorState.fromJson(Map<String, dynamic> json) {
    return ErrorState(
      message: json['message'],
      code: json['code'],
      timestamp: DateTime.parse(json['timestamp']),
      details: json['details'],
    );
  }

  @override
  List<Object?> get props => [message, code, timestamp, details];
}