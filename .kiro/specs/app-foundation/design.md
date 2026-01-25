# Design Document

## Overview

LetsCook is a comprehensive Flutter application that transforms food inspiration into actionable cooking experiences. The app leverages modern technologies including Serverpod for backend services, Google Gemini AI for intelligent recipe generation, and RevenueCat for subscription management. The architecture follows clean architecture principles with clear separation of concerns, ensuring scalability, maintainability, and testability.

The application provides a seamless user experience from discovery through cooking, with features including AI-powered recipe generation, community-driven content sharing, smart search capabilities, and subscription-based premium features.

## Architecture

### High-Level Architecture

```mermaid
graph TB
    subgraph "Flutter Frontend"
        UI[UI Layer - Screens & Widgets]
        BL[Business Logic - BLoC/Cubit]
        DL[Data Layer - Repositories]
    end
    
    subgraph "Backend Services"
        SP[Serverpod Backend]
        DB[(PostgreSQL Database)]
        FS[File Storage]
    end
    
    subgraph "External Services"
        GA[Google Gemini AI]
        RC[RevenueCat]
        AUTH[Authentication Provider]
    end
    
    UI --> BL
    BL --> DL
    DL --> SP
    SP --> DB
    SP --> FS
    DL --> GA
    DL --> RC
    DL --> AUTH
```

### Clean Architecture Layers

**Presentation Layer:**
- Screens and widgets for user interface
- BLoC/Cubit for state management
- Navigation and routing logic

**Domain Layer:**
- Business entities and models
- Use cases and business rules
- Repository interfaces

**Data Layer:**
- Repository implementations
- Data sources (remote/local)
- API clients and services

## Components and Interfaces

### Core Components

#### 1. Authentication System
```dart
abstract class AuthRepository {
  Future<User> signInWithEmail(String email, String password);
  Future<User> signUpWithEmail(String email, String password);
  Future<User?> signInWithGoogle();
  Future<void> signOut();
  Stream<User?> get authStateChanges;
}
```

#### 2. Recipe Management System
```dart
abstract class RecipeRepository {
  Future<List<Recipe>> getRecipes({RecipeFilter? filter});
  Future<Recipe> getRecipeById(String id);
  Future<List<Recipe>> searchRecipes(String query);
  Future<Recipe> saveRecipe(Recipe recipe);
  Future<void> deleteRecipe(String id);
}
```

#### 3. AI Recipe Generation Service
```dart
abstract class AIRecipeService {
  Future<Recipe> generateFromText(String description);
  Future<Recipe> generateFromImage(String imageUrl);
  Future<Recipe> generateFromVideo(String videoUrl);
  Future<List<String>> generateGroceryList(Recipe recipe);
}
```

#### 4. Community Service
```dart
abstract class CommunityRepository {
  Future<List<CommunityPost>> getCommunityFeed();
  Future<CommunityPost> createPost(CommunityPost post);
  Future<void> likePost(String postId);
  Future<void> commentOnPost(String postId, String comment);
}
```

#### 5. Subscription Management
```dart
abstract class SubscriptionRepository {
  Future<SubscriptionStatus> getSubscriptionStatus();
  Future<List<Offering>> getAvailableOfferings();
  Future<PurchaseResult> purchaseSubscription(String productId);
  Stream<SubscriptionStatus> get subscriptionStatusStream;
}
```

### Navigation Architecture

The app uses a bottom navigation structure with four main tabs:

```dart
enum AppTab {
  home,
  aiRecipes,
  community,
  profile,
}

class MainNavigationController extends Cubit<AppTab> {
  MainNavigationController() : super(AppTab.home);
  
  void selectTab(AppTab tab) => emit(tab);
}
```

### State Management Architecture

Using BLoC pattern for predictable state management:

