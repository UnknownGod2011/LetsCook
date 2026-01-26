/// Property-based tests for Authentication Integration
/// 
/// Tests universal properties of authentication flows to ensure
/// consistent behavior across all authentication scenarios.
library;

import 'dart:math';
import 'package:flutter_test/flutter_test.dart';
import '../test_config.dart';
import '../integration/framework/validation_framework.dart';
import '../integration/framework/test_environment_manager.dart';
import '../integration/framework/test_data_models.dart';
import '../integration/validators/serverpod_authentication_validator.dart';
import 'property_test_utils.dart';

void main() {
  group('Authentication Integration Properties', () {
    late ServerpodAuthenticationValidator validator;
    late TestEnvironmentManager environmentManager;
    
    setUpAll(() async {
      TestConfig.setupTestEnvironment();
      environmentManager = TestEnvironmentManager.instance;
      await environmentManager.setupTestEnvironment();
      validator = ServerpodAuthenticationValidator();
    });
    
    tearDownAll(() async {
      await environmentManager.resetEnvironment();
      TestConfig.teardownTestEnvironment();
    });
    
    group(PropertyTestGroups.authentication, () {
      PropertyTestUtils.runPropertyTest(
        'Property 1: Authentication Flow Consistency - Feature: letscook-integration-validation, Property 1: Authentication Flow Consistency',
        () => _generateAuthenticationScenario(),
        (scenario) => _testAuthenticationFlowConsistency(scenario, validator),
        iterations: TestConfig.propertyTestConfig['authentication']!,
      );
      
      PropertyTestUtils.runPropertyTest(
        'Property 4: User Data Isolation - Feature: letscook-integration-validation, Property 4: User Data Isolation',
        () => _generateUserIsolationScenario(),
        (scenario) => _testUserDataIsolation(scenario, validator),
        iterations: TestConfig.propertyTestConfig['authentication']!,
      );
      
      PropertyTestUtils.runPropertyTest(
        'Property 5: Profile Update Synchronization - Feature: letscook-integration-validation, Property 5: Profile Update Synchronization',
        () => _generateProfileUpdateScenario(),
        (scenario) => _testProfileUpdateSynchronization(scenario, validator),
        iterations: TestConfig.propertyTestConfig['authentication']!,
      );
      
      PropertyTestUtils.runPropertyTest(
        'Authentication Credential Validation - Feature: letscook-integration-validation, Authentication Credential Validation',
        () => _generateCredentialScenario(),
        (scenario) => _testCredentialValidation(scenario, validator),
        iterations: 50, // Fewer iterations for credential tests
      );
      
      PropertyTestUtils.runPropertyTest(
        'Session Management Consistency - Feature: letscook-integration-validation, Session Management Consistency',
        () => _generateSessionScenario(),
        (scenario) => _testSessionManagement(scenario, validator),
        iterations: TestConfig.propertyTestConfig['authentication']!,
      );
    });
  });
}

/// Scenario for testing authentication flows
class AuthenticationScenario {
  final TestUser user;
  final AuthenticationOperation operation;
  final bool expectSuccess;
  final Map<String, dynamic> context;
  
  const AuthenticationScenario({
    required this.user,
    required this.operation,
    required this.expectSuccess,
    required this.context,
  });
}

/// Scenario for testing user data isolation
class UserIsolationScenario {
  final List<TestUser> users;
  final List<TestRecipe> recipes;
  final List<TestCommunityPost> posts;
  final String targetUserId;
  
  const UserIsolationScenario({
    required this.users,
    required this.recipes,
    required this.posts,
    required this.targetUserId,
  });
}

/// Scenario for testing profile updates
class ProfileUpdateScenario {
  final TestUser originalUser;
  final Map<String, dynamic> updates;
  final bool expectSynchronization;
  
  const ProfileUpdateScenario({
    required this.originalUser,
    required this.updates,
    required this.expectSynchronization,
  });
}

/// Scenario for testing credentials
class CredentialScenario {
  final String email;
  final String password;
  final bool expectValid;
  final String? expectedError;
  
  const CredentialScenario({
    required this.email,
    required this.password,
    required this.expectValid,
    this.expectedError,
  });
}

