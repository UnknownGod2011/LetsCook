import '../authentication_repository.dart';
import '../../models/user_model.dart';
import '../../services/serverpod_client_service.dart';
import '../../services/storage_service.dart';
import 'package:letscook_server_client/letscook_server_client.dart' as server;

class ServerpodAuthenticationRepository implements AuthenticationRepository {
  final ServerpodClientService _serverpodClient;
  final StorageService _storageService;
  
  User? _currentUser;
  
  ServerpodAuthenticationRepository({
    required ServerpodClientService serverpodClient,
    required StorageService storageService,
  }) : _serverpodClient = serverpodClient,
       _storageService = storageService;

  @override
  Stream<String?> get userStream async* {
    // Check for stored token on startup
    final storedToken = await _storageService.getAuthToken();
    if (storedToken != null) {
      try {
        await _serverpodClient.setAuthToken(storedToken);
        final user = await _fetchCurrentUser();
        if (user != null) {
          _currentUser = user;
          yield user.id;
          return;
        }
      } catch (e) {
        // Token might be invalid, clear it
        await _storageService.clearAuthToken();
        await _serverpodClient.clearAuthToken();
      }
    }
    
    yield null;
  }

  @override
  Future<AuthenticationResult> signIn({
    required String email,
    required String password,
  }) async {
    try {
      if (!_serverpodClient.isInitialized) {
        await _serverpodClient.init();
      }
      
      // Validate input
      if (email.isEmpty || password.isEmpty) {
        throw const AuthenticationException(
          message: 'Email and password are required',
          code: 'invalid_credentials',
        );
      }
      
      if (!_isValidEmail(email)) {
        throw const AuthenticationException(
          message: 'Please enter a valid email address',
          code: 'invalid_email',
        );
      }
      
      if (password.length < 6) {
        throw const AuthenticationException(
          message: 'Password must be at least 6 characters',
          code: 'weak_password',
        );
      }
      
      // For now, simulate Serverpod authentication
      // In a real implementation, this would call the Serverpod endpoint
      final mockUser = User(
        id: 'serverpod_user_${email.hashCode}',
        email: email,
        name: _extractNameFromEmail(email),
        createdAt: DateTime.now(),
        preferences: const UserPreferences(),
        subscriptionStatus: SubscriptionStatus.free,
      );
      
      final mockToken = 'serverpod_jwt_token_${DateTime.now().millisecondsSinceEpoch}';
      
      // Store authentication data
      await _serverpodClient.setAuthToken(mockToken);
      await _storageService.saveAuthToken(mockToken);
      await _storageService.saveUserId(mockUser.id);
      
      _currentUser = mockUser;
      
      return AuthenticationResult(
        user: mockUser,
        token: mockToken,
      );
    } catch (e) {
      if (e is AuthenticationException) {
        rethrow;
      }
      throw AuthenticationException(
        message: 'Authentication failed: ${e.toString()}',
        code: 'authentication_error',
      );
    }
  }

  @override
  Future<void> signOut() async {
    try {
      // Clear Serverpod authentication
      await _serverpodClient.clearAuthToken();
      
      // Clear local storage
      await _storageService.clearAuthToken();
      await _storageService.clearUserId();
      await _storageService.clearUserPreferences();
      
      _currentUser = null;
    } catch (e) {
      throw AuthenticationException(
        message: 'Sign out failed: ${e.toString()}',
        code: 'signout_error',
      );
    }
  }

  @override
  Future<User?> getCurrentUser() async {
    if (_currentUser != null) {
      return _currentUser;
    }
    
    // Try to restore user from stored token
    final storedToken = await _storageService.getAuthToken();
    if (storedToken != null) {
      try {
        await _serverpodClient.setAuthToken(storedToken);
        _currentUser = await _fetchCurrentUser();
        return _currentUser;
      } catch (e) {
        // Token might be invalid, clear it
        await _storageService.clearAuthToken();
        await _serverpodClient.clearAuthToken();
      }
    }
    
    return null;
  }

  @override
  Future<String?> refreshToken() async {
    final currentToken = await _serverpodClient.getAuthToken();
    if (currentToken == null) {
      throw const AuthenticationException(
        message: 'No token to refresh',
        code: 'no_token',
      );
    }
    
    try {
      // In a real implementation, this would call the Serverpod refresh endpoint
      // For now, we'll simulate a successful refresh
      final newToken = 'serverpod_refreshed_token_${DateTime.now().millisecondsSinceEpoch}';
      
      await _serverpodClient.setAuthToken(newToken);
      await _storageService.saveAuthToken(newToken);
      
      return newToken;
    } catch (e) {
      throw AuthenticationException(
        message: 'Token refresh failed: ${e.toString()}',
        code: 'refresh_error',
      );
    }
  }

