import 'package:flutter_test/flutter_test.dart';
import 'package:letscook/core/models/navigation_model.dart';

void main() {
  group('LoadingState Model Tests', () {
    test('should create loading state with default values', () {
      const loadingState = LoadingState();

      expect(loadingState.isLoading, false);
      expect(loadingState.message, null);
      expect(loadingState.progress, null);
    });

    test('should create loading state with custom values', () {
      const loadingState = LoadingState(
        isLoading: true,
        message: 'Loading recipes...',
        progress: 0.75,
      );

      expect(loadingState.isLoading, true);
      expect(loadingState.message, 'Loading recipes...');
      expect(loadingState.progress, 0.75);
    });

    test('should serialize to JSON correctly', () {
      const loadingState = LoadingState(
        isLoading: true,
        message: 'Processing...',
        progress: 0.5,
      );

      final json = loadingState.toJson();

      expect(json['isLoading'], true);
      expect(json['message'], 'Processing...');
      expect(json['progress'], 0.5);
    });

    test('should deserialize from JSON correctly', () {
      final json = {
        'isLoading': true,
        'message': 'Generating recipe...',
        'progress': 0.8,
      };

      final loadingState = LoadingState.fromJson(json);

      expect(loadingState.isLoading, true);
      expect(loadingState.message, 'Generating recipe...');
      expect(loadingState.progress, 0.8);
    });

    test('should handle copyWith correctly', () {
      const originalState = LoadingState(
        isLoading: false,
        message: 'Initial message',
      );

      final updatedState = originalState.copyWith(
        isLoading: true,
        progress: 0.3,
      );

      expect(updatedState.isLoading, true);
      expect(updatedState.message, 'Initial message'); // unchanged
      expect(updatedState.progress, 0.3);
    });

    test('should handle null values in JSON correctly', () {
      final json = {
        'isLoading': false,
        'message': null,
        'progress': null,
      };

      final loadingState = LoadingState.fromJson(json);

      expect(loadingState.isLoading, false);
      expect(loadingState.message, null);
      expect(loadingState.progress, null);
    });
  });

  group('ErrorState Model Tests', () {
    late ErrorState testError;

    setUp(() {
      testError = ErrorState(
        message: 'Network connection failed',
        code: 'NETWORK_ERROR',
        timestamp: DateTime(2024, 1, 1),
        details: {'url': 'https://api.example.com', 'timeout': 30},
      );
    });

    test('should create error state with valid data', () {
      expect(testError.message, 'Network connection failed');
      expect(testError.code, 'NETWORK_ERROR');
      expect(testError.timestamp, DateTime(2024, 1, 1));
      expect(testError.details, {'url': 'https://api.example.com', 'timeout': 30});
    });

    test('should create error state with minimal data', () {
      final minimalError = ErrorState(
        message: 'Simple error',
        timestamp: DateTime(2024, 1, 1),
      );

      expect(minimalError.message, 'Simple error');
      expect(minimalError.code, null);
      expect(minimalError.details, null);
    });

    test('should serialize to JSON correctly', () {
      final json = testError.toJson();

      expect(json['message'], 'Network connection failed');
      expect(json['code'], 'NETWORK_ERROR');
      expect(json['timestamp'], '2024-01-01T00:00:00.000');
      expect(json['details'], {'url': 'https://api.example.com', 'timeout': 30});
    });

    test('should deserialize from JSON correctly', () {
      final json = {
        'message': 'Authentication failed',
        'code': 'AUTH_ERROR',
        'timestamp': '2024-01-02T12:00:00.000Z',
        'details': {'userId': 'user123', 'attempt': 3},
      };

      final errorState = ErrorState.fromJson(json);

      expect(errorState.message, 'Authentication failed');
      expect(errorState.code, 'AUTH_ERROR');
      expect(errorState.timestamp, DateTime.parse('2024-01-02T12:00:00.000Z'));
      expect(errorState.details, {'userId': 'user123', 'attempt': 3});
    });

    test('should handle copyWith correctly', () {
      final updatedError = testError.copyWith(
        message: 'Updated error message',
        code: 'UPDATED_ERROR',
      );

      expect(updatedError.message, 'Updated error message');
      expect(updatedError.code, 'UPDATED_ERROR');
      expect(updatedError.timestamp, testError.timestamp); // unchanged
      expect(updatedError.details, testError.details); // unchanged
    });

    test('should handle null values correctly', () {
      final json = {
        'message': 'Error without details',
        'code': null,
        'timestamp': '2024-01-01T00:00:00.000Z',
        'details': null,
      };

      final errorState = ErrorState.fromJson(json);

      expect(errorState.message, 'Error without details');
      expect(errorState.code, null);
      expect(errorState.details, null);
    });
  });

  group('AppTab Enum Tests', () {
    test('should have all expected app tabs', () {
      expect(AppTab.values, hasLength(4));
      expect(AppTab.values, contains(AppTab.home));
      expect(AppTab.values, contains(AppTab.aiRecipes));
      expect(AppTab.values, contains(AppTab.community));
      expect(AppTab.values, contains(AppTab.profile));
    });

    test('should have correct string names', () {
      expect(AppTab.home.name, 'home');
      expect(AppTab.aiRecipes.name, 'aiRecipes');
      expect(AppTab.community.name, 'community');
      expect(AppTab.profile.name, 'profile');
    });

    test('should maintain correct order', () {
      expect(AppTab.values[0], AppTab.home);
      expect(AppTab.values[1], AppTab.aiRecipes);
      expect(AppTab.values[2], AppTab.community);
      expect(AppTab.values[3], AppTab.profile);
    });
  });
}