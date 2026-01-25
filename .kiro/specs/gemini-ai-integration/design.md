# Design Document: Gemini AI Integration

## Overview

This design outlines the integration of Google's Gemini AI API into the LetsCook Flutter application to provide AI-powered recipe generation. The solution follows a secure backend-proxy architecture where the Flutter client communicates with a Node.js/Express backend server that handles Gemini API interactions, ensuring API key security and proper request management.

The integration supports multimodal inputs (text descriptions, images, YouTube videos) and generates structured recipe data that seamlessly integrates with the existing app architecture using the established BLoC pattern and clean architecture principles.

## Architecture

### High-Level Architecture

```mermaid
graph TB
    subgraph "Flutter Client"
        UI[AI Recipes Screen]
        BLOC[AI Recipe BLoC]
        REPO[AI Recipe Repository]
    end
    
    subgraph "Backend Server (Node.js/Express)"
        API[Express API Server]
        AUTH[Authentication Middleware]
        RATE[Rate Limiting]
        GEMINI[Gemini API Client]
        CACHE[Response Cache]
    end
    
    subgraph "External Services"
        GAPI[Google Gemini API]
        YT[YouTube API]
    end
    
    UI --> BLOC
    BLOC --> REPO
    REPO --> API
    API --> AUTH
    AUTH --> RATE
    RATE --> GEMINI
    GEMINI --> GAPI
    API --> CACHE
    GEMINI --> YT
```

### Security Architecture

The design implements a secure proxy pattern where:
- API keys are stored server-side in environment variables
- Flutter client never has direct access to Gemini API credentials
- All requests are authenticated and rate-limited
- User authentication is validated before processing AI requests

### Data Flow

1. **User Input**: User provides text description, image URL, or video URL through Flutter UI
2. **Request Processing**: Flutter client sends request to backend server with user authentication
3. **Validation**: Backend validates user authentication and applies rate limiting
4. **AI Processing**: Backend constructs optimized prompts and calls Gemini API
5. **Response Parsing**: Backend parses AI response into structured recipe format
6. **Caching**: Successful responses are cached for performance optimization
7. **Client Update**: Structured recipe data is returned to Flutter client and displayed

## Components and Interfaces

### Flutter Client Components

#### AIRecipeBloc
```dart
class AIRecipeBloc extends Bloc<AIRecipeEvent, AIRecipeState> {
  final GenerateRecipeFromText generateRecipeFromText;
  final GenerateRecipeFromImage generateRecipeFromImage;
  final GenerateRecipeFromVideo generateRecipeFromVideo;
  
  // Event handlers for different generation types
  Future<void> _onGenerateFromText(GenerateRecipeFromTextEvent event, Emitter<AIRecipeState> emit);
  Future<void> _onGenerateFromImage(GenerateRecipeFromImageEvent event, Emitter<AIRecipeState> emit);
  Future<void> _onGenerateFromVideo(GenerateRecipeFromVideoEvent event, Emitter<AIRecipeState> emit);
}
```

#### AIRecipeRepository Interface
```dart
abstract class AIRecipeRepository {
  Future<Either<Failure, Recipe>> generateRecipeFromText(String description, {
    List<String>? dietaryRestrictions,
    String? cuisine,
    int? servings,
    Duration? maxCookTime,
  });
  
  Future<Either<Failure, Recipe>> generateRecipeFromImage(String imageUrl, {
    String? additionalContext,
  });
  
  Future<Either<Failure, Recipe>> generateRecipeFromVideo(String videoUrl, {
    String? additionalContext,
  });
  
  Future<Either<Failure, List<Recipe>>> getCachedGeneratedRecipes();
}
```

### Backend Server Components

#### Express API Server Structure
```javascript
// Main server setup
const app = express();

// Security middleware
app.use(helmet());
app.use(cors(corsOptions));
app.use(rateLimit(rateLimitConfig));

// Authentication middleware
app.use('/api/ai', authenticateUser);

// AI recipe routes
app.post('/api/ai/generate/text', generateRecipeFromText);
app.post('/api/ai/generate/image', generateRecipeFromImage);
app.post('/api/ai/generate/video', generateRecipeFromVideo);
```

