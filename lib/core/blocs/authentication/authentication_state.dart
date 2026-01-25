import 'package:equatable/equatable.dart';
import '../../models/user_model.dart';

abstract class AuthenticationState extends Equatable {
  const AuthenticationState();

  @override
  List<Object?> get props => [];
}

class AuthenticationInitial extends AuthenticationState {
  const AuthenticationInitial();
}

class AuthenticationLoading extends AuthenticationState {
  const AuthenticationLoading();
}

class AuthenticationAuthenticated extends AuthenticationState {
  final User user;
  final String token;

  const AuthenticationAuthenticated({
    required this.user,
    required this.token,
  });

  @override
  List<Object?> get props => [user, token];
}

class AuthenticationUnauthenticated extends AuthenticationState {
  const AuthenticationUnauthenticated();
}

class AuthenticationFailure extends AuthenticationState {
  final String message;
  final String? errorCode;

  const AuthenticationFailure({
    required this.message,
    this.errorCode,
  });

  @override
  List<Object?> get props => [message, errorCode];
}

class AuthenticationPasswordResetSent extends AuthenticationState {
  final String email;

  const AuthenticationPasswordResetSent({required this.email});

  @override
  List<Object?> get props => [email];
}