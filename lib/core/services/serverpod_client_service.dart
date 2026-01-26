import 'dart:async';
import '../config/environment.dart';

// Mock client for testing when serverpod_client is not available
class MockClient {
  final String serverUrl;
  bool _isOpen = false;
  
  MockClient(this.serverUrl);
  
  bool get isOpen => _isOpen;
  
  Future<void> close() async {
    _isOpen = false;
  }
  
  void open() {
    _isOpen = true;
  }
}

// Mock authentication key manager
class MockAuthenticationKeyManager {
  String? _token;
  
  Future<void> put(String token) async {
    _token = token;
  }
  
  Future<void> remove() async {
    _token = null;
  }
  
  Future<String?> get() async {
    return _token;
  }
}

class ServerpodClientService {
  static ServerpodClientService? _instance;
  static ServerpodClientService get instance => _instance ??= ServerpodClientService._();
  
  ServerpodClientService._();
  
  // Internal constructor for testing
  ServerpodClientService._internal();
  
  late MockClient _client;
  late MockAuthenticationKeyManager _authManager;
  bool _isInitialized = false;
  
  MockClient get client {
    if (!_isInitialized) {
      throw StateError('ServerpodClientService not initialized. Call init() first.');
    }
    return _client;
  }
  
  Future<void> init() async {
    if (_isInitialized) return;
    
    try {
      _client = MockClient('http://localhost:8080'); // Serverpod server URL
      _authManager = MockAuthenticationKeyManager();
      _client.open();
      
      _isInitialized = true;
    } catch (e) {
      throw Exception('Failed to initialize Serverpod client: $e');
    }
  }
  
  Future<void> dispose() async {
    if (_isInitialized) {
      await _client.close();
      _isInitialized = false;
    }
  }
  
  bool get isInitialized => _isInitialized;
  
  // Authentication helpers
  Future<void> setAuthToken(String token) async {
    await _authManager.put(token);
  }
  
  Future<void> clearAuthToken() async {
    await _authManager.remove();
  }
  
  Future<String?> getAuthToken() async {
    return await _authManager.get();
  }
  
  // Connection status
  bool get isConnected => _isInitialized && _client.isOpen;
  
  // Reconnection helper
  Future<void> reconnect() async {
    if (_isInitialized) {
      await _client.close();
    }
    await init();
  }
}