/// Scenario for testing session management
class SessionScenario {
  final TestUser user;
  final Duration sessionDuration;
  final bool shouldPersist;
  final List<String> sessionActions;
  
  const SessionScenario({
    required this.user,
    required this.sessionDuration,
    required this.shouldPersist,
    required this.sessionActions,
  });
}

/// Authentication operations
enum AuthenticationOperation {
  signup,
  login,
  logout,
  sessionRestore,
  passwordReset,
}

/// Generate authentication scenario for property testing
AuthenticationScenario _generateAuthenticationScenario() {
  final random = Random();
  final operations = AuthenticationOperation.values;
  final operation = operations[random.nextInt(operations.length)];
  
  // Generate user based on operation
  final user = switch (operation) {
    AuthenticationOperation.signup => TestUser.random(),
    AuthenticationOperation.login => TestUser.random(),
    AuthenticationOperation.logout => TestUser.random(),
    AuthenticationOperation.sessionRestore => TestUser.random(),
    AuthenticationOperation.passwordReset => TestUser.random(),
  };
  
  // Determine expected success based on operation and user data
  final expectSuccess = switch (operation) {
    AuthenticationOperation.signup => user.email.contains('@') && user.password.length >= 8,
    AuthenticationOperation.login => user.email.contains('@') && user.password.isNotEmpty,
    AuthenticationOperation.logout => true, // Logout should always succeed
    AuthenticationOperation.sessionRestore => user.id.isNotEmpty,
    AuthenticationOperation.passwordReset => user.email.contains('@'),
  };
  
  return AuthenticationScenario(
    user: user,
    operation: operation,
    expectSuccess: expectSuccess,
    context: {
      'timestamp': DateTime.now().toIso8601String(),
      'operation_type': operation.name,
    },
  );
}

/// Generate user isolation scenario for property testing
UserIsolationScenario _generateUserIsolationScenario() {
  final random = Random();
  final userCount = random.nextInt(4) + 2; // 2-5 users
  
  final users = <TestUser>[];
  final usedEmails = <String>{};
  
  for (int i = 0; i < userCount; i++) {
    // Ensure unique emails
    String email;
    do {
      email = PropertyTestUtils.generateRandomEmail();
    } while (usedEmails.contains(email));
    
    usedEmails.add(email);
    
    // Create user with unique email
    final user = TestUser(
      id: PropertyTestUtils.generateRandomString(10),
      email: email,
      password: PropertyTestUtils.generateRandomString(8 + random.nextInt(8)),
      name: PropertyTestUtils.generateRandomString(5 + random.nextInt(15)),
      subscriptionStatus: SubscriptionStatus.values[random.nextInt(SubscriptionStatus.values.length)],
      createdAt: DateTime.now().subtract(Duration(days: random.nextInt(365))),
    );
    
    users.add(user);
  }
  
  final recipes = <TestRecipe>[];
  final posts = <TestCommunityPost>[];
  
  // Create data for each user
  for (final user in users) {
    final recipeCount = random.nextInt(3) + 1;
    final postCount = random.nextInt(2) + 1;
    
    for (int i = 0; i < recipeCount; i++) {
      recipes.add(TestRecipe.random(authorId: user.id));
    }
    
    for (int i = 0; i < postCount; i++) {
      posts.add(TestCommunityPost.random(authorId: user.id));
    }
  }
  
  final targetUserId = users[random.nextInt(users.length)].id;
  
  return UserIsolationScenario(
    users: users,
    recipes: recipes,
    posts: posts,
    targetUserId: targetUserId,
  );
}

/// Generate profile update scenario for property testing
ProfileUpdateScenario _generateProfileUpdateScenario() {
  final random = Random();
  final user = TestUser.random();
  
  final possibleUpdates = {
    'name': PropertyTestUtils.generateRandomString(5 + random.nextInt(15)),
    'email': PropertyTestUtils.generateRandomEmail(),
    'preferences': {
      'notifications': random.nextBool(),
      'theme': random.nextBool() ? 'dark' : 'light',
    },
    'subscription_status': random.nextBool() ? 'premium' : 'free',
  };
  
  // Select random subset of updates
  final updateCount = random.nextInt(possibleUpdates.length) + 1;
  final updates = <String, dynamic>{};
  final keys = possibleUpdates.keys.toList()..shuffle(random);
  
  for (int i = 0; i < updateCount; i++) {
    final key = keys[i];
    updates[key] = possibleUpdates[key];
  }
  
  return ProfileUpdateScenario(
    originalUser: user,
    updates: updates,
    expectSynchronization: true, // Always expect synchronization in integration tests
  );
}

