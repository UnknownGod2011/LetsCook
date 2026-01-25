import 'package:serverpod_client/serverpod_client.dart';
import 'package:letscook_server_client/letscook_server_client.dart';
import '../config/environment.dart';

class ServerpodClientService {
  static ServerpodClientService? _instance;
  static ServerpodClientService get instance => _instance ??= ServerpodClientService._();
  
  ServerpodClientService._();
  
  // Internal constructor for testing
  ServerpodClientService._internal();
  
  late Client _client;
  bool _isInitialized = false;
  
  Client get client {
    if (!_isInitialized) {
      throw StateError('ServerpodClientService not initialized. Call init() first.');
    }
    return _client;
  }
  
  Future<void> init() async {
    if (_isInitialized) return;
    
    try {
      _client = Client(
        'http://localhost:8080', // Serverpod server URL
        authenticationKeyManager: FlutterAuthenticationKeyManager(),
      );
      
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
    await _client.authenticationKeyManager?.put(token);
  }
  
  Future<void> clearAuthToken() async {
    await _client.authenticationKeyManager?.remove();
  }
  
  Future<String?> getAuthToken() async {
    return await _client.authenticationKeyManager?.get();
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