import 'package:equatable/equatable.dart';

abstract class AuthenticationEvent extends Equatable {
  const AuthenticationEvent();

  @override
  List<Object?> get props => [];
}

class AuthenticationStarted extends AuthenticationEvent {
  const AuthenticationStarted();
}

class AuthenticationLoginRequested extends AuthenticationEvent {
  final String email;
  final String password;

  const AuthenticationLoginRequested({
    required this.email,
    required this.password,
  });

  @override
  List<Object?> get props => [email, password];
}

class AuthenticationSignUpRequested extends AuthenticationEvent {
  final String email;
  final String password;
  final String name;

  const AuthenticationSignUpRequested({
    required this.email,
    required this.password,
    required this.name,
  });

  @override
  List<Object?> get props => [email, password, name];
}

class AuthenticationLogoutRequested extends AuthenticationEvent {
  const AuthenticationLogoutRequested();
}

class AuthenticationUserChanged extends AuthenticationEvent {
  final String? userId;

  const AuthenticationUserChanged({this.userId});

  @override
  List<Object?> get props => [userId];
}

class AuthenticationTokenRefreshRequested extends AuthenticationEvent {
  const AuthenticationTokenRefreshRequested();
}

class AuthenticationPasswordResetRequested extends AuthenticationEvent {
  final String email;

  const AuthenticationPasswordResetRequested({required this.email});

  @override
  List<Object?> get props => [email];
}