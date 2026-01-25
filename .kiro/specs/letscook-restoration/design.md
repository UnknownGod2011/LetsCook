# Design Document: LetsCook App Restoration

## Overview

The LetsCook app restoration project focuses on rebuilding a comprehensive AI-powered vegetarian & vegan cooking platform using modern Flutter architecture patterns. The design emphasizes centralized state management, seamless cross-tab synchronization, and premium user experience while integrating Serverpod backend, Gemini AI, and RevenueCat monetization.

The architecture follows a reactive, event-driven approach where user interactions propagate instantly across all app sections, ensuring data consistency and smooth user experience. The design prioritizes maintainability, testability, and scalability while delivering a polished, premium mobile-first experience.

## Architecture

### High-Level Architecture

```mermaid
graph TB
    subgraph "Flutter App"
        UI[UI Layer]
        BLoC[BLoC State Management]
        Repo[Repository Layer]
        Services[Service Layer]
    end
    
    subgraph "External Services"
        SP[Serverpod Backend]
        Gemini[Gemini AI API]
        RC[RevenueCat]
    end
    
    UI --> BLoC
    BLoC --> Repo
    Repo --> Services
    Services --> SP
    Services --> Gemini
    Services --> RC
    
    SP --> Services
    Gemini --> Services
    RC --> Services
```

### State Management Architecture

The app uses **BLoC (Business Logic Component)** pattern for centralized, reactive state management:

- **Single Source of Truth**: All app state is managed through dedicated BLoCs
- **Event-Driven**: User interactions trigger events that update state
- **Reactive Streams**: UI components listen to state changes via streams
- **Cross-Tab Synchronization**: Shared BLoCs ensure state consistency across tabs

### Layer Responsibilities

1. **UI Layer**: Stateless widgets that react to BLoC state changes
2. **BLoC Layer**: Business logic, state management, and event handling
3. **Repository Layer**: Data abstraction and caching logic
4. **Service Layer**: External API communication and data transformation

## Components and Interfaces

### Core BLoCs

#### AuthenticationBloc
```dart
abstract class AuthenticationEvent {}
class LoginRequested extends AuthenticationEvent {
  final String email, password;
}
class LogoutRequested extends AuthenticationEvent {}

abstract class AuthenticationState {}
class AuthenticationInitial extends AuthenticationState {}
class AuthenticationLoading extends AuthenticationState {}
class AuthenticationAuthenticated extends AuthenticationState {
  final User user;
}
class AuthenticationUnauthenticated extends AuthenticationState {}
class AuthenticationError extends AuthenticationState {
  final String message;
}
```

#### RecipeBloc
```dart
abstract class RecipeEvent {}
class LoadRecipes extends RecipeEvent {}
class SearchRecipes extends RecipeEvent {
  final String query;
}
class LoadRecipeDetail extends RecipeEvent {
  final String recipeId;
}

abstract class RecipeState {}
class RecipeLoading extends RecipeState {}
class RecipeLoaded extends RecipeState {
  final List<Recipe> recipes;
}
class RecipeDetailLoaded extends RecipeState {
  final Recipe recipe;
}
class RecipeError extends RecipeState {
  final String message;
}
```

#### UserInteractionBloc
```dart
abstract class UserInteractionEvent {}
class LikeRecipe extends UserInteractionEvent {
  final String recipeId;
}
class SaveRecipe extends UserInteractionEvent {
  final String recipeId;
}
class CommentOnRecipe extends UserInteractionEvent {
  final String recipeId, comment;
}

abstract class UserInteractionState {}
class UserInteractionLoaded extends UserInteractionState {
  final Set<String> likedRecipes;
  final Set<String> savedRecipes;
  final Map<String, List<Comment>> comments;
}
```

#### AIRecipeBloc
```dart
abstract class AIRecipeEvent {}
class GenerateRecipeFromText extends AIRecipeEvent {
  final String prompt;
}
class GenerateRecipeFromImage extends AIRecipeEvent {
  final File image;
}
class GenerateRecipeFromYouTube extends AIRecipeEvent {
  final String url;
}

abstract class AIRecipeState {}
class AIRecipeGenerating extends AIRecipeState {}
class AIRecipeGenerated extends AIRecipeState {
  final Recipe recipe;
}
class AIRecipeError extends AIRecipeState {
  final String message;
}
```

