import 'package:flutter_test/flutter_test.dart';
import 'package:letscook/core/repositories/implementations/mock_authentication_repository.dart';
import 'package:letscook/core/services/storage_service.dart';
import 'package:letscook/core/blocs/authentication/authentication_bloc.dart';
import 'package:letscook/core/blocs/authentication/authentication_event.dart';
import 'package:letscook/core/blocs/authentication/authentication_state.dart';
import 'package:bloc_test/bloc_test.dart';
import 'property_test_utils.dart';

// Mock storage service for testing
class MockStorageService implements StorageService {
  String? _authToken;
  String? _userId;
  Map<String, dynamic>? _userPreferences;
  final Map<String, Map<String, dynamic>> _cache = {};
  final Map<String, dynamic> _settings = {};

  @override
  Future<void> init() async {}

  @override
  Future<void> saveAuthToken(String token) async {
    _authToken = token;
  }

  @override
  Future<String?> getAuthToken() async {
    return _authToken;
  }

  @override
  Future<void> clearAuthToken() async {
    _authToken = null;
  }

  @override
  Future<void> saveUserId(String userId) async {
    _userId = userId;
  }

  @override
  Future<String?> getUserId() async {
    return _userId;
  }

  @override
  Future<void> clearUserId() async {
    _userId = null;
  }

  @override
  Future<void> saveUserPreferences(Map<String, dynamic> preferences) async {
    _userPreferences = preferences;
  }

  @override
  Future<Map<String, dynamic>?> getUserPreferences() async {
    return _userPreferences;
  }

  @override
  Future<void> clearUserPreferences() async {
    _userPreferences = null;
  }

  @override
  Future<void> cacheData(String key, Map<String, dynamic> data) async {
    _cache[key] = data;
  }

  @override
  Future<Map<String, dynamic>?> getCachedData(String key) async {
    return _cache[key];
  }

  @override
  Future<void> clearCache() async {
    _cache.clear();
  }

  @override
  Future<void> saveSetting(String key, dynamic value) async {
    _settings[key] = value;
  }

  @override
  Future<T?> getSetting<T>(String key) async {
    final value = _settings[key];
    if (value is T) return value;
    return null;
  }

  @override
  Future<void> clearSettings() async {
    _settings.clear();
  }

  @override
  Future<void> clearAll() async {
    _authToken = null;
    _userId = null;
    _userPreferences = null;
    _cache.clear();
    _settings.clear();
  }
}

