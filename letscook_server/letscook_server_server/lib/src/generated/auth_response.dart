/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod/serverpod.dart' as _i1;
import 'user.dart' as _i2;
import 'package:letscook_server_server/src/generated/protocol.dart' as _i3;

abstract class AuthResponse
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  AuthResponse._({
    required this.success,
    this.user,
    this.accessToken,
    this.refreshToken,
    this.error,
  });

  factory AuthResponse({
    required bool success,
    _i2.User? user,
    String? accessToken,
    String? refreshToken,
    String? error,
  }) = _AuthResponseImpl;

  factory AuthResponse.fromJson(Map<String, dynamic> jsonSerialization) {
    return AuthResponse(
      success: jsonSerialization['success'] as bool,
      user: jsonSerialization['user'] == null
          ? null
          : _i3.Protocol().deserialize<_i2.User>(jsonSerialization['user']),
      accessToken: jsonSerialization['accessToken'] as String?,
      refreshToken: jsonSerialization['refreshToken'] as String?,
      error: jsonSerialization['error'] as String?,
    );
  }

  bool success;

  _i2.User? user;

  String? accessToken;

  String? refreshToken;

  String? error;

  /// Returns a shallow copy of this [AuthResponse]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  AuthResponse copyWith({
    bool? success,
    _i2.User? user,
    String? accessToken,
    String? refreshToken,
    String? error,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AuthResponse',
      'success': success,
      if (user != null) 'user': user?.toJson(),
      if (accessToken != null) 'accessToken': accessToken,
      if (refreshToken != null) 'refreshToken': refreshToken,
      if (error != null) 'error': error,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AuthResponse',
      'success': success,
      if (user != null) 'user': user?.toJsonForProtocol(),
      if (accessToken != null) 'accessToken': accessToken,
      if (refreshToken != null) 'refreshToken': refreshToken,
      if (error != null) 'error': error,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AuthResponseImpl extends AuthResponse {
  _AuthResponseImpl({
    required bool success,
    _i2.User? user,
    String? accessToken,
    String? refreshToken,
    String? error,
  }) : super._(
         success: success,
         user: user,
         accessToken: accessToken,
         refreshToken: refreshToken,
         error: error,
       );

  /// Returns a shallow copy of this [AuthResponse]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  AuthResponse copyWith({
    bool? success,
    Object? user = _Undefined,
    Object? accessToken = _Undefined,
    Object? refreshToken = _Undefined,
    Object? error = _Undefined,
  }) {
    return AuthResponse(
      success: success ?? this.success,
      user: user is _i2.User? ? user : this.user?.copyWith(),
      accessToken: accessToken is String? ? accessToken : this.accessToken,
      refreshToken: refreshToken is String? ? refreshToken : this.refreshToken,
      error: error is String? ? error : this.error,
    );
  }
}