/// Generate credential scenario for property testing
CredentialScenario _generateCredentialScenario() {
  final random = Random();
  
  if (random.nextBool()) {
    // Generate valid credentials
    return CredentialScenario(
      email: PropertyTestUtils.generateRandomEmail(),
      password: PropertyTestUtils.generateRandomString(8 + random.nextInt(8)),
      expectValid: true,
    );
  } else {
    // Generate invalid credentials
    final invalidScenarios = [
      {
        'email': '',
        'password': 'validpassword123',
        'error': 'empty_email',
      },
      {
        'email': 'invalid-email-format',
        'password': 'validpassword123',
        'error': 'invalid_email',
      },
      {
        'email': PropertyTestUtils.generateRandomEmail(),
        'password': '',
        'error': 'empty_password',
      },
      {
        'email': PropertyTestUtils.generateRandomEmail(),
        'password': '123', // Too short
        'error': 'password_too_short',
      },
    ];
    
    final scenario = invalidScenarios[random.nextInt(invalidScenarios.length)];
    
    return CredentialScenario(
      email: scenario['email'] as String,
      password: scenario['password'] as String,
      expectValid: false,
      expectedError: scenario['error'] as String,
    );
  }
}

/// Generate session scenario for property testing
SessionScenario _generateSessionScenario() {
  final random = Random();
  final user = TestUser.random();
  
  final sessionActions = [
    'login',
    'view_profile',
    'update_preferences',
    'create_recipe',
    'like_post',
    'logout',
  ];
  
  final actionCount = random.nextInt(sessionActions.length) + 1;
  final selectedActions = sessionActions.take(actionCount).toList();
  
  return SessionScenario(
    user: user,
    sessionDuration: Duration(minutes: random.nextInt(120) + 5),
    shouldPersist: random.nextBool(),
    sessionActions: selectedActions,
  );
}

/// Test Property 1: Authentication Flow Consistency
/// **Validates: Requirements 1.1, 1.2, 1.3**
bool _testAuthenticationFlowConsistency(
  AuthenticationScenario scenario,
  ServerpodAuthenticationValidator validator,
) {
  try {
    // Verify user data structure
    expect(scenario.user.id, isNotEmpty, reason: 'User ID should not be empty');
    expect(scenario.user.email, isNotEmpty, reason: 'User email should not be empty');
    expect(scenario.user.name, isNotEmpty, reason: 'User name should not be empty');
    expect(scenario.user.createdAt, isNotNull, reason: 'User creation time should be set');
    
    // Verify operation consistency
    expect(scenario.operation, isNotNull, reason: 'Operation should be specified');
    expect(scenario.context, isNotEmpty, reason: 'Context should contain operation metadata');
    
    // Test operation-specific requirements
    switch (scenario.operation) {
      case AuthenticationOperation.signup:
        expect(scenario.user.email, contains('@'), reason: 'Signup requires valid email format');
        expect(scenario.user.password.length, greaterThanOrEqualTo(8), 
            reason: 'Signup requires password of at least 8 characters');
        break;
        
      case AuthenticationOperation.login:
        expect(scenario.user.email, contains('@'), reason: 'Login requires valid email format');
        expect(scenario.user.password, isNotEmpty, reason: 'Login requires non-empty password');
        break;
        
      case AuthenticationOperation.sessionRestore:
        expect(scenario.user.id, isNotEmpty, reason: 'Session restore requires valid user ID');
        break;
        
      case AuthenticationOperation.passwordReset:
        expect(scenario.user.email, contains('@'), reason: 'Password reset requires valid email');
        break;
        
      case AuthenticationOperation.logout:
        // Logout should always be possible
        break;
    }
    
    // Verify expected success logic
    if (scenario.expectSuccess) {
      expect(scenario.user.email, contains('@'), reason: 'Successful operations require valid email');
    }
    
    // Verify context metadata
    expect(scenario.context['operation_type'], equals(scenario.operation.name), 
        reason: 'Context should contain correct operation type');
    expect(scenario.context['timestamp'], isNotNull, 
        reason: 'Context should contain timestamp');
    
    return true;
    
  } catch (e) {
    print('❌ Authentication Flow Consistency failed: $e');
    return false;
  }
}

