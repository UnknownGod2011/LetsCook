/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _i1;
import 'dart:async' as _i2;
import 'package:letscook_server_client/src/protocol/auth_response.dart' as _i3;
import 'package:letscook_server_client/src/protocol/user.dart' as _i4;
import 'package:letscook_server_client/src/protocol/user_preferences.dart'
    as _i5;
import 'package:letscook_server_client/src/protocol/subscription_status.dart'
    as _i6;
import 'package:letscook_server_client/src/protocol/greetings/greeting.dart'
    as _i7;
import 'package:serverpod_auth_client/serverpod_auth_client.dart' as _i8;
import 'protocol.dart' as _i9;

/// {@category Endpoint}
class EndpointAuth extends _i1.EndpointRef {
  EndpointAuth(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'auth';

  /// Sign up a new user with email and password
  _i2.Future<_i3.AuthResponse> signUp({
    required String email,
    required String password,
    required String name,
  }) =>
      caller.callServerEndpoint<_i3.AuthResponse>(
        'auth',
        'signUp',
        {
          'email': email,
          'password': password,
          'name': name,
        },
      );

  /// Sign in with email and password
  _i2.Future<_i3.AuthResponse> signIn({
    required String email,
    required String password,
  }) =>
      caller.callServerEndpoint<_i3.AuthResponse>(
        'auth',
        'signIn',
        {
          'email': email,
          'password': password,
        },
      );

  /// Sign out the current user
  _i2.Future<bool> signOut() => caller.callServerEndpoint<bool>(
        'auth',
        'signOut',
        {},
      );

  /// Get current authenticated user by token
  _i2.Future<_i4.User?> getCurrentUser(String token) =>
      caller.callServerEndpoint<_i4.User?>(
        'auth',
        'getCurrentUser',
        {'token': token},
      );
}

/// {@category Endpoint}
class EndpointUser extends _i1.EndpointRef {
  EndpointUser(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'user';

  /// Get the current user's profile information by token
  _i2.Future<_i4.User?> getCurrentUser(String token) =>
      caller.callServerEndpoint<_i4.User?>(
        'user',
        'getCurrentUser',
        {'token': token},
      );

  /// Update user profile information
  _i2.Future<_i4.User?> updateProfile({
    required String token,
    required String name,
    String? profileImageUrl,
  }) =>
      caller.callServerEndpoint<_i4.User?>(
        'user',
        'updateProfile',
        {
          'token': token,
          'name': name,
          'profileImageUrl': profileImageUrl,
        },
      );

  /// Update user preferences
  _i2.Future<_i4.User?> updatePreferences({
    required String token,
    required _i5.UserPreferences preferences,
  }) =>
      caller.callServerEndpoint<_i4.User?>(
        'user',
        'updatePreferences',
        {
          'token': token,
          'preferences': preferences,
        },
      );

  /// Update user subscription status
  _i2.Future<_i4.User?> updateSubscriptionStatus({
    required String token,
    required _i6.SubscriptionStatus status,
  }) =>
      caller.callServerEndpoint<_i4.User?>(
        'user',
        'updateSubscriptionStatus',
        {
          'token': token,
          'status': status,
        },
      );

  /// Delete user account
  _i2.Future<bool> deleteAccount(String token) =>
      caller.callServerEndpoint<bool>(
        'user',
        'deleteAccount',
        {'token': token},
      );
}

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _i1.EndpointRef {
  EndpointGreeting(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _i2.Future<_i7.Greeting> hello(String name) =>
      caller.callServerEndpoint<_i7.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

class Modules {
  Modules(Client client) {
    auth = _i8.Caller(client);
  }

  late final _i8.Caller auth;
}

class Client extends _i1.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    _i1.AuthenticationKeyManager? authenticationKeyManager,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _i1.MethodCallContext,
      Object,
      StackTrace,
    )? onFailedCall,
    Function(_i1.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
  }) : super(
          host,
          _i9.Protocol(),
          securityContext: securityContext,
          authenticationKeyManager: authenticationKeyManager,
          streamingConnectionTimeout: streamingConnectionTimeout,
          connectionTimeout: connectionTimeout,
          onFailedCall: onFailedCall,
          onSucceededCall: onSucceededCall,
          disconnectStreamsOnLostInternetConnection:
              disconnectStreamsOnLostInternetConnection,
        ) {
    auth = EndpointAuth(this);
    user = EndpointUser(this);
    greeting = EndpointGreeting(this);
    modules = Modules(this);
  }

  late final EndpointAuth auth;

  late final EndpointUser user;

  late final EndpointGreeting greeting;

  late final Modules modules;

  @override
  Map<String, _i1.EndpointRef> get endpointRefLookup => {
        'auth': auth,
        'user': user,
        'greeting': greeting,
      };

  @override
  Map<String, _i1.ModuleEndpointCaller> get moduleLookup =>
      {'auth': modules.auth};
}