```dart
// Authentication BLoC
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository _authRepository;
  
  AuthBloc(this._authRepository) : super(AuthInitial()) {
    on<SignInRequested>(_onSignInRequested);
    on<SignUpRequested>(_onSignUpRequested);
    on<SignOutRequested>(_onSignOutRequested);
  }
}

// Recipe BLoC
class RecipeBloc extends Bloc<RecipeEvent, RecipeState> {
  final RecipeRepository _recipeRepository;
  
  RecipeBloc(this._recipeRepository) : super(RecipeInitial()) {
    on<LoadRecipes>(_onLoadRecipes);
    on<SearchRecipes>(_onSearchRecipes);
    on<SaveRecipe>(_onSaveRecipe);
  }
}
```

## Data Models

### Core Entities

#### User Model
```dart
class User {
  final String id;
  final String email;
  final String? displayName;
  final String? photoUrl;
  final DateTime createdAt;
  final SubscriptionStatus subscriptionStatus;
  
  const User({
    required this.id,
    required this.email,
    this.displayName,
    this.photoUrl,
    required this.createdAt,
    required this.subscriptionStatus,
  });
}
```

#### Recipe Model
```dart
class Recipe {
  final String id;
  final String title;
  final String description;
  final String? imageUrl;
  final String? videoUrl;
  final List<Ingredient> ingredients;
  final List<CookingStep> steps;
  final NutritionInfo nutrition;
  final RecipeMetadata metadata;
  final String publisherId;
  final RecipeSource source;
  
  const Recipe({
    required this.id,
    required this.title,
    required this.description,
    this.imageUrl,
    this.videoUrl,
    required this.ingredients,
    required this.steps,
    required this.nutrition,
    required this.metadata,
    required this.publisherId,
    required this.source,
  });
}
```

#### Ingredient Model
```dart
class Ingredient {
  final String name;
  final double quantity;
  final String unit;
  final String? notes;
  
  const Ingredient({
    required this.name,
    required this.quantity,
    required this.unit,
    this.notes,
  });
}
```

#### Cooking Step Model
```dart
class CookingStep {
  final int stepNumber;
  final String instruction;
  final Duration? duration;
  final String? temperature;
  final List<String>? tips;
  
  const CookingStep({
    required this.stepNumber,
    required this.instruction,
    this.duration,
    this.temperature,
    this.tips,
  });
}
```

#### Nutrition Info Model
```dart
class NutritionInfo {
  final int calories;
  final double protein;
  final double carbohydrates;
  final double fat;
  final double fiber;
  final double sugar;
  final double sodium;
  
  const NutritionInfo({
    required this.calories,
    required this.protein,
    required this.carbohydrates,
    required this.fat,
    required this.fiber,
    required this.sugar,
    required this.sodium,
  });
}
```

### Backend Integration Models

#### Serverpod Integration
```dart
// Generated by Serverpod
class RecipeEndpoint extends Endpoint {
  Future<List<Recipe>> getRecipes(Session session, {RecipeFilter? filter}) async {
    // Implementation handled by Serverpod
  }
  
  Future<Recipe> createRecipe(Session session, Recipe recipe) async {
    // Implementation handled by Serverpod
  }
}
```

#### Gemini AI Integration
```dart
class GeminiRecipeGenerator {
  final GenerativeModel _model;
  
  GeminiRecipeGenerator(String apiKey) 
    : _model = GenerativeModel(model: 'gemini-pro-vision', apiKey: apiKey);
  
  Future<Recipe> generateFromPrompt(String prompt, {String? imageUrl}) async {
    final content = [
      Content.text(prompt),
      if (imageUrl != null) Content.data('image/jpeg', await _loadImage(imageUrl)),
    ];
    
    final response = await _model.generateContent(content);
    return _parseRecipeFromResponse(response.text);
  }
}
```

#### RevenueCat Integration
```dart
class RevenueCatService {
  Future<void> initialize() async {
    await Purchases.setLogLevel(LogLevel.debug);
    await Purchases.configure(PurchasesConfiguration(_apiKey));
  }
  
  Future<CustomerInfo> getCustomerInfo() async {
    return await Purchases.getCustomerInfo();
  }
  
  Future<Offerings> getOfferings() async {
    return await Purchases.getOfferings();
  }
}
```