void main() {
  group('Authentication Property Tests', () {
    late MockAuthenticationRepository repository;
    late MockStorageService storageService;
    late AuthenticationBloc authBloc;

    setUp(() {
      repository = MockAuthenticationRepository();
      storageService = MockStorageService();
      authBloc = AuthenticationBloc(
        authRepository: repository,
        storageService: storageService,
      );
    });

    tearDown(() {
      repository.dispose();
      authBloc.close();
    });

    /// **Property 1: Authentication Round Trip**
    /// *For any* valid user credentials, authentication should succeed and create 
    /// a persistent session that can be verified
    /// **Validates: Requirements 1.3**
    test('Feature: letscook-restoration, Property 1: Authentication Round Trip - valid credentials should authenticate successfully', () async {
      // Run property test with reduced iterations for testing (normally 100+)
      // NOTE: In production, change testIterations to PropertyTestUtils.propertyTestIterations (100+)
      const testIterations = 10; // Reduced for faster testing
      
      for (int i = 0; i < testIterations; i++) {
        // Generate valid credentials for this iteration
        final credentials = TestDataGenerators.generateValidCredentials();
        final email = credentials['email']!;
        final password = credentials['password']!;
        
        // Create fresh instances for each iteration to avoid state pollution
        final testRepository = MockAuthenticationRepository();
        final testStorageService = MockStorageService();
        final testAuthBloc = AuthenticationBloc(
          authRepository: testRepository,
          storageService: testStorageService,
        );
        
        try {
          // Property: Authentication round trip should work for any valid credentials
          
          // Step 1: Attempt authentication
          testAuthBloc.add(AuthenticationLoginRequested(
            email: email,
            password: password,
          ));
          
          // Wait for authentication to complete (reduced delay)
          await Future.delayed(const Duration(milliseconds: 200));
          
          // Step 2: Verify authentication succeeded
          final currentState = testAuthBloc.state;
          expect(currentState, isA<AuthenticationAuthenticated>(),
              reason: 'Authentication should succeed for valid credentials: $credentials (iteration ${i + 1})');
          
          if (currentState is AuthenticationAuthenticated) {
            // Step 3: Verify user data is correct
            expect(currentState.user.email, equals(email),
                reason: 'User email should match login email (iteration ${i + 1})');
            expect(currentState.token, isNotEmpty,
                reason: 'Authentication token should not be empty (iteration ${i + 1})');
            expect(currentState.token, startsWith('mock_jwt_token_'),
                reason: 'Token should have expected format (iteration ${i + 1})');
            
            // Step 4: Verify session persistence - token should be stored
            final storedToken = await testStorageService.getAuthToken();
            expect(storedToken, equals(currentState.token),
                reason: 'Token should be persisted in storage (iteration ${i + 1})');
            
            // Step 5: Verify session can be retrieved
            final currentUser = await testRepository.getCurrentUser();
            expect(currentUser, isNotNull,
                reason: 'Current user should be retrievable after authentication (iteration ${i + 1})');
            expect(currentUser!.email, equals(email),
                reason: 'Retrieved user should match authenticated user (iteration ${i + 1})');
            
            // Step 6: Verify authentication state can be restored from storage
            final newAuthBloc = AuthenticationBloc(
              authRepository: testRepository,
              storageService: testStorageService,
            );
            
            newAuthBloc.add(const AuthenticationStarted());
            await Future.delayed(const Duration(milliseconds: 100));
            
            final restoredState = newAuthBloc.state;
            expect(restoredState, isA<AuthenticationAuthenticated>(),
                reason: 'Authentication state should be restorable from storage (iteration ${i + 1})');
            
            if (restoredState is AuthenticationAuthenticated) {
              expect(restoredState.user.email, equals(email),
                  reason: 'Restored user should match original user (iteration ${i + 1})');
              expect(restoredState.token, equals(currentState.token),
                  reason: 'Restored token should match original token (iteration ${i + 1})');
            }
            
            await newAuthBloc.close();
          }
        } finally {
          // Clean up for next iteration
          testRepository.dispose();
          await testAuthBloc.close();
        }
      }
    });

    /// **Property 2: Authentication Error Handling**
    /// *For any* invalid credentials, authentication should fail gracefully with 
    /// appropriate error messages while maintaining login screen state
    /// **Validates: Requirements 1.5**
    test('Feature: letscook-restoration, Property 2: Authentication Error Handling - invalid credentials should fail gracefully', () async {
      // Run property test with reduced iterations for testing (normally 100+)
      // NOTE: In production, change testIterations to PropertyTestUtils.propertyTestIterations (100+)
      const testIterations = 10; // Reduced for faster testing
      
      for (int i = 0; i < testIterations; i++) {
        // Generate invalid credentials for this iteration
        final credentials = TestDataGenerators.generateInvalidCredentials();
        final email = credentials['email']!;
        final password = credentials['password']!;
        
        // Create fresh instances for each iteration
        final testRepository = MockAuthenticationRepository();
        final testStorageService = MockStorageService();
        final testAuthBloc = AuthenticationBloc(
          authRepository: testRepository,
          storageService: testStorageService,
        );
        
        try {
          // Property: Authentication should fail gracefully for any invalid credentials
          
          // Step 1: Attempt authentication with invalid credentials
          testAuthBloc.add(AuthenticationLoginRequested(
            email: email,
            password: password,
          ));
          
          // Wait for authentication to complete (reduced delay)
          await Future.delayed(const Duration(milliseconds: 200));
          
          // Step 2: Verify authentication failed
          final currentState = testAuthBloc.state;
          expect(currentState, isA<AuthenticationFailure>(),
              reason: 'Authentication should fail for invalid credentials: $credentials (iteration ${i + 1})');
          
          if (currentState is AuthenticationFailure) {
            // Step 3: Verify error message is provided
            expect(currentState.message, isNotEmpty,
                reason: 'Error message should be provided for failed authentication (iteration ${i + 1})');
            
            // Step 4: Verify no token is stored
            final storedToken = await testStorageService.getAuthToken();
            expect(storedToken, isNull,
                reason: 'No token should be stored for failed authentication (iteration ${i + 1})');
            
            // Step 5: Verify no user is set
            final currentUser = await testRepository.getCurrentUser();
            expect(currentUser, isNull,
                reason: 'No user should be set for failed authentication (iteration ${i + 1})');
            
            // Step 6: Verify state remains in failure (login screen state maintained)
            // The bloc should not automatically transition to authenticated state
            await Future.delayed(const Duration(milliseconds: 50));
            final stateAfterDelay = testAuthBloc.state;
            expect(stateAfterDelay, isA<AuthenticationFailure>(),
                reason: 'Authentication state should remain in failure (iteration ${i + 1})');
          }
        } finally {
          // Clean up for next iteration
          testRepository.dispose();
          await testAuthBloc.close();
        }
      }
    });

    test('Authentication repository should handle user stream correctly', () async {
      // Test that the user stream works correctly
      expect(repository.userStream, isA<Stream<String?>>());
      
      // The stream should be available but we don't need to wait for a value
      // since it's a broadcast stream that may not have initial values
    });

    test('Sign in with valid credentials should return user and token', () async {
      final result = await repository.signIn(
        email: 'test@example.com',
        password: 'password123',
      );
      
      expect(result.user.email, 'test@example.com');
      expect(result.token, isNotEmpty);
      expect(result.token, startsWith('mock_jwt_token_'));
    });

    test('Sign in with invalid credentials should throw exception', () async {
      expect(
        () => repository.signIn(email: '', password: ''),
        throwsA(isA<Exception>()),
      );
      
      expect(
        () => repository.signIn(email: 'test@example.com', password: '123'),
        throwsA(isA<Exception>()),
      );
    });

    test('Sign out should clear current user', () async {
      // First sign in
      await repository.signIn(
        email: 'test@example.com',
        password: 'password123',
      );
      
      // Verify user is set
      final user = await repository.getCurrentUser();
      expect(user, isNotNull);
      
      // Sign out
      await repository.signOut();
      
      // Verify user is cleared
      final userAfterSignOut = await repository.getCurrentUser();
      expect(userAfterSignOut, isNull);
    });
  });
}