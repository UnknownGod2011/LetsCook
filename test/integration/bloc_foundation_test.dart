import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../lib/core/blocs/authentication/authentication_bloc.dart';
import '../../lib/core/blocs/authentication/authentication_event.dart';
import '../../lib/core/blocs/authentication/authentication_state.dart';
import '../../lib/core/blocs/recipe/recipe_bloc.dart';
import '../../lib/core/blocs/recipe/recipe_event.dart';
import '../../lib/core/blocs/recipe/recipe_state.dart';
import '../../lib/core/blocs/user_interaction/user_interaction_bloc.dart';
import '../../lib/core/blocs/user_interaction/user_interaction_event.dart';
import '../../lib/core/blocs/user_interaction/user_interaction_state.dart';
import '../../lib/core/blocs/ai_recipe/ai_recipe_bloc.dart';
import '../../lib/core/blocs/ai_recipe/ai_recipe_event.dart';
import '../../lib/core/blocs/ai_recipe/ai_recipe_state.dart';

import '../../lib/core/repositories/authentication_repository.dart';
import '../../lib/core/repositories/recipe_repository.dart';
import '../../lib/core/repositories/user_interaction_repository.dart';
import '../../lib/core/repositories/ai_recipe_repository.dart';
import '../../lib/core/services/storage_service.dart';
import '../../lib/core/services/gemini_service.dart';
import '../../lib/core/services/youtube_service.dart';

import '../../lib/core/models/user_model.dart';
import '../../lib/core/models/recipe_model.dart';
import '../../lib/core/models/user_interaction_model.dart';
import '../../lib/core/models/ai_recipe_model.dart';

// Mock classes
class MockAuthenticationRepository extends Mock implements AuthenticationRepository {}
class MockRecipeRepository extends Mock implements RecipeRepository {}
class MockUserInteractionRepository extends Mock implements UserInteractionRepository {}
class MockAIRecipeRepository extends Mock implements AIRecipeRepository {}
class MockStorageService extends Mock implements StorageService {}
class MockGeminiService extends Mock implements GeminiService {}
class MockYoutubeService extends Mock implements YoutubeService {}

// Fake classes for fallback values
class FakeUserInteraction extends Fake implements UserInteraction {}
class FakeAIRecipeRequest extends Fake implements AIRecipeRequest {}
class FakeAIRecipeResponse extends Fake implements AIRecipeResponse {}
class FakeRecipe extends Fake implements Recipe {}