#### Gemini API Client
```javascript
class GeminiClient {
  constructor(apiKey) {
    this.client = new GoogleGenerativeAI(apiKey);
    this.model = this.client.getGenerativeModel({ model: "gemini-1.5-pro" });
  }
  
  async generateRecipeFromText(prompt, options = {}) {
    // Construct optimized prompt for text-based recipe generation
  }
  
  async generateRecipeFromImage(imageUrl, context = "") {
    // Process image and generate recipe
  }
  
  async generateRecipeFromVideo(videoUrl, context = "") {
    // Process video content and generate recipe
  }
}
```

#### Prompt Builder
```javascript
class PromptBuilder {
  static buildTextPrompt(description, options = {}) {
    return `Generate a complete recipe based on this description: "${description}"
    
    Requirements:
    - Include exact ingredient quantities with units
    - Provide step-by-step cooking instructions
    - Include prep time, cook time, and servings
    - Add nutritional information (calories, protein, carbs, fat)
    - Specify difficulty level (easy/medium/hard)
    - Include cuisine type and dietary tags
    ${options.dietaryRestrictions ? `- Must accommodate: ${options.dietaryRestrictions.join(', ')}` : ''}
    ${options.cuisine ? `- Cuisine style: ${options.cuisine}` : ''}
    ${options.servings ? `- Servings: ${options.servings}` : ''}
    
    Format the response as valid JSON matching this structure:
    {
      "title": "Recipe Name",
      "description": "Brief description",
      "ingredients": [{"name": "ingredient", "quantity": 1, "unit": "cup", "notes": "optional"}],
      "steps": [{"stepNumber": 1, "instruction": "step description", "duration": "PT10M"}],
      "nutrition": {"calories": 400, "protein": 20, "carbohydrates": 30, "fat": 15},
      "metadata": {"prepTime": "PT15M", "cookTime": "PT30M", "servings": 4, "difficulty": "medium", "cuisine": "Italian"}
    }`;
  }
  
  static buildImagePrompt(imageUrl, context) {
    return `Analyze this food image and create a complete recipe to recreate this dish.
    
    Image URL: ${imageUrl}
    Additional context: ${context}
    
    [Same formatting requirements as text prompt]`;
  }
  
  static buildVideoPrompt(videoUrl, context) {
    return `Analyze this cooking video and extract a complete recipe with all steps and ingredients.
    
    Video URL: ${videoUrl}
    Additional context: ${context}
    
    [Same formatting requirements as text prompt]`;
  }
}
```

### Response Parser
```javascript
class ResponseParser {
  static parseRecipeResponse(aiResponse) {
    try {
      const parsed = JSON.parse(aiResponse);
      return this.validateAndTransformRecipe(parsed);
    } catch (error) {
      throw new Error('Invalid AI response format');
    }
  }
  
  static validateAndTransformRecipe(recipeData) {
    // Validate required fields
    const required = ['title', 'ingredients', 'steps', 'nutrition', 'metadata'];
    for (const field of required) {
      if (!recipeData[field]) {
        throw new Error(`Missing required field: ${field}`);
      }
    }
    
    // Transform to match Recipe entity structure
    return {
      id: generateUniqueId(),
      title: recipeData.title,
      description: recipeData.description || '',
      imageUrl: null,
      videoUrl: null,
      ingredients: recipeData.ingredients.map(this.transformIngredient),
      steps: recipeData.steps.map(this.transformStep),
      nutrition: this.transformNutrition(recipeData.nutrition),
      metadata: this.transformMetadata(recipeData.metadata),
      publisherId: 'ai-generated',
      source: 'aiGenerated',
      createdAt: new Date().toISOString(),
      updatedAt: new Date().toISOString(),
      isSaved: false,
      likesCount: 0,
      commentsCount: 0,
      savesCount: 0
    };
  }
}
```

## Data Models

### AI Recipe Request Models

#### Text Generation Request
```dart
class AITextRecipeRequest {
  final String description;
  final List<String>? dietaryRestrictions;
  final String? cuisine;
  final int? servings;
  final Duration? maxCookTime;
  
  const AITextRecipeRequest({
    required this.description,
    this.dietaryRestrictions,
    this.cuisine,
    this.servings,
    this.maxCookTime,
  });
}
```

