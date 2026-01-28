/// Environment configuration for LetsCook app
library;
/// 
/// This file manages API keys and environment-specific configurations.
/// In production, these should be loaded from secure environment variables.

class Environment {
  // Private constructor to prevent instantiation
  Environment._();
  
  /// Gemini AI API Key
  /// TODO: Load from environment variables in production
  static const String geminiApiKey = 'AIzaSyAJ5gutrLdVKNuL3IWxmGsRT7Wvhmav-t4';
  
  /// YouTube Data API Key
  /// TODO: Load from environment variables in production
  static const String youtubeApiKey = 'your-youtube-api-key-here';
  
  /// RevenueCat API Key
  /// TODO: Load from environment variables in production
  static const String revenueCatApiKey = 'your-revenuecat-api-key-here';
  
  /// Serverpod Backend URL
  /// TODO: Update with actual backend URL
  static const String serverpodUrl = 'http://localhost:8080';
  
  /// Development mode flag
  static const bool isDevelopment = true;
  
  /// Enable debug logging
  static const bool enableDebugLogging = true;
  
  /// Default user ID for development (when not authenticated)
  static const String defaultUserId = 'dev_user_123';
}