### Repository Interfaces

#### RecipeRepository
```dart
abstract class RecipeRepository {
  Future<List<Recipe>> getRecipes();
  Future<Recipe> getRecipeById(String id);
  Future<List<Recipe>> searchRecipes(String query);
  Future<void> cacheRecipes(List<Recipe> recipes);
}
```

#### UserRepository
```dart
abstract class UserRepository {
  Future<User> authenticate(String email, String password);
  Future<void> logout();
  Future<User?> getCurrentUser();
  Future<void> updateUserPreferences(UserPreferences preferences);
}
```

#### CommunityRepository
```dart
abstract class CommunityRepository {
  Future<List<CommunityPost>> getCommunityPosts();
  Future<void> createPost(CommunityPost post);
  Future<void> likePost(String postId);
  Future<void> savePost(String postId);
  Future<void> commentOnPost(String postId, String comment);
}
```

### Service Interfaces

#### ServerpodService
```dart
class ServerpodService {
  Future<List<Recipe>> fetchRecipes();
  Future<Recipe> fetchRecipeById(String id);
  Future<User> authenticateUser(String email, String password);
  Future<void> createCommunityPost(CommunityPost post);
  Future<void> updateUserInteraction(String userId, String recipeId, InteractionType type);
}
```

#### GeminiService
```dart
class GeminiService {
  Future<Recipe> generateRecipeFromText(String prompt);
  Future<Recipe> generateRecipeFromImage(File image);
  Future<Recipe> generateRecipeFromYouTube(String url);
  Future<String> extractYouTubeContent(String url);
}
```

#### RevenueCatService
```dart
class RevenueCatService {
  Future<SubscriptionStatus> getSubscriptionStatus();
  Future<bool> hasUnlimitedAccess();
  Future<void> purchaseSubscription(String productId);
  Stream<SubscriptionStatus> subscriptionStatusStream();
}
```

## Data Models

### Core Models

#### Recipe
```dart
class Recipe {
  final String id;
  final String name;
  final String description;
  final String imageUrl;
  final List<String> ingredients;
  final List<CookingStep> steps;
  final NutritionalInfo nutritionalInfo;
  final RecipeSource source; // LetsCook or Community
  final DateTime createdAt;
  final String? authorId;
}
```

#### CookingStep
```dart
class CookingStep {
  final int stepNumber;
  final String instruction;
  final Duration cookingTime;
  final String? imageUrl;
}
```

#### NutritionalInfo
```dart
class NutritionalInfo {
  final int calories;
  final double protein;
  final double carbs;
  final double fat;
  final double fiber;
  final List<String> highlights;
}
```

#### User
```dart
class User {
  final String id;
  final String email;
  final String name;
  final UserPreferences preferences;
  final SubscriptionStatus subscriptionStatus;
  final DateTime createdAt;
}
```

#### CommunityPost
```dart
class CommunityPost {
  final String id;
  final String authorId;
  final String authorName;
  final Recipe recipe;
  final DateTime createdAt;
  final int likesCount;
  final int commentsCount;
  final bool isLikedByCurrentUser;
  final bool isSavedByCurrentUser;
}
```

#### UserInteraction
```dart
class UserInteraction {
  final String userId;
  final String recipeId;
  final InteractionType type; // like, save, comment
  final DateTime timestamp;
  final String? comment;
}

enum InteractionType { like, save, comment }
```

### Navigation and UI Models

#### AppTab
```dart
enum AppTab { home, aiRecipes, community, profile }
```

#### LoadingState
```dart
class LoadingState {
  final bool isLoading;
  final String? message;
  final double? progress;
}
```

## Correctness Properties

*A property is a characteristic or behavior that should hold true across all valid executions of a system—essentially, a formal statement about what the system should do. Properties serve as the bridge between human-readable specifications and machine-verifiable correctness guarantees.*

Before defining the correctness properties, I need to analyze the acceptance criteria from the requirements to determine which ones are testable as properties.

### Converting EARS to Properties

Based on the prework analysis, I'll convert the testable acceptance criteria into universally quantified properties, consolidating redundant ones:

**Property 1: Authentication Round Trip**
*For any* valid user credentials, authentication should succeed and create a persistent session that can be verified
**Validates: Requirements 1.3**

**Property 2: Authentication Error Handling**
*For any* invalid credentials, authentication should fail gracefully with appropriate error messages while maintaining login screen state
**Validates: Requirements 1.5**