#### Image Generation Request
```dart
class AIImageRecipeRequest {
  final String imageUrl;
  final String? additionalContext;
  
  const AIImageRecipeRequest({
    required this.imageUrl,
    this.additionalContext,
  });
}
```

#### Video Generation Request
```dart
class AIVideoRecipeRequest {
  final String videoUrl;
  final String? additionalContext;
  
  const AIVideoRecipeRequest({
    required this.videoUrl,
    this.additionalContext,
  });
}
```

### Backend API Models

#### API Request Format
```javascript
// POST /api/ai/generate/text
{
  "description": "High-protein vegan Indian dinner under 30 minutes",
  "dietaryRestrictions": ["vegan", "gluten-free"],
  "cuisine": "Indian",
  "servings": 4,
  "maxCookTime": "PT30M"
}

// POST /api/ai/generate/image
{
  "imageUrl": "https://example.com/food-image.jpg",
  "additionalContext": "Make it vegetarian"
}

// POST /api/ai/generate/video
{
  "videoUrl": "https://youtube.com/watch?v=example",
  "additionalContext": "Focus on the sauce preparation"
}
```

#### API Response Format
```javascript
{
  "success": true,
  "data": {
    // Complete Recipe object matching Flutter entity structure
    "id": "ai-generated-uuid",
    "title": "Spicy Chickpea Curry",
    "description": "A quick and nutritious vegan curry",
    "ingredients": [...],
    "steps": [...],
    "nutrition": {...},
    "metadata": {...},
    "source": "aiGenerated"
  },
  "generationTime": 1234,
  "cached": false
}
```

## Correctness Properties

*A property is a characteristic or behavior that should hold true across all valid executions of a system-essentially, a formal statement about what the system should do. Properties serve as the bridge between human-readable specifications and machine-verifiable correctness guarantees.*

Now I need to analyze the acceptance criteria to determine which ones can be tested as properties:

<function_calls>
<invoke name="prework">
<parameter name="featureName">gemini-ai-integration

### Property 1: Complete Recipe Generation
*For any* valid text description, image URL, or video URL input, the generated recipe should contain all required fields: title, ingredients with quantities and units, numbered cooking steps with timing, nutritional information, cooking times, difficulty level, and proper metadata.
**Validates: Requirements 1.1, 1.2, 4.3, 4.4**

### Property 2: Multimodal Input Support
*For any* supported input format (text descriptions, JPEG/PNG/WebP images, YouTube videos), the AI service should successfully process the input and generate a structured recipe response.
**Validates: Requirements 2.1, 2.2, 2.5**

### Property 3: Error Handling for Invalid Inputs
*For any* invalid or unprocessable input (broken URLs, unsupported formats, insufficient data), the system should return descriptive error messages rather than failing silently.
**Validates: Requirements 2.4, 4.5, 5.3**

### Property 4: Authentication and Security Enforcement
*For any* API request, the backend server should validate user authentication, apply rate limiting, and log usage before processing Gemini API calls.
**Validates: Requirements 3.2, 3.3, 3.5**

### Property 5: Response Parsing and Validation
*For any* Gemini API response, the response parser should validate required fields are present and convert the data into valid Recipe entity objects with proper error handling for malformed responses.
**Validates: Requirements 4.1, 4.2**

### Property 6: Performance and Caching Optimization
*For any* recipe generation request, the system should check cache before making API calls, implement request deduplication within short time windows, and cache successful responses for future use.
**Validates: Requirements 6.1, 6.4, 6.5**

### Property 7: Local Storage and Offline Support
*For any* successfully generated recipe, the Flutter client should store it locally for offline access and cache failed requests for retry when connectivity is restored.
**Validates: Requirements 6.3, 5.4**

### Property 8: AI Recipe Integration Consistency
*For any* AI-generated recipe, it should be marked with RecipeSource.aiGenerated, support all standard recipe actions (save, like, share), maintain consistent UI behavior, and use the same database schema as regular recipes.
**Validates: Requirements 7.1, 7.2, 7.4, 7.5**