## Correctness Properties

*A property is a characteristic or behavior that should hold true across all valid executions of a system—essentially, a formal statement about what the system should do. Properties serve as the bridge between human-readable specifications and machine-verifiable correctness guarantees.*

### Property Reflection

After analyzing all acceptance criteria, several properties can be consolidated to eliminate redundancy:

- Authentication navigation properties (1.2, 1.3) can be combined into a single property about navigation based on authentication state
- Recipe display properties (3.2, 3.3) can be combined into a comprehensive recipe card display property
- Community interaction properties (6.2, 6.4) can be combined into a single property about community feature functionality
- Data persistence properties (8.3, 8.4, 8.5) can be combined into a comprehensive data reliability property

### Core Properties

**Property 1: Authentication-based Navigation**
*For any* authentication state (authenticated or unauthenticated), the system should navigate to the appropriate screen (main app for authenticated, login for unauthenticated) after the splash screen
**Validates: Requirements 1.2, 1.3**

**Property 2: Credential Validation**
*For any* set of user credentials, the authentication system should either successfully authenticate valid credentials or display appropriate error messages for invalid credentials
**Validates: Requirements 1.4, 1.5**

**Property 3: Session Persistence**
*For any* successful authentication, the user session should persist across app restarts until explicitly logged out
**Validates: Requirements 1.7**

**Property 4: Tab Navigation Consistency**
*For any* navigation tab selection, the system should display the corresponding screen and maintain proper visual feedback for the selected tab
**Validates: Requirements 2.3, 2.5**

**Property 5: Tab State Preservation**
*For any* sequence of tab navigation, each tab should maintain its state when returning to it
**Validates: Requirements 2.4**

**Property 6: Recipe Card Information Completeness**
*For any* recipe displayed in the feed, the recipe card should contain all required information (image, name, nutritional info, cooking time, cuisine tags, and publisher attribution)
**Validates: Requirements 3.2, 3.3**

**Property 7: Recipe Navigation**
*For any* recipe card interaction, tapping the card should navigate to the detailed recipe view
**Validates: Requirements 3.4**

**Property 8: Recipe Detail Completeness**
*For any* recipe detail view, all required sections (ingredients, instructions, nutritional breakdown) should be displayed
**Validates: Requirements 3.5**

**Property 9: Search Filter Application**
*For any* applied filter criteria, the displayed recipes should match all selected filter conditions
**Validates: Requirements 4.3**

**Property 10: Search Result Consistency**
*For any* search results, the display format should maintain the same card layout and information density as the regular feed
**Validates: Requirements 4.4**

**Property 11: Natural Language Query Processing**
*For any* natural language search query, the system should return results that are relevant to the query terms
**Validates: Requirements 4.2**

**Property 12: Subscription-based Feature Access**
*For any* user accessing AI features, the system should check subscription status and either provide access (premium users) or display upgrade prompts (non-premium users)
**Validates: Requirements 5.1, 5.5**

**Property 13: AI Recipe Generation Completeness**
*For any* AI-generated recipe, the output should contain all required components (ingredients, steps, timings, nutritional information) and be formatted as a tickable grocery checklist
**Validates: Requirements 5.3, 5.4**

**Property 14: AI Input Processing**
*For any* premium user input (text, image, or video), the system should successfully process it using Gemini AI
**Validates: Requirements 5.2**

**Property 15: AI Recipe Persistence**
*For any* AI-generated recipe, users should be able to save it to their collection
**Validates: Requirements 5.6**

**Property 16: Community Recipe Creation**
*For any* community recipe creation, users should be able to add all required components (images, ingredients, steps, metadata)
**Validates: Requirements 6.2**

