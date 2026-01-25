import 'dart:async';
import '../models/user_model.dart';

abstract class AuthenticationRepository {
  Stream<String?> get userStream;
  
  Future<AuthenticationResult> signIn({
    required String email,
    required String password,
  });
  
  Future<AuthenticationResult> signUp({
    required String email,
    required String password,
    required String name,
  });
  
  Future<void> signOut();
  
  Future<User?> getCurrentUser();
  
  Future<String?> refreshToken();
  
  Future<void> resetPassword({required String email});
  
  Future<void> updateUser(User user);
  
  Future<void> deleteAccount();
}

class AuthenticationResult {
  final User user;
  final String token;
  
  const AuthenticationResult({
    required this.user,
    required this.token,
  });
}

class AuthenticationException implements Exception {
  final String message;
  final String? code;
  
  const AuthenticationException({
    required this.message,
    this.code,
  });
  
  @override
  String toString() => 'AuthenticationException: $message';
}