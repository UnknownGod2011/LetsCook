import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../repositories/authentication_repository.dart';
import '../../services/storage_service.dart';
import 'authentication_event.dart';
import 'authentication_state.dart';

class AuthenticationBloc extends Bloc<AuthenticationEvent, AuthenticationState> {
  final AuthenticationRepository _authRepository;
  final StorageService _storageService;
  StreamSubscription<String?>? _userSubscription;

  AuthenticationBloc({
    required AuthenticationRepository authRepository,
    required StorageService storageService,
  })  : _authRepository = authRepository,
        _storageService = storageService,
        super(const AuthenticationInitial()) {
    
    on<AuthenticationStarted>(_onAuthenticationStarted);
    on<AuthenticationLoginRequested>(_onAuthenticationLoginRequested);
    on<AuthenticationSignUpRequested>(_onAuthenticationSignUpRequested);
    on<AuthenticationLogoutRequested>(_onAuthenticationLogoutRequested);
    on<AuthenticationUserChanged>(_onAuthenticationUserChanged);
    on<AuthenticationTokenRefreshRequested>(_onAuthenticationTokenRefreshRequested);
    on<AuthenticationPasswordResetRequested>(_onAuthenticationPasswordResetRequested);

    // Listen to user changes
    _userSubscription = _authRepository.userStream.listen(
      (userId) => add(AuthenticationUserChanged(userId: userId)),
    );
  }

  Future<void> _onAuthenticationStarted(
    AuthenticationStarted event,
    Emitter<AuthenticationState> emit,
  ) async {
    try {
      emit(const AuthenticationLoading());
      
      final token = await _storageService.getAuthToken();
      if (token != null) {
        final user = await _authRepository.getCurrentUser();
        if (user != null) {
          emit(AuthenticationAuthenticated(user: user, token: token));
          return;
        }
      }
      
      emit(const AuthenticationUnauthenticated());
    } catch (e) {
      emit(AuthenticationFailure(message: e.toString()));
    }
  }

  Future<void> _onAuthenticationLoginRequested(
    AuthenticationLoginRequested event,
    Emitter<AuthenticationState> emit,
  ) async {
    try {
      emit(const AuthenticationLoading());
      
      final result = await _authRepository.signIn(
        email: event.email,
        password: event.password,
      );
      
      await _storageService.saveAuthToken(result.token);
      emit(AuthenticationAuthenticated(user: result.user, token: result.token));
    } catch (e) {
      emit(AuthenticationFailure(message: e.toString()));
    }
  }

  Future<void> _onAuthenticationSignUpRequested(
    AuthenticationSignUpRequested event,
    Emitter<AuthenticationState> emit,
  ) async {
    try {
      emit(const AuthenticationLoading());
      
      final result = await _authRepository.signUp(
        email: event.email,
        password: event.password,
        name: event.name,
      );
      
      await _storageService.saveAuthToken(result.token);
      emit(AuthenticationAuthenticated(user: result.user, token: result.token));
    } catch (e) {
      emit(AuthenticationFailure(message: e.toString()));
    }
  }

  Future<void> _onAuthenticationLogoutRequested(
    AuthenticationLogoutRequested event,
    Emitter<AuthenticationState> emit,
  ) async {
    try {
      await _authRepository.signOut();
      await _storageService.clearAuthToken();
      emit(const AuthenticationUnauthenticated());
    } catch (e) {
      emit(AuthenticationFailure(message: e.toString()));
    }
  }

  Future<void> _onAuthenticationUserChanged(
    AuthenticationUserChanged event,
    Emitter<AuthenticationState> emit,
  ) async {
    if (event.userId != null) {
      try {
        final user = await _authRepository.getCurrentUser();
        final token = await _storageService.getAuthToken();
        
        if (user != null && token != null) {
          emit(AuthenticationAuthenticated(user: user, token: token));
        } else {
          emit(const AuthenticationUnauthenticated());
        }
      } catch (e) {
        emit(AuthenticationFailure(message: e.toString()));
      }
    } else {
      emit(const AuthenticationUnauthenticated());
    }
  }

  Future<void> _onAuthenticationTokenRefreshRequested(
    AuthenticationTokenRefreshRequested event,
    Emitter<AuthenticationState> emit,
  ) async {
    try {
      final newToken = await _authRepository.refreshToken();
      if (newToken != null) {
        await _storageService.saveAuthToken(newToken);
        
        final user = await _authRepository.getCurrentUser();
        if (user != null) {
          emit(AuthenticationAuthenticated(user: user, token: newToken));
        }
      }
    } catch (e) {
      emit(AuthenticationFailure(message: e.toString()));
    }
  }

  Future<void> _onAuthenticationPasswordResetRequested(
    AuthenticationPasswordResetRequested event,
    Emitter<AuthenticationState> emit,
  ) async {
    try {
      await _authRepository.resetPassword(email: event.email);
      emit(AuthenticationPasswordResetSent(email: event.email));
    } catch (e) {
      emit(AuthenticationFailure(message: e.toString()));
    }
  }

  @override
  Future<void> close() {
    _userSubscription?.cancel();
    return super.close();
  }
}