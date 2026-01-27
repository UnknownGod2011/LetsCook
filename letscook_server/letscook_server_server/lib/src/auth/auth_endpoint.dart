import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';

class AuthEndpoint extends Endpoint {
  /// Sign up a new user with email and password
  Future<AuthResponse> signUp(
    Session session, {
    required String email,
    required String password,
    required String name,
  }) async {
    try {
      // For now, create a simple user registration without complex auth flow
      // Check if user already exists
      final existingUser = await User.db.findFirstRow(
        session,
        where: (t) => t.email.equals(email),
      );

      if (existingUser != null) {
        return AuthResponse(
          success: false,
          error: 'User with this email already exists',
        );
      }

      // Create user in our database
      final user = User(
        email: email,
        name: name,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
        isActive: true,
        subscriptionStatus: SubscriptionStatus.free,
      );

      final savedUsers = await User.db.insert(session, [user]);
      final savedUser = savedUsers.first;

      // Generate a simple token (in production, use proper JWT)
      final token = 'token_${savedUser.id}_${DateTime.now().millisecondsSinceEpoch}';

      return AuthResponse(
        success: true,
        user: savedUser,
        accessToken: token,
        refreshToken: 'refresh_$token',
      );
    } catch (e) {
      session.log('Sign up error: $e');
      return AuthResponse(
        success: false,
        error: e.toString(),
      );
    }
  }

  /// Sign in with email and password
  Future<AuthResponse> signIn(
    Session session, {
    required String email,
    required String password,
  }) async {
    try {
      // Find user in our database
      final user = await User.db.findFirstRow(
        session,
        where: (t) => t.email.equals(email),
      );

      if (user == null) {
        return AuthResponse(
          success: false,
          error: 'User not found',
        );
      }

      // For now, accept any password (in production, verify hashed password)
      // Update last login time
      final updatedUser = user.copyWith(updatedAt: DateTime.now());
      await User.db.update(session, [updatedUser]);

      // Generate a simple token (in production, use proper JWT)
      final token = 'token_${user.id}_${DateTime.now().millisecondsSinceEpoch}';

      return AuthResponse(
        success: true,
        user: updatedUser,
        accessToken: token,
        refreshToken: 'refresh_$token',
      );
    } catch (e) {
      session.log('Sign in error: $e');
      return AuthResponse(
        success: false,
        error: e.toString(),
      );
    }
  }

  /// Sign out the current user
  Future<bool> signOut(Session session) async {
    try {
      // For now, just return success
      // In production, invalidate the token
      return true;
    } catch (e) {
      session.log('Sign out error: $e');
      return false;
    }
  }

  /// Get current authenticated user by token
  Future<User?> getCurrentUser(Session session, String token) async {
    try {
      // Extract user ID from token (simple implementation)
      final parts = token.split('_');
      if (parts.length < 2) return null;
      
      final userId = int.tryParse(parts[1]);
      if (userId == null) return null;

      // Find user in our database
      final user = await User.db.findFirstRow(
        session,
        where: (t) => t.id.equals(userId),
      );

      return user;
    } catch (e) {
      session.log('Get current user error: $e');
      return null;
    }
  }
}