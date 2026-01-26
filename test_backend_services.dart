import 'dart:io';
import 'dart:convert';

void main() async {
  print('🔍 Testing Backend Services...\n');
  
  // Test 1: Check Gemini API key validity
  await testGeminiAPIKey();
  
  // Test 2: Check Serverpod backend
  await testServerpodBackend();
  
  // Test 3: Check RevenueCat (basic connectivity)
  await testRevenueCatConnectivity();
}

Future<void> testGeminiAPIKey() async {
  print('🤖 Testing Gemini API Key...');
  print('=' * 40);
  
  const apiKey = 'AIzaSyAojIky0CJ0GtjYo7Ixt4rlZsK3Z4gKbrg';
  
  try {
    // Test with a simple HTTP request to check API key validity
    final client = HttpClient();
    final request = await client.getUrl(
      Uri.parse('https://generativelanguage.googleapis.com/v1beta/models?key=$apiKey')
    );
    
    final response = await request.close();
    final responseBody = await response.transform(utf8.decoder).join();
    
    print('Status Code: ${response.statusCode}');
    
    if (response.statusCode == 200) {
      print('✅ API Key is valid!');
      
      // Parse and show available models
      final data = jsonDecode(responseBody);
      if (data['models'] != null) {
        print('Available models:');
        for (final model in data['models']) {
          print('  - ${model['name']}');
        }
      }
    } else if (response.statusCode == 403) {
      print('❌ API Key is invalid or doesn\'t have permissions');
      print('Response: $responseBody');
    } else {
      print('⚠️ Unexpected response: ${response.statusCode}');
      print('Response: $responseBody');
    }
    
    client.close();
    
  } catch (e) {
    print('❌ Network error testing Gemini API: $e');
  }
  
  print('');
}

Future<void> testServerpodBackend() async {
  print('🖥️ Testing Serverpod Backend...');
  print('=' * 40);
  
  // Check if Serverpod server is running locally
  final serverUrls = [
    'http://localhost:8080',
    'http://localhost:8081',
    'http://127.0.0.1:8080',
    'http://127.0.0.1:8081',
  ];
  
  bool serverFound = false;
  
  for (final url in serverUrls) {
    try {
      print('Testing: $url');
      
      final client = HttpClient();
      client.connectionTimeout = const Duration(seconds: 3);
      
      final request = await client.getUrl(Uri.parse('$url/health'));
      final response = await request.close();
      
      print('  Status: ${response.statusCode}');
      
      if (response.statusCode == 200 || response.statusCode == 404) {
        print('✅ Server is running at $url');
        serverFound = true;
        
        // Try to get some basic info
        try {
          final infoRequest = await client.getUrl(Uri.parse('$url/'));
          final infoResponse = await infoRequest.close();
          final body = await infoResponse.transform(utf8.decoder).join();
          print('  Server response: ${body.length > 100 ? body.substring(0, 100) + '...' : body}');
        } catch (e) {
          print('  Could not get server info: $e');
        }
        
        break;
      }
      
      client.close();
      
    } catch (e) {
      print('  ❌ Not reachable: ${e.toString().split('\n').first}');
    }
  }
  
  if (!serverFound) {
    print('❌ No Serverpod server found running');
    print('💡 To start the server:');
    print('   cd letscook_server/letscook_server_server');
    print('   dart bin/main.dart');
  }
  
  print('');
}

Future<void> testRevenueCatConnectivity() async {
  print('💰 Testing RevenueCat Connectivity...');
  print('=' * 40);
  
  try {
    final client = HttpClient();
    client.connectionTimeout = const Duration(seconds: 5);
    
    // Test basic connectivity to RevenueCat API
    final request = await client.getUrl(
      Uri.parse('https://api.revenuecat.com/v1/subscribers/test')
    );
    request.headers.set('Authorization', 'Bearer test_FywWatsgrtvZSeygQKhqzUjoRTn');
    
    final response = await request.close();
    
    print('Status Code: ${response.statusCode}');
    
    if (response.statusCode == 401) {
      print('✅ RevenueCat API is reachable (expected 401 for test key)');
    } else if (response.statusCode == 200) {
      print('✅ RevenueCat API is working!');
    } else {
      print('⚠️ Unexpected response: ${response.statusCode}');
    }
    
    client.close();
    
  } catch (e) {
    print('❌ RevenueCat connectivity error: $e');
  }
  
  print('');
}