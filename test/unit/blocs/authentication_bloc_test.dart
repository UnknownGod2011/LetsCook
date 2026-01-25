import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:letscook/core/blocs/authentication/authentication_bloc.dart';
import 'package:letscook/core/blocs/authentication/authentication_event.dart';
import 'package:letscook/core/blocs/authentication/authentication_state.dart';
import 'package:letscook/core/repositories/authentication_repository.dart';
import 'package:letscook/core/services/storage_service.dart';
import 'package:letscook/core/models/user_model.dart';

class MockAuthenticationRepository extends Mock implements AuthenticationRepository {}
class MockStorageService extends Mock implements StorageService {}

void main() {
  group('AuthenticationBloc', () {
    late AuthenticationBloc authenticationBloc;
    late MockAuthenticationRepository mockAuthRepository;
    late MockStorageService mockStorageService;

    setUp(() {
      mockAuthRepository = MockAuthenticationRepository();
      mockStorageService = MockStorageService();
      
      // Setup default stream
      when(() => mockAuthRepository.userStream).thenAnswer(
        (_) => Stream.value(null),
      );
      
      authenticationBloc = AuthenticationBloc(
        authRepository: mockAuthRepository,
        storageService: mockStorageService,
      );
    });

    tearDown(() {
      authenticationBloc.close();
    });

    test('initial state is AuthenticationInitial', () {
      expect(authenticationBloc.state, const AuthenticationInitial());
    });

    group('AuthenticationStarted', () {
      blocTest<AuthenticationBloc, AuthenticationState>(
        'emits [AuthenticationLoading, AuthenticationUnauthenticated] when no token exists',
        build: () {
          when(() => mockStorageService.getAuthToken()).thenAnswer((_) async => null);
          return authenticationBloc;
        },
        act: (bloc) => bloc.add(const AuthenticationStarted()),
        expect: () => [
          const AuthenticationLoading(),
          const AuthenticationUnauthenticated(),
        ],
      );

      blocTest<AuthenticationBloc, AuthenticationState>(
        'emits [AuthenticationLoading, AuthenticationAuthenticated] when valid token exists',
        build: () {
          final user = User(
            id: 'test_id',
            email: 'test@example.com',
            name: 'Test User',
            createdAt: DateTime.now(),
            preferences: const UserPreferences(),
          );
          
          when(() => mockStorageService.getAuthToken()).thenAnswer((_) async => 'valid_token');
          when(() => mockAuthRepository.getCurrentUser()).thenAnswer((_) async => user);
          
          return authenticationBloc;
        },
        act: (bloc) => bloc.add(const AuthenticationStarted()),
        expect: () => [
          const AuthenticationLoading(),
          isA<AuthenticationAuthenticated>(),
        ],
      );
    });

    group('AuthenticationLoginRequested', () {
      blocTest<AuthenticationBloc, AuthenticationState>(
        'emits [AuthenticationLoading, AuthenticationAuthenticated] when login succeeds',
        build: () {
          final user = User(
            id: 'test_id',
            email: 'test@example.com',
            name: 'Test User',
            createdAt: DateTime.now(),
            preferences: const UserPreferences(),
          );
          
          final result = AuthenticationResult(user: user, token: 'test_token');
          
          when(() => mockAuthRepository.signIn(
            email: any(named: 'email'),
            password: any(named: 'password'),
          )).thenAnswer((_) async => result);
          
          when(() => mockStorageService.saveAuthToken(any())).thenAnswer((_) async {});
          
          return authenticationBloc;
        },
        act: (bloc) => bloc.add(const AuthenticationLoginRequested(
          email: 'test@example.com',
          password: 'password123',
        )),
        expect: () => [
          const AuthenticationLoading(),
          isA<AuthenticationAuthenticated>(),
        ],
      );

      blocTest<AuthenticationBloc, AuthenticationState>(
        'emits [AuthenticationLoading, AuthenticationFailure] when login fails',
        build: () {
          when(() => mockAuthRepository.signIn(
            email: any(named: 'email'),
            password: any(named: 'password'),
          )).thenThrow(const AuthenticationException(message: 'Invalid credentials'));
          
          return authenticationBloc;
        },
        act: (bloc) => bloc.add(const AuthenticationLoginRequested(
          email: 'test@example.com',
          password: 'wrong_password',
        )),
        expect: () => [
          const AuthenticationLoading(),
          isA<AuthenticationFailure>(),
        ],
      );
    });

    group('AuthenticationLogoutRequested', () {
      blocTest<AuthenticationBloc, AuthenticationState>(
        'emits [AuthenticationUnauthenticated] when logout succeeds',
        build: () {
          when(() => mockAuthRepository.signOut()).thenAnswer((_) async {});
          when(() => mockStorageService.clearAuthToken()).thenAnswer((_) async {});
          
          return authenticationBloc;
        },
        seed: () => AuthenticationAuthenticated(
          user: User(
            id: 'test_id',
            email: 'test@example.com',
            name: 'Test User',
            createdAt: DateTime.now(),
            preferences: const UserPreferences(),
          ),
          token: 'test_token',
        ),
        act: (bloc) => bloc.add(const AuthenticationLogoutRequested()),
        expect: () => [
          const AuthenticationUnauthenticated(),
        ],
      );
    });
  });
}