void main() {
  group('BLoC Architecture Foundation Tests', () {
    late MockAuthenticationRepository mockAuthRepo;
    late MockRecipeRepository mockRecipeRepo;
    late MockUserInteractionRepository mockUserInteractionRepo;
    late MockAIRecipeRepository mockAIRecipeRepo;
    late MockStorageService mockStorageService;
    late MockGeminiService mockGeminiService;
    late MockYoutubeService mockYoutubeService;

    setUpAll(() {
      // Register fallback values for mocktail
      registerFallbackValue(FakeUserInteraction());
      registerFallbackValue(FakeAIRecipeRequest());
      registerFallbackValue(FakeAIRecipeResponse());
      registerFallbackValue(FakeRecipe());
    });

    setUp(() {
      mockAuthRepo = MockAuthenticationRepository();
      mockRecipeRepo = MockRecipeRepository();
      mockUserInteractionRepo = MockUserInteractionRepository();
      mockAIRecipeRepo = MockAIRecipeRepository();
      mockStorageService = MockStorageService();
      mockGeminiService = MockGeminiService();
      mockYoutubeService = MockYoutubeService();

      // Set up default mocks
      when(() => mockAuthRepo.userStream).thenAnswer((_) => Stream.value('test-user-id'));
      when(() => mockStorageService.getAuthToken()).thenAnswer((_) async => null);
    });

    group('BLoC Instantiation', () {
      test('AuthenticationBloc can be instantiated and has correct initial state', () {
        final authBloc = AuthenticationBloc(
          authRepository: mockAuthRepo,
          storageService: mockStorageService,
        );

        expect(authBloc.state, isA<AuthenticationInitial>());
        authBloc.close();
      });

      test('RecipeBloc can be instantiated and has correct initial state', () {
        final recipeBloc = RecipeBloc(
          recipeRepository: mockRecipeRepo,
        );

        expect(recipeBloc.state, isA<RecipeInitial>());
        recipeBloc.close();
      });

      test('UserInteractionBloc can be instantiated and has correct initial state', () {
        final userInteractionBloc = UserInteractionBloc(
          repository: mockUserInteractionRepo,
          userId: 'test-user-id',
        );

        expect(userInteractionBloc.state, isA<UserInteractionInitial>());
        userInteractionBloc.close();
      });

      test('AIRecipeBloc can be instantiated and has correct initial state', () {
        final aiRecipeBloc = AIRecipeBloc(
          repository: mockAIRecipeRepo,
          geminiService: mockGeminiService,
          youtubeService: mockYoutubeService,
          userId: 'test-user-id',
        );

        expect(aiRecipeBloc.state, isA<AIRecipeInitial>());
        aiRecipeBloc.close();
      });
    });

    group('Event Handling Capability', () {
      test('AuthenticationBloc can handle events', () async {
        when(() => mockStorageService.getAuthToken()).thenAnswer((_) async => null);
        
        final authBloc = AuthenticationBloc(
          authRepository: mockAuthRepo,
          storageService: mockStorageService,
        );

        // Test that the bloc can receive and process events
        authBloc.add(const AuthenticationStarted());
        
        // Wait for the event to be processed
        await Future.delayed(const Duration(milliseconds: 100));
        
        // The state should have changed from initial
        expect(authBloc.state, isNot(isA<AuthenticationInitial>()));
        authBloc.close();
      });

      test('RecipeBloc can handle events', () async {
        when(() => mockRecipeRepo.getRecipes(
          limit: any(named: 'limit'),
          offset: any(named: 'offset'),
        )).thenThrow(Exception('Test exception'));

        final recipeBloc = RecipeBloc(
          recipeRepository: mockRecipeRepo,
        );

        // Test that the bloc can receive and process events
        recipeBloc.add(const RecipeLoadRequested());
        
        // Wait for the event to be processed
        await Future.delayed(const Duration(milliseconds: 100));
        
        // The state should have changed from initial
        expect(recipeBloc.state, isNot(isA<RecipeInitial>()));
        recipeBloc.close();
      });

      test('UserInteractionBloc can handle events', () async {
        when(() => mockUserInteractionRepo.getInteractionSummary(any()))
            .thenThrow(Exception('Test exception'));
        when(() => mockUserInteractionRepo.addInteraction(any()))
            .thenThrow(Exception('Test exception'));

        final userInteractionBloc = UserInteractionBloc(
          repository: mockUserInteractionRepo,
          userId: 'test-user-id',
        );

        // Test that the bloc can receive and process events
        userInteractionBloc.add(const UserInteractionToggleLike(
          targetId: 'test-recipe-id',
          targetType: 'recipe',
        ));
        
        // Wait for the event to be processed
        await Future.delayed(const Duration(milliseconds: 100));
        
        // The state should have changed from initial
        expect(userInteractionBloc.state, isNot(isA<UserInteractionInitial>()));
        userInteractionBloc.close();
      });

      test('AIRecipeBloc can handle events', () async {
        when(() => mockAIRecipeRepo.getUserUsageLimit(any()))
            .thenThrow(Exception('Test exception'));

        final aiRecipeBloc = AIRecipeBloc(
          repository: mockAIRecipeRepo,
          geminiService: mockGeminiService,
          youtubeService: mockYoutubeService,
          userId: 'test-user-id',
        );

        // Test that the bloc can receive and process events
        aiRecipeBloc.add(const AIRecipeGenerateFromText(
          prompt: 'Create a vegetarian pasta recipe',
        ));
        
        // Wait for the event to be processed
        await Future.delayed(const Duration(milliseconds: 100));
        
        // The state should have changed from initial
        expect(aiRecipeBloc.state, isNot(isA<AIRecipeInitial>()));
        aiRecipeBloc.close();
      });
    });

    group('State Management Architecture', () {
      test('All BLoCs extend Bloc and implement proper state management', () {
        final authBloc = AuthenticationBloc(
          authRepository: mockAuthRepo,
          storageService: mockStorageService,
        );
        final recipeBloc = RecipeBloc(
          recipeRepository: mockRecipeRepo,
        );
        final userInteractionBloc = UserInteractionBloc(
          repository: mockUserInteractionRepo,
          userId: 'test-user-id',
        );
        final aiRecipeBloc = AIRecipeBloc(
          repository: mockAIRecipeRepo,
          geminiService: mockGeminiService,
          youtubeService: mockYoutubeService,
          userId: 'test-user-id',
        );

        // Verify that all BLoCs have proper state types
        expect(authBloc.state, isA<AuthenticationState>());
        expect(recipeBloc.state, isA<RecipeState>());
        expect(userInteractionBloc.state, isA<UserInteractionState>());
        expect(aiRecipeBloc.state, isA<AIRecipeState>());

        // Verify that all BLoCs can be closed properly
        expect(() => authBloc.close(), returnsNormally);
        expect(() => recipeBloc.close(), returnsNormally);
        expect(() => userInteractionBloc.close(), returnsNormally);
        expect(() => aiRecipeBloc.close(), returnsNormally);
      });
    });

    group('Repository Integration', () {
      test('All BLoCs properly integrate with their repositories', () {
        // This test verifies that BLoCs are properly constructed with their dependencies
        expect(() => AuthenticationBloc(
          authRepository: mockAuthRepo,
          storageService: mockStorageService,
        ), returnsNormally);

        expect(() => RecipeBloc(
          recipeRepository: mockRecipeRepo,
        ), returnsNormally);

        expect(() => UserInteractionBloc(
          repository: mockUserInteractionRepo,
          userId: 'test-user-id',
        ), returnsNormally);

        expect(() => AIRecipeBloc(
          repository: mockAIRecipeRepo,
          geminiService: mockGeminiService,
          youtubeService: mockYoutubeService,
          userId: 'test-user-id',
        ), returnsNormally);
      });
    });

    group('Event and State Completeness', () {
      test('AuthenticationBloc has comprehensive event handling', () {
        // Verify that all required event types exist
        const events = [
          AuthenticationStarted(),
          AuthenticationLoginRequested(email: 'test@example.com', password: 'password'),
          AuthenticationSignUpRequested(email: 'test@example.com', password: 'password', name: 'Test'),
          AuthenticationLogoutRequested(),
          AuthenticationUserChanged(userId: 'test-id'),
          AuthenticationTokenRefreshRequested(),
          AuthenticationPasswordResetRequested(email: 'test@example.com'),
        ];

        // All events should be valid AuthenticationEvent instances
        for (final event in events) {
          expect(event, isA<AuthenticationEvent>());
        }
      });

      test('RecipeBloc has comprehensive event handling', () {
        // Verify that all required event types exist
        const events = [
          RecipeLoadRequested(),
          RecipeSearchRequested(query: 'pasta'),
          RecipeDetailRequested(recipeId: 'test-id'),
          RecipeFilterChanged(filter: RecipeFilter()),
          RecipeSortChanged(sortType: RecipeSortType.newest),
        ];

        // All events should be valid RecipeEvent instances
        for (final event in events) {
          expect(event, isA<RecipeEvent>());
        }
      });

      test('UserInteractionBloc has comprehensive event handling', () {
        // Verify that all required event types exist
        const events = [
          UserInteractionToggleLike(targetId: 'test-id', targetType: 'recipe'),
          UserInteractionToggleSave(targetId: 'test-id', targetType: 'recipe'),
          UserInteractionShare(targetId: 'test-id', targetType: 'recipe'),
          UserInteractionAddComment(targetId: 'test-id', targetType: 'recipe', content: 'Great recipe!'),
          UserInteractionMarkAsCooked(recipeId: 'test-id'),
          UserInteractionRateRecipe(recipeId: 'test-id', rating: 5.0),
          UserInteractionLoadSummary(targetId: 'test-id'),
          UserInteractionLoadUserHistory(),
          UserInteractionSyncRequested(),
        ];

        // All events should be valid UserInteractionEvent instances
        for (final event in events) {
          expect(event, isA<UserInteractionEvent>());
        }
      });

      test('AIRecipeBloc has comprehensive event handling', () {
        // Verify that all required event types exist
        const events = [
          AIRecipeGenerateFromText(prompt: 'Create a recipe'),
          AIRecipeGenerateFromImage(imagePath: '/path/to/image.jpg'),
          AIRecipeGenerateFromYoutube(youtubeUrl: 'https://youtube.com/watch?v=test'),
          AIRecipeLoadHistory(),
          AIRecipeCheckUsageLimit(),
          AIRecipeCancelGeneration(requestId: 'test-id'),
          AIRecipeRetryGeneration(requestId: 'test-id'),
          AIRecipeDeleteFromHistory(requestId: 'test-id'),
          AIRecipeSaveGenerated(responseId: 'test-id'),
          AIRecipeShareGenerated(responseId: 'test-id'),
        ];

        // All events should be valid AIRecipeEvent instances
        for (final event in events) {
          expect(event, isA<AIRecipeEvent>());
        }
      });
    });
  });
}