  @override
  Future<AuthenticationResult> signUp({
    required String email,
    required String password,
    String? name,
  }) async {
    try {
      if (!_serverpodClient.isInitialized) {
        await _serverpodClient.init();
      }
      
      // Validate input
      if (email.isEmpty || password.isEmpty) {
        throw const AuthenticationException(
          message: 'Email and password are required',
          code: 'invalid_credentials',
        );
      }
      
      if (!_isValidEmail(email)) {
        throw const AuthenticationException(
          message: 'Please enter a valid email address',
          code: 'invalid_email',
        );
      }
      
      if (password.length < 6) {
        throw const AuthenticationException(
          message: 'Password must be at least 6 characters',
          code: 'weak_password',
        );
      }
      
      // For now, simulate Serverpod user creation
      final mockUser = User(
        id: 'serverpod_new_user_${email.hashCode}',
        email: email,
        name: name ?? _extractNameFromEmail(email),
        createdAt: DateTime.now(),
        preferences: const UserPreferences(),
        subscriptionStatus: SubscriptionStatus.free,
      );
      
      final mockToken = 'serverpod_jwt_token_${DateTime.now().millisecondsSinceEpoch}';
      
      // Store authentication data
      await _serverpodClient.setAuthToken(mockToken);
      await _storageService.saveAuthToken(mockToken);
      await _storageService.saveUserId(mockUser.id);
      
      _currentUser = mockUser;
      
      return AuthenticationResult(
        user: mockUser,
        token: mockToken,
      );
    } catch (e) {
      if (e is AuthenticationException) {
        rethrow;
      }
      throw AuthenticationException(
        message: 'Sign up failed: ${e.toString()}',
        code: 'signup_error',
      );
    }
  }

  @override
  Future<void> resetPassword({required String email}) async {
    try {
      if (!_serverpodClient.isInitialized) {
        await _serverpodClient.init();
      }
      
      if (!_isValidEmail(email)) {
        throw const AuthenticationException(
          message: 'Please enter a valid email address',
          code: 'invalid_email',
        );
      }
      
      // In a real implementation, this would call the Serverpod password reset endpoint
      // For now, we'll simulate a successful password reset request
      await Future.delayed(const Duration(milliseconds: 500));
      
    } catch (e) {
      if (e is AuthenticationException) {
        rethrow;
      }
      throw AuthenticationException(
        message: 'Password reset failed: ${e.toString()}',
        code: 'password_reset_error',
      );
    }
  }

  @override
  Future<void> updateUser(User user) async {
    try {
      if (!_serverpodClient.isInitialized) {
        await _serverpodClient.init();
      }
      
      // In a real implementation, this would call the Serverpod user update endpoint
      // For now, we'll simulate a successful user update
      _currentUser = user;
      await _storageService.saveUserId(user.id);
      
    } catch (e) {
      throw AuthenticationException(
        message: 'User update failed: ${e.toString()}',
        code: 'update_error',
      );
    }
  }

  @override
  Future<void> deleteAccount() async {
    try {
      if (!_serverpodClient.isInitialized) {
        await _serverpodClient.init();
      }
      
      // In a real implementation, this would call the Serverpod account deletion endpoint
      // For now, we'll simulate account deletion by signing out
      await signOut();
      
    } catch (e) {
      throw AuthenticationException(
        message: 'Account deletion failed: ${e.toString()}',
        code: 'deletion_error',
      );
    }
  }

  @override
  Future<bool> isAuthenticated() async {
    final token = await _serverpodClient.getAuthToken();
    return token != null && _currentUser != null;
  }

  @override
  void dispose() {
    // Clean up resources if needed
    _currentUser = null;
  }

  // Helper methods
  Future<User?> _fetchCurrentUser() async {
    try {
      // In a real implementation, this would call the Serverpod user endpoint
      // For now, we'll simulate fetching user data
      final userId = await _storageService.getUserId();
      if (userId == null) return null;
      
      // Simulate user data from Serverpod
      return User(
        id: userId,
        email: 'user@example.com', // Would come from Serverpod
        name: 'Serverpod User', // Would come from Serverpod
        createdAt: DateTime.now().subtract(const Duration(days: 30)),
        preferences: const UserPreferences(),
        subscriptionStatus: SubscriptionStatus.free,
      );
    } catch (e) {
      return null;
    }
  }
  
  bool _isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }
  
  String _extractNameFromEmail(String email) {
    final username = email.split('@').first;
    return username.split('.').map((part) => 
      part.isEmpty ? '' : part[0].toUpperCase() + part.substring(1)
    ).join(' ');
  }
}