**Property 17: Community Engagement Display**
*For any* community recipe, engagement metrics (likes, comments, saves) should be displayed and interaction options should be available
**Validates: Requirements 6.3, 6.4**

**Property 18: UI Consistency Across Feeds**
*For any* recipe display context (main feed, community feed, search results), the UI patterns should remain consistent
**Validates: Requirements 6.5, 4.4**

**Property 19: Profile Content Completeness**
*For any* profile view, all required sections (saved recipes, subscription status, account settings) should be displayed
**Validates: Requirements 7.2**

**Property 20: Subscription Management Integration**
*For any* subscription management action, the system should use RevenueCat for payment processing
**Validates: Requirements 7.3**

**Property 21: Dynamic Feature Access**
*For any* subscription status change, feature access should update accordingly throughout the app
**Validates: Requirements 7.4**

**Property 22: Logout Data Clearing**
*For any* logout action, the system should clear all session data and navigate to the authentication screen
**Validates: Requirements 7.5**

**Property 23: Data Persistence Reliability**
*For any* user-created or AI-generated content, the system should reliably store and retrieve the data, including handling offline scenarios with proper synchronization
**Validates: Requirements 8.3, 8.4, 8.5**

## Error Handling

### Authentication Errors
- Invalid credentials: Display user-friendly error messages
- Network connectivity issues: Show offline indicators and retry options
- Session expiration: Automatically redirect to login with appropriate messaging

### API Integration Errors
- Gemini AI service failures: Graceful degradation with error messaging
- RevenueCat service issues: Maintain local subscription state with sync retry
- Serverpod backend errors: Implement exponential backoff and user feedback

### Data Validation Errors
- Recipe creation validation: Real-time field validation with clear error indicators
- Search query validation: Handle malformed queries gracefully
- Image upload failures: Provide retry mechanisms and format guidance

### Network and Connectivity
- Offline mode: Cache critical data and provide offline functionality
- Slow connections: Implement loading states and timeout handling
- Intermittent connectivity: Queue operations for retry when connection restored

## Testing Strategy

### Dual Testing Approach

The testing strategy employs both unit tests and property-based tests to ensure comprehensive coverage:

**Unit Tests:**
- Specific examples and edge cases for each component
- Integration points between different services
- Error conditions and boundary cases
- UI widget behavior and state management

**Property-Based Tests:**
- Universal properties that hold across all inputs
- Comprehensive input coverage through randomization
- Validation of business rules and invariants
- Cross-platform behavior consistency

### Property-Based Testing Configuration

**Framework:** Use the `test` package with custom property testing utilities for Dart/Flutter
**Iterations:** Minimum 100 iterations per property test
**Test Tagging:** Each property test must reference its design document property using the format:
`// Feature: app-foundation, Property {number}: {property_text}`

### Testing Categories

**Authentication Testing:**
- Property tests for authentication state transitions
- Unit tests for specific credential validation scenarios
- Integration tests for third-party authentication providers

**Navigation Testing:**
- Property tests for tab navigation consistency
- Unit tests for specific navigation edge cases
- Widget tests for navigation UI components

**Recipe Management Testing:**
- Property tests for recipe data integrity
- Unit tests for recipe parsing and validation
- Integration tests for backend synchronization

**AI Integration Testing:**
- Property tests for AI response processing
- Unit tests for specific input format handling
- Mock tests for AI service integration

**Subscription Testing:**
- Property tests for feature access control
- Unit tests for RevenueCat integration scenarios
- Integration tests for subscription state synchronization

**Community Features Testing:**
- Property tests for community interaction workflows
- Unit tests for engagement metric calculations
- Integration tests for real-time updates

### Test Data Management

**Mock Data Generation:**
- Realistic recipe data with varied nutritional profiles
- User profiles with different subscription states
- Community content with engagement metrics
- AI responses with different complexity levels

**Test Environment Setup:**
- Isolated test databases for backend testing
- Mock services for external API integration
- Controlled network conditions for connectivity testing
- Subscription sandbox environments for payment testing