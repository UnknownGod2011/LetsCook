# LetsCook Architecture Documentation

## Overview

LetsCook is a Flutter-based AI-powered vegetarian & vegan cooking platform built with modern architecture patterns. The app follows a clean architecture approach with proper separation of concerns, reactive state management, and comprehensive testing.

## Architecture Layers

### 1. Presentation Layer (`lib/screens/`, `lib/widgets/`)
- **Responsibility**: UI components and user interactions
- **Pattern**: Stateless widgets that react to BLoC state changes
- **Key Components**:
  - Screen widgets for each major feature
  - Reusable UI components
  - Navigation and routing

### 2. Business Logic Layer (`lib/core/blocs/`)
- **Responsibility**: State management and business logic
- **Pattern**: BLoC (Business Logic Component) pattern
- **Key Components**:
  - `AuthenticationBloc`: User authentication and session management
  - `RecipeBloc`: Recipe data management and search
  - `UserInteractionBloc`: User interactions (likes, saves, comments)
  - `AIRecipeBloc`: AI-powered recipe generation
  - `SubscriptionBloc`: Subscription and monetization

### 3. Data Layer (`lib/core/repositories/`)
- **Responsibility**: Data abstraction and caching
- **Pattern**: Repository pattern with interface segregation
- **Key Components**:
  - Abstract repository interfaces
  - Mock implementations for development
  - Future: Real implementations with Serverpod integration

### 4. Service Layer (`lib/core/services/`)
- **Responsibility**: External API communication
- **Pattern**: Service classes with dependency injection
- **Key Components**:
  - `GeminiService`: AI recipe generation
  - `RevenueCatService`: Subscription management
  - `YoutubeService`: YouTube content extraction
  - `StorageService`: Local data persistence

## State Management

### BLoC Pattern Implementation

```dart
// Event-driven architecture
User Action → Event → BLoC → State → UI Update

// Cross-tab synchronization
State Change → Multiple BLoCs → Consistent UI Updates
```

### Key Principles
- **Single Source of Truth**: All state managed through BLoCs
- **Reactive Streams**: UI components listen to state changes
- **Event-Driven**: User interactions trigger events
- **Immutable State**: State objects are immutable for predictability

## Data Models

### Core Models (`lib/core/models/`)

#### User Management
- `User`: User profile and authentication data
- `UserPreferences`: User settings and preferences

#### Recipe System
- `Recipe`: Complete recipe information
- `CookingStep`: Individual cooking instructions
- `NutritionalInfo`: Nutritional breakdown

#### Community Features
- `CommunityPost`: User-generated content
- `Comment`: User comments and interactions
- `UserInteraction`: Tracking user engagement

## Dependency Injection

### Repository Provider Pattern
```dart
MultiRepositoryProvider(
  providers: [
    RepositoryProvider<AuthenticationRepository>(...),
    RepositoryProvider<RecipeRepository>(...),
    // ... other repositories
  ],
  child: MultiBlocProvider(...)
)
```

### Service Registration
- Services are registered as repository providers
- BLoCs receive dependencies through constructor injection
- Testable architecture with easy mocking

## Testing Strategy

### Dual Testing Approach

#### Unit Tests (`test/unit/`)
- Model serialization/deserialization
- BLoC state transitions
- Service method testing
- Repository implementations

#### Property-Based Tests (`test/property/`)
- Universal correctness properties
- 100+ iterations per property
- Cross-component behavior validation
- Edge case discovery

### Testing Utilities
- `PropertyTestUtils`: Generators for all data types
- Mock implementations for all external dependencies
- BLoC testing with `bloc_test` package

## Configuration Management

### Environment Configuration (`lib/core/config/`)
- Centralized API key management
- Environment-specific settings
- Development vs. production configurations

### Key Configuration Areas
- API endpoints and keys
- Feature flags
- Debug settings
- Default values

## External Integrations

### AI Services
- **Gemini AI**: Recipe generation from text, images, YouTube
- **YouTube API**: Content extraction and processing

### Backend Services
- **Serverpod**: Backend API and data persistence
- **RevenueCat**: Subscription and payment processing

### Storage
- **Hive**: Local data caching
- **SharedPreferences**: User preferences
- **Cached Network Image**: Image caching

## Development Workflow

### Setup Process
1. Run `dart scripts/setup_environment.dart`
2. Configure API keys in `environment.dart`
3. Run `flutter pub get`
4. Execute `flutter run`

### Code Quality
- Comprehensive linting with `flutter_lints`
- Automated testing on commits
- Property-based testing for critical paths

### Build Process
- Debug builds for development
- Release builds with optimizations
- Automated testing pipeline

## Performance Considerations

### State Management
- Efficient BLoC state updates
- Minimal widget rebuilds
- Stream subscription management

### Image Handling
- Cached network images
- Lazy loading for feeds
- Placeholder and fade-in animations

### Data Caching
- Repository-level caching
- Offline data availability
- Smart cache invalidation

## Security

### API Key Management
- Environment-based configuration
- No hardcoded secrets in code
- Secure storage for tokens

### User Data
- Encrypted local storage
- Secure authentication flow
- Privacy-compliant data handling

## Scalability

### Modular Architecture
- Feature-based organization
- Loose coupling between layers
- Easy addition of new features

### State Synchronization
- Cross-tab consistency
- Real-time updates
- Conflict resolution

### Testing Scalability
- Property-based testing for edge cases
- Automated test generation
- Comprehensive coverage metrics

## Future Enhancements

### Planned Improvements
- Real Serverpod backend integration
- Advanced AI features
- Enhanced community features
- Performance optimizations

### Architecture Evolution
- Microservice backend architecture
- Advanced caching strategies
- Real-time synchronization
- Enhanced testing coverage

This architecture provides a solid foundation for the LetsCook app while maintaining flexibility for future enhancements and scalability requirements.