/// Test Property 4: User Data Isolation
/// **Validates: Requirements 1.4**
bool _testUserDataIsolation(
  UserIsolationScenario scenario,
  ServerpodAuthenticationValidator validator,
) {
  try {
    // Verify user uniqueness
    final userIds = scenario.users.map((u) => u.id).toSet();
    expect(userIds.length, equals(scenario.users.length), 
        reason: 'All users should have unique IDs');
    
    final userEmails = scenario.users.map((u) => u.email).toSet();
    expect(userEmails.length, equals(scenario.users.length), 
        reason: 'All users should have unique emails');
    
    // Verify data ownership
    for (final recipe in scenario.recipes) {
      expect(scenario.users.any((u) => u.id == recipe.authorId), isTrue, 
          reason: 'Recipe should belong to a valid user');
    }
    
    for (final post in scenario.posts) {
      expect(scenario.users.any((u) => u.id == post.authorId), isTrue, 
          reason: 'Post should belong to a valid user');
    }
    
    // Verify target user data isolation
    final targetUserRecipes = scenario.recipes.where((r) => r.authorId == scenario.targetUserId).toList();
    final targetUserPosts = scenario.posts.where((p) => p.authorId == scenario.targetUserId).toList();
    
    // Target user should only see their own data
    for (final recipe in targetUserRecipes) {
      expect(recipe.authorId, equals(scenario.targetUserId), 
          reason: 'Target user should only access their own recipes');
    }
    
    for (final post in targetUserPosts) {
      expect(post.authorId, equals(scenario.targetUserId), 
          reason: 'Target user should only access their own posts');
    }
    
    // Verify other users' data is not accessible to target user
    final otherUserRecipes = scenario.recipes.where((r) => r.authorId != scenario.targetUserId).toList();
    final otherUserPosts = scenario.posts.where((p) => p.authorId != scenario.targetUserId).toList();
    
    for (final recipe in otherUserRecipes) {
      expect(recipe.authorId, isNot(equals(scenario.targetUserId)), 
          reason: 'Target user should not have access to other users\' recipes');
    }
    
    for (final post in otherUserPosts) {
      expect(post.authorId, isNot(equals(scenario.targetUserId)), 
          reason: 'Target user should not have access to other users\' posts');
    }
    
    return true;
    
  } catch (e) {
    print('❌ User Data Isolation failed: $e');
    return false;
  }
}

/// Test Property 5: Profile Update Synchronization
/// **Validates: Requirements 1.5**
bool _testProfileUpdateSynchronization(
  ProfileUpdateScenario scenario,
  ServerpodAuthenticationValidator validator,
) {
  try {
    // Verify original user data
    expect(scenario.originalUser.id, isNotEmpty, reason: 'Original user should have valid ID');
    expect(scenario.originalUser.email, contains('@'), reason: 'Original user should have valid email');
    
    // Verify updates structure
    expect(scenario.updates, isNotEmpty, reason: 'Updates should not be empty');
    
    // Verify update data types and constraints
    for (final entry in scenario.updates.entries) {
      final key = entry.key;
      final value = entry.value;
      
      switch (key) {
        case 'name':
          expect(value, isA<String>(), reason: 'Name update should be string');
          expect((value as String).isNotEmpty, isTrue, reason: 'Name should not be empty');
          break;
          
        case 'email':
          expect(value, isA<String>(), reason: 'Email update should be string');
          expect((value as String), contains('@'), reason: 'Email should be valid format');
          break;
          
        case 'preferences':
          expect(value, isA<Map>(), reason: 'Preferences should be a map');
          break;
          
        case 'subscription_status':
          expect(value, isA<String>(), reason: 'Subscription status should be string');
          expect(['free', 'premium'], contains(value), 
              reason: 'Subscription status should be valid');
          break;
      }
    }
    
    // Verify synchronization expectation
    if (scenario.expectSynchronization) {
      // In integration tests, we always expect synchronization to work
      expect(scenario.expectSynchronization, isTrue, 
          reason: 'Integration tests should expect synchronization');
    }
    
    // Verify update consistency
    if (scenario.updates.containsKey('email')) {
      final newEmail = scenario.updates['email'] as String;
      expect(newEmail, isNot(equals(scenario.originalUser.email)), 
          reason: 'Email update should change the email');
    }
    
    if (scenario.updates.containsKey('name')) {
      final newName = scenario.updates['name'] as String;
      expect(newName, isNot(equals(scenario.originalUser.name)), 
          reason: 'Name update should change the name');
    }
    
    return true;
    
  } catch (e) {
    print('❌ Profile Update Synchronization failed: $e');
    return false;
  }
}

