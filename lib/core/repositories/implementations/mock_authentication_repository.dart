import 'dart:async';
import '../authentication_repository.dart';
import '../../models/user_model.dart';

class MockAuthenticationRepository implements AuthenticationRepository {
  final StreamController<String?> _userController = StreamController<String?>.broadcast();
  String? _currentUserId;
  User? _currentUser; // Store the current user data

  @override
  Stream<String?> get userStream => _userController.stream;

  @override
  Future<AuthenticationResult> signIn({
    required String email,
    required String password,
  }) async {
    // Simulate network delay (reduced for testing)
    await Future.delayed(const Duration(milliseconds: 50));
    
    // Mock validation
    if (email.isEmpty || password.isEmpty) {
      throw const AuthenticationException(
        message: 'Email and password are required',
        code: 'invalid_credentials',
      );
    }
    
    // Validate email format
    if (!email.contains('@') || !email.contains('.')) {
      throw const AuthenticationException(
        message: 'Invalid email format',
        code: 'invalid_email',
      );
    }
    
    if (password.length < 6) {
      throw const AuthenticationException(
        message: 'Password must be at least 6 characters',
        code: 'weak_password',
      );
    }

    final user = User(
      id: 'user_123',
      email: email, // Use the provided email instead of hardcoded one
      name: email.split('@').first,
      isPremium: false,
      createdAt: DateTime.now(),
      preferences: const UserPreferences(),
    );

    _currentUserId = user.id;
    _currentUser = user; // Store the user data
    _userController.add(user.id);

    return AuthenticationResult(
      user: user,
      token: 'mock_jwt_token_${user.id}',
    );
  }

  @override
  Future<AuthenticationResult> signUp({
    required String email,
    required String password,
    required String name,
  }) async {
    // Simulate network delay (reduced for testing)
    await Future.delayed(const Duration(milliseconds: 50));
    
    // Mock validation
    if (email.isEmpty || password.isEmpty || name.isEmpty) {
      throw const AuthenticationException(
        message: 'All fields are required',
        code: 'missing_fields',
      );
    }
    
    // Validate email format
    if (!email.contains('@') || !email.contains('.')) {
      throw const AuthenticationException(
        message: 'Invalid email format',
        code: 'invalid_email',
      );
    }
    
    if (password.length < 6) {
      throw const AuthenticationException(
        message: 'Password must be at least 6 characters',
        code: 'weak_password',
      );
    }

    final user = User(
      id: 'user_${DateTime.now().millisecondsSinceEpoch}',
      email: email,
      name: name,
      isPremium: false,
      createdAt: DateTime.now(),
      preferences: const UserPreferences(),
    );

    _currentUserId = user.id;
    _currentUser = user; // Store the user data
    _userController.add(user.id);

    return AuthenticationResult(
      user: user,
      token: 'mock_jwt_token_${user.id}',
    );
  }

  @override
  Future<void> signOut() async {
    await Future.delayed(const Duration(milliseconds: 25));
    _currentUserId = null;
    _currentUser = null; // Clear the stored user data
    _userController.add(null);
  }

  @override
  Future<User?> getCurrentUser() async {
    if (_currentUserId == null) return null;
    
    await Future.delayed(const Duration(milliseconds: 10));
    
    return _currentUser; // Return the stored user data
  }

  @override
  Future<String?> refreshToken() async {
    if (_currentUserId == null) return null;
    
    await Future.delayed(const Duration(milliseconds: 500));
    return 'refreshed_mock_jwt_token_$_currentUserId';
  }

  @override
  Future<void> resetPassword({required String email}) async {
    await Future.delayed(const Duration(seconds: 1));
    
    if (email.isEmpty) {
      throw const AuthenticationException(
        message: 'Email is required',
        code: 'invalid_email',
      );
    }
    
    // Mock success - in real implementation, this would send an email
  }

  @override
  Future<void> updateUser(User user) async {
    await Future.delayed(const Duration(milliseconds: 500));
    // Mock success - in real implementation, this would update the user in the backend
  }

  @override
  Future<void> deleteAccount() async {
    await Future.delayed(const Duration(seconds: 1));
    _currentUserId = null;
    _currentUser = null; // Clear the stored user data
    _userController.add(null);
  }

  void dispose() {
    _userController.close();
  }
}