import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_server/serverpod_auth_server.dart' as auth;

import 'src/generated/endpoints.dart';
import 'src/generated/protocol.dart';

/// The starting point of the Serverpod server.
void run(List<String> args) async {
  // Initialize Serverpod and connect it with your generated code.
  final pod = Serverpod(args, Protocol(), Endpoints());

  // Setup authentication
  auth.AuthConfig.set(auth.AuthConfig(
    sendValidationEmail: (session, email, validationCode) async {
      // NOTE: Here you call your mail service to send the validation code to
      // the user. For testing, we will just log the validation code.
      session.log('[Auth] Validation code ($email): $validationCode');
      return true;
    },
    sendPasswordResetEmail: (session, userInfo, validationCode) async {
      // NOTE: Here you call your mail service to send the password reset code to
      // the user. For testing, we will just log the validation code.
      session.log('[Auth] Password reset code (${userInfo.email}): $validationCode');
      return true;
    },
  ));

  // Start the server.
  await pod.start();
}


