import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';

class UserEndpoint extends Endpoint {
  /// Get the current user's profile information by token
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

  /// Update user profile information
  Future<User?> updateProfile(
    Session session, {
    required String token,
    required String name,
    String? profileImageUrl,
  }) async {
    try {
      // Extract user ID from token
      final parts = token.split('_');
      if (parts.length < 2) return null;
      
      final userId = int.tryParse(parts[1]);
      if (userId == null) return null;

      // Find the user
      var user = await User.db.findFirstRow(
        session,
        where: (t) => t.id.equals(userId),
      );

      if (user == null) {
        throw Exception('User not found');
      }

      // Update user information
      user = user.copyWith(
        name: name,
        profileImageUrl: profileImageUrl,
        updatedAt: DateTime.now(),
      );

      final updatedUsers = await User.db.update(session, [user]);
      return updatedUsers.first;
    } catch (e) {
      session.log('Update profile error: $e');
      return null;
    }
  }

  /// Update user preferences
  Future<User?> updatePreferences(
    Session session, {
    required String token,
    required UserPreferences preferences,
  }) async {
    try {
      // Extract user ID from token
      final parts = token.split('_');
      if (parts.length < 2) return null;
      
      final userId = int.tryParse(parts[1]);
      if (userId == null) return null;

      // Find the user
      var user = await User.db.findFirstRow(
        session,
        where: (t) => t.id.equals(userId),
      );

      if (user == null) {
        throw Exception('User not found');
      }

      // Update user preferences
      user = user.copyWith(
        preferences: preferences,
        updatedAt: DateTime.now(),
      );

      final updatedUsers = await User.db.update(session, [user]);
      return updatedUsers.first;
    } catch (e) {
      session.log('Update preferences error: $e');
      return null;
    }
  }

  /// Update user subscription status
  Future<User?> updateSubscriptionStatus(
    Session session, {
    required String token,
    required SubscriptionStatus status,
  }) async {
    try {
      // Extract user ID from token
      final parts = token.split('_');
      if (parts.length < 2) return null;
      
      final userId = int.tryParse(parts[1]);
      if (userId == null) return null;

      // Find the user
      var user = await User.db.findFirstRow(
        session,
        where: (t) => t.id.equals(userId),
      );

      if (user == null) {
        throw Exception('User not found');
      }

      // Update subscription status
      user = user.copyWith(
        subscriptionStatus: status,
        updatedAt: DateTime.now(),
      );

      final updatedUsers = await User.db.update(session, [user]);
      return updatedUsers.first;
    } catch (e) {
      session.log('Update subscription error: $e');
      return null;
    }
  }

  /// Delete user account
  Future<bool> deleteAccount(Session session, String token) async {
    try {
      // Extract user ID from token
      final parts = token.split('_');
      if (parts.length < 2) return false;
      
      final userId = int.tryParse(parts[1]);
      if (userId == null) return false;

      // Find the user
      final user = await User.db.findFirstRow(
        session,
        where: (t) => t.id.equals(userId),
      );

      if (user == null) {
        throw Exception('User not found');
      }

      // Mark user as inactive instead of deleting
      final updatedUser = user.copyWith(
        isActive: false,
        updatedAt: DateTime.now(),
      );

      await User.db.update(session, [updatedUser]);
      return true;
    } catch (e) {
      session.log('Delete account error: $e');
      return false;
    }
  }
}