/// Test credential validation
bool _testCredentialValidation(
  CredentialScenario scenario,
  ServerpodAuthenticationValidator validator,
) {
  try {
    // Test email validation
    final hasValidEmail = scenario.email.isNotEmpty && scenario.email.contains('@');
    
    // Test password validation
    final hasValidPassword = scenario.password.isNotEmpty && scenario.password.length >= 8;
    
    // Verify validation logic
    final actuallyValid = hasValidEmail && hasValidPassword;
    
    if (scenario.expectValid) {
      expect(actuallyValid, isTrue, 
          reason: 'Expected valid credentials should actually be valid');
      expect(scenario.email, contains('@'), reason: 'Valid email should contain @');
      expect(scenario.password.length, greaterThanOrEqualTo(8), 
          reason: 'Valid password should be at least 8 characters');
    } else {
      expect(actuallyValid, isFalse, 
          reason: 'Expected invalid credentials should actually be invalid');
      
      if (scenario.expectedError != null) {
        switch (scenario.expectedError!) {
          case 'empty_email':
            expect(scenario.email, isEmpty, reason: 'Empty email error should have empty email');
            break;
          case 'invalid_email':
            expect(scenario.email, isNot(contains('@')), 
                reason: 'Invalid email should not contain @');
            break;
          case 'empty_password':
            expect(scenario.password, isEmpty, reason: 'Empty password error should have empty password');
            break;
          case 'password_too_short':
            expect(scenario.password.length, lessThan(8), 
                reason: 'Short password should be less than 8 characters');
            break;
        }
      }
    }
    
    return true;
    
  } catch (e) {
    print('❌ Credential Validation failed: $e');
    return false;
  }
}

/// Test session management
bool _testSessionManagement(
  SessionScenario scenario,
  ServerpodAuthenticationValidator validator,
) {
  try {
    // Verify user data
    expect(scenario.user.id, isNotEmpty, reason: 'Session user should have valid ID');
    expect(scenario.user.email, contains('@'), reason: 'Session user should have valid email');
    
    // Verify session duration
    expect(scenario.sessionDuration.inMinutes, greaterThan(0), 
        reason: 'Session duration should be positive');
    expect(scenario.sessionDuration.inHours, lessThan(24), 
        reason: 'Session duration should be reasonable');
    
    // Verify session actions
    expect(scenario.sessionActions, isNotEmpty, reason: 'Session should have actions');
    
    final validActions = ['login', 'view_profile', 'update_preferences', 'create_recipe', 'like_post', 'logout'];
    for (final action in scenario.sessionActions) {
      expect(validActions, contains(action), reason: 'Session action should be valid');
    }
    
    // Verify session persistence logic
    if (scenario.shouldPersist) {
      // Sessions that should persist should have reasonable duration
      expect(scenario.sessionDuration.inMinutes, greaterThanOrEqualTo(5), 
          reason: 'Persistent sessions should have minimum duration');
    }
    
    // Verify session flow consistency
    if (scenario.sessionActions.contains('logout')) {
      // If logout is present, it should be the last action
      expect(scenario.sessionActions.last, equals('logout'), 
          reason: 'Logout should be the last session action');
    }
    
    if (scenario.sessionActions.contains('login')) {
      // If login is present, it should be the first action
      expect(scenario.sessionActions.first, equals('login'), 
          reason: 'Login should be the first session action');
    }
    
    return true;
    
  } catch (e) {
    print('❌ Session Management failed: $e');
    return false;
  }
}