### Property 9: Prompt Construction and Optimization
*For any* recipe generation request, the prompt builder should construct prompts with required structure specifications, include dietary restrictions and preferences when provided, sanitize user inputs, use appropriate templates for different input types, and ensure token limits are respected.
**Validates: Requirements 8.1, 8.2, 8.3, 8.4, 8.5**

### Property 10: Performance Timing Requirements
*For any* text-only recipe generation request, the AI service should complete processing within 30 seconds, and the Flutter client should show progress indicators for requests taking longer than 5 seconds.
**Validates: Requirements 6.2, 1.4**

### Property 11: Dietary Restriction Compliance
*For any* recipe generation request with specified dietary restrictions or cuisine preferences, the generated recipe should respect and incorporate those constraints in the ingredients and cooking methods.
**Validates: Requirements 1.5**

### Property 12: UI Display Consistency
*For any* successfully generated recipe, the Flutter client should be able to display it using the standard recipe format without errors or missing information.
**Validates: Requirements 1.3**

## Error Handling

### Error Categories and Responses

#### Client-Side Errors
- **Invalid Input Format**: Return structured error with input requirements
- **Network Connectivity**: Cache request for retry, show offline message
- **Authentication Failure**: Redirect to login, clear cached credentials

#### Server-Side Errors
- **Gemini API Unavailability**: Return user-friendly message with estimated recovery time
- **Rate Limit Exceeded**: Return error with retry-after timing
- **Quota Exceeded**: Inform user of temporary unavailability with alternatives

#### AI Processing Errors
- **Incomplete AI Response**: Request regeneration or return structured error
- **Invalid Recipe Format**: Parse what's available, request missing fields
- **Content Moderation**: Return appropriate error for inappropriate content

### Error Response Format
```javascript
{
  "success": false,
  "error": {
    "code": "RATE_LIMIT_EXCEEDED",
    "message": "Too many requests. Please try again in 60 seconds.",
    "details": {
      "retryAfter": 60,
      "requestsRemaining": 0,
      "resetTime": "2024-01-15T10:30:00Z"
    },
    "suggestions": [
      "Try again after the rate limit resets",
      "Consider upgrading to premium for higher limits"
    ]
  }
}
```

### Fallback Strategies
- **API Unavailable**: Suggest manual recipe creation or browse existing recipes
- **Quota Exceeded**: Offer cached similar recipes or community suggestions
- **Processing Timeout**: Provide partial results if available, offer to retry
- **Invalid Input**: Provide input examples and formatting guidelines

## Testing Strategy

### Dual Testing Approach

The testing strategy employs both unit tests and property-based tests to ensure comprehensive coverage:

**Unit Tests** focus on:
- Specific examples and edge cases
- Integration points between components
- Error conditions and boundary cases
- Mock API responses and error scenarios

**Property-Based Tests** focus on:
- Universal properties that hold for all inputs
- Comprehensive input coverage through randomization
- Validation of correctness properties across many scenarios

### Property-Based Testing Configuration

- **Testing Library**: Use `fast-check` for JavaScript backend and `test` package with custom generators for Flutter
- **Test Iterations**: Minimum 100 iterations per property test
- **Test Tagging**: Each property test references its design document property
- **Tag Format**: `Feature: gemini-ai-integration, Property {number}: {property_text}`

### Test Implementation Requirements

Each correctness property must be implemented by a single property-based test that:
- Generates random valid inputs within the property's domain
- Executes the system behavior being tested
- Validates the expected property holds true
- Reports specific counterexamples when properties fail

### Integration Testing

- **End-to-End Flows**: Test complete user journeys from input to recipe display
- **API Integration**: Test actual Gemini API integration with rate limiting
- **Error Scenarios**: Test network failures, API errors, and recovery
- **Performance Testing**: Validate response times and caching behavior

### Security Testing

- **Authentication Bypass**: Attempt to access AI endpoints without valid tokens
- **Input Injection**: Test prompt injection and malicious input handling
- **Rate Limit Validation**: Verify rate limiting prevents abuse
- **API Key Security**: Ensure API keys are never exposed in client responses