**Property 3: Recipe Card UI Consistency**
*For any* recipe in any feed (Home or Community), the recipe card should display all required elements: image, name, description, nutritional highlights, and publication tag with consistent layout
**Validates: Requirements 2.2, 5.1, 9.1**

**Property 4: Image Loading Consistency**
*For any* recipe image, the loading process should use caching, show placeholders during loading, and fade in when complete
**Validates: Requirements 2.3**

**Property 5: Navigation Consistency**
*For any* recipe card tap, navigation to recipe detail should occur with proper transitions
**Validates: Requirements 2.4**

**Property 6: UI Quality Standards**
*For any* UI layout, there should be no pixel overflow, proper image loading, and no broken images
**Validates: Requirements 2.5, 9.3**

**Property 7: Recipe Detail Completeness**
*For any* recipe detail view, all required elements should be present: header image, name, description, nutritional breakdown, grocery list, and step-by-step instructions
**Validates: Requirements 3.1**

**Property 8: Cooking Instructions Completeness**
*For any* recipe's cooking instructions, each step should include exact quantities and cooking time
**Validates: Requirements 3.2**

**Property 9: Search Priority Ordering**
*For any* search query, results should be ordered by dish name match (highest priority), then country/cuisine, then nutritional content
**Validates: Requirements 3.3**

**Property 10: Search Responsiveness**
*For any* search input, filtering should occur instantly without delays
**Validates: Requirements 3.4**

**Property 11: AI Recipe Generation Completeness**
*For any* valid input (text, image, text+image, YouTube URL), Gemini AI should generate a complete recipe with all required components
**Validates: Requirements 4.1, 4.3**

**Property 12: YouTube Processing Fallback**
*For any* YouTube URL, the system should extract captions when available, otherwise fall back to title and description
**Validates: Requirements 4.2**

**Property 13: Cross-Tab State Synchronization**
*For any* user interaction (like, save, comment), the state change should be reflected instantly across all tabs (Home, Community, Profile)
**Validates: Requirements 5.2, 5.5, 7.1, 7.5**

**Property 14: Recipe Posting Functionality**
*For any* valid recipe post with image and details, the system should accept the upload and allow recipe detail input
**Validates: Requirements 5.3**

**Property 15: Multi-Feed Content Visibility**
*For any* posted recipe, it should appear simultaneously in Community feed, Home feed, and user Profile
**Validates: Requirements 5.4, 7.2**

**Property 16: Comment Visibility Consistency**
*For any* comment added to content, it should be visible consistently across all relevant views
**Validates: Requirements 7.3**

**Property 17: Profile Data Completeness**
*For any* user profile view, all required sections should be present: subscription status, posts, liked recipes, saved recipes, interaction history, and preferences
**Validates: Requirements 6.1**

**Property 18: Profile State Synchronization**
*For any* profile data change, the update should be reflected across all app sections
**Validates: Requirements 6.2**

**Property 19: User Activity Completeness**
*For any* user's interaction history, the display should show comprehensive activity data
**Validates: Requirements 6.4**

**Property 20: Preference Persistence**
*For any* preference change, the data should be persisted through the backend and retrievable
**Validates: Requirements 6.5**

**Property 21: Backend Authentication Management**
*For any* authentication operation, the Serverpod backend should handle session management and persistence correctly
**Validates: Requirements 8.1**

**Property 22: Backend Data Operations**
*For any* data operation (recipes, posts, interactions), the Serverpod backend should provide consistent API endpoints and data models
**Validates: Requirements 8.2, 8.3, 8.4**

**Property 23: Loading State Consistency**
*For any* content loading operation, skeleton loaders should be displayed during loading states
**Validates: Requirements 9.2**

**Property 24: Subscription Access Control**
*For any* user based on subscription status, AI generation limits should be enforced correctly (limited for free users, unlimited for paid users)
**Validates: Requirements 4.5, 10.2**

**Property 25: Subscription Status Display**
*For any* user profile, current subscription plan and billing information should be displayed accurately
**Validates: Requirements 10.3**

**Property 26: Subscription Permission Updates**
*For any* subscription change, user permissions and capabilities should be updated immediately across all relevant features
**Validates: Requirements 10.4, 10.5**

**Property 27: Payment Processing**
*For any* subscription operation, RevenueCat should handle payment processing and status management correctly
**Validates: Requirements 10.1**

## Error Handling

### Error Categories and Strategies

#### Network Errors
- **Connection Failures**: Implement exponential backoff retry logic
- **Timeout Handling**: Set appropriate timeouts for different operations (auth: 10s, data: 15s, AI: 30s)
- **Offline Mode**: Cache critical data and provide offline functionality for recipe viewing

#### Authentication Errors
- **Invalid Credentials**: Clear, user-friendly error messages
- **Session Expiry**: Automatic token refresh with fallback to re-authentication
- **Account Issues**: Specific error codes for locked, suspended, or deleted accounts

#### AI Generation Errors
- **API Failures**: Graceful degradation with retry options
- **Invalid Input**: Input validation with helpful suggestions
- **Rate Limiting**: Clear messaging about usage limits and upgrade options

#### Data Validation Errors
- **Recipe Data**: Validate completeness and format before display
- **User Input**: Real-time validation with inline error messages
- **Image Upload**: File type, size, and format validation

#### UI Error States
- **Loading Failures**: Retry buttons with error context
- **Empty States**: Helpful messaging and suggested actions
- **Navigation Errors**: Fallback routes and error boundaries

### Error Recovery Mechanisms

#### Automatic Recovery
- Network retry with exponential backoff
- Token refresh for expired sessions
- Cache fallback for offline scenarios

#### User-Initiated Recovery
- Pull-to-refresh for data updates
- Manual retry buttons for failed operations
- Clear cache options in settings

#### Error Reporting
- Anonymous error telemetry for debugging
- User feedback options for persistent issues
- Detailed logs for development builds

## Testing Strategy

### Dual Testing Approach

The testing strategy employs both **unit testing** and **property-based testing** as complementary approaches:

- **Unit Tests**: Focus on specific examples, edge cases, and error conditions
- **Property Tests**: Verify universal properties across all inputs through randomization
- **Integration Tests**: Validate component interactions and end-to-end flows

### Property-Based Testing Configuration

**Framework**: Use `test` package with custom property testing utilities for Flutter
**Iterations**: Minimum 100 iterations per property test to ensure comprehensive coverage
**Test Tagging**: Each property test tagged with format: **Feature: letscook-restoration, Property {number}: {property_text}**

### Testing Priorities

#### High Priority (Core Functionality)
1. **Authentication Flow**: Login, logout, session persistence
2. **State Synchronization**: Cross-tab data consistency
3. **Recipe Display**: Card layout, detail views, search functionality
4. **AI Integration**: Recipe generation from all input types
5. **Community Features**: Posting, interactions, feed updates

#### Medium Priority (User Experience)
1. **Navigation**: Smooth transitions, proper routing
2. **Image Handling**: Loading, caching, error states
3. **Search Performance**: Response times, result accuracy
4. **Subscription Management**: Access control, billing integration

#### Lower Priority (Polish)
1. **Animation Quality**: Transition smoothness
2. **UI Consistency**: Design system compliance
3. **Performance Metrics**: Load times, memory usage
4. **Accessibility**: Screen reader support, keyboard navigation

### Test Data Management

#### Mock Data Strategy
- **Recipe Database**: Minimum 50 diverse vegetarian/vegan recipes
- **User Profiles**: Various subscription states and interaction histories
- **Community Content**: Mix of user-generated and curated posts
- **AI Responses**: Cached Gemini responses for consistent testing

#### Test Environment Setup
- **Backend Mocking**: Serverpod test server with controlled data
- **AI Mocking**: Gemini API responses for predictable testing
- **Payment Mocking**: RevenueCat sandbox for subscription testing
- **Device Testing**: Android emulator (Pixel 6) as primary target

### Continuous Testing

#### Automated Testing Pipeline
- **Unit Tests**: Run on every commit
- **Property Tests**: Run on pull requests
- **Integration Tests**: Run on release candidates
- **Performance Tests**: Weekly automated runs

#### Manual Testing Checkpoints
- **User Flow Testing**: Complete app workflows
- **Device Compatibility**: Multiple Android versions and screen sizes
- **Network Conditions**: Various connection speeds and offline scenarios
- **Accessibility Testing**: Screen readers and assistive technologies

The testing strategy ensures comprehensive coverage while maintaining development velocity and code quality standards.