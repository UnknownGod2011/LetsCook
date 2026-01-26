import 'dart:io';
import 'dart:typed_data';
import 'package:letscook/core/services/gemini_service.dart';
import 'package:letscook/core/services/revenuecat_service.dart';
import 'package:letscook/core/services/serverpod_client_service.dart';

void main() async {
  print('🧪 Testing LetsCook Services Integration...\n');
  
  // Test Gemini API
  await testGeminiService();
  
  // Test Serverpod Backend
  await testServerpodService();
  
  // Test RevenueCat
  await testRevenueCatService();
}

Future<void> testGeminiService() async {
  print('🤖 Testing Gemini AI Service...');
  print('=' * 50);
  
  try {
    final geminiService = GeminiService();
    
    // Test 1: Text-based recipe generation
    print('📝 Test 1: Text-based recipe generation');
    final textRecipe = await geminiService.generateRecipeFromText(
      prompt: 'A healthy quinoa salad with vegetables and lemon dressing',
      preferences: {
        'dietaryRestrictions': ['vegetarian'],
        'difficulty': 'easy',
        'maxDuration': 30,
      },
    );
    
    print('✅ Text recipe generated successfully!');
    print('   Recipe: ${textRecipe.name}');
    print('   Description: ${textRecipe.description}');
    print('   Ingredients: ${textRecipe.ingredients.length} items');
    print('   Steps: ${textRecipe.steps.length} steps');
    print('   Duration: ${textRecipe.durationMinutes} minutes');
    print('   Difficulty: ${textRecipe.difficulty.name}');
    print('');
    
    // Test 2: Image-based recipe generation (using a sample image)
    print('🖼️ Test 2: Image-based recipe generation');
    
    // Create a simple test image (1x1 pixel PNG)
    final testImageBytes = Uint8List.fromList([
      0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A, // PNG signature
      0x00, 0x00, 0x00, 0x0D, 0x49, 0x48, 0x44, 0x52, // IHDR chunk
      0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x01, // 1x1 dimensions
      0x08, 0x02, 0x00, 0x00, 0x00, 0x90, 0x77, 0x53,
      0xDE, 0x00, 0x00, 0x00, 0x0C, 0x49, 0x44, 0x41, // IDAT chunk
      0x54, 0x08, 0xD7, 0x63, 0xF8, 0x00, 0x00, 0x00,
      0x00, 0x01, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, // Image data
      0x49, 0x45, 0x4E, 0x44, 0xAE, 0x42, 0x60, 0x82  // IEND chunk
    ]);
    
    final imageRecipe = await geminiService.generateRecipeFromImage(
      imageBytes: testImageBytes,
      additionalPrompt: 'Make this a pasta dish',
      preferences: {
        'cuisine': 'Italian',
        'difficulty': 'medium',
      },
    );
    
    print('✅ Image recipe generated successfully!');
    print('   Recipe: ${imageRecipe.name}');
    print('   Description: ${imageRecipe.description}');
    print('   Ingredients: ${imageRecipe.ingredients.length} items');
    print('   Steps: ${imageRecipe.steps.length} steps');
    print('');
    
    // Test 3: YouTube-based recipe generation
    print('📺 Test 3: YouTube-based recipe generation');
    final youtubeRecipe = await geminiService.generateRecipeFromYoutube(
      captions: 'Today we are making a delicious chocolate cake. First, preheat your oven to 350 degrees. Mix flour, sugar, and cocoa powder in a bowl. Add eggs and milk. Bake for 30 minutes.',
      videoInfo: {
        'title': 'Easy Chocolate Cake Recipe',
        'channel': 'Cooking Channel',
        'duration': '10:30',
      },
      preferences: {
        'difficulty': 'easy',
      },
    );
    
    print('✅ YouTube recipe generated successfully!');
    print('   Recipe: ${youtubeRecipe.name}');
    print('   Description: ${youtubeRecipe.description}');
    print('   Ingredients: ${youtubeRecipe.ingredients.length} items');
    print('   Steps: ${youtubeRecipe.steps.length} steps');
    print('');
    
    print('🎉 All Gemini tests passed!\n');
    
  } catch (e) {
    print('❌ Gemini service error: $e');
    print('🔍 Error details: ${e.runtimeType}');
    if (e.toString().contains('API_KEY')) {
      print('💡 Suggestion: Check if API key is valid and has proper permissions');
    } else if (e.toString().contains('quota')) {
      print('💡 Suggestion: API quota may be exceeded');
    } else if (e.toString().contains('network')) {
      print('💡 Suggestion: Check internet connection');
    }
    print('');
  }
}

Future<void> testServerpodService() async {
  print('🖥️ Testing Serverpod Backend Service...');
  print('=' * 50);
  
  try {
    final serverpodService = ServerpodClientService();
    
    // Test 1: Initialize connection
    print('🔌 Test 1: Initialize Serverpod connection');
    await serverpodService.initialize();
    print('✅ Serverpod connection initialized successfully!');
    
    // Test 2: Check if server is reachable
    print('🏓 Test 2: Ping server');
    final isConnected = await serverpodService.isConnected();
    if (isConnected) {
      print('✅ Server is reachable and responding!');
    } else {
      print('⚠️ Server connection test failed');
    }
    
    // Test 3: Test authentication endpoint
    print('🔐 Test 3: Test authentication');
    try {
      // This will likely fail since we don't have real credentials, but it tests the endpoint
      await serverpodService.signIn('test@example.com', 'testpassword');
      print('✅ Authentication endpoint is working!');
    } catch (e) {
      if (e.toString().contains('Invalid credentials') || 
          e.toString().contains('User not found') ||
          e.toString().contains('401') ||
          e.toString().contains('403')) {
        print('✅ Authentication endpoint is working (expected auth failure)');
      } else {
        print('❌ Authentication endpoint error: $e');
      }
    }
    
    // Test 4: Test recipe endpoints
    print('🍳 Test 4: Test recipe endpoints');
    try {
      final recipes = await serverpodService.getRecipes();
      print('✅ Recipe endpoints working! Found ${recipes.length} recipes');
    } catch (e) {
      print('⚠️ Recipe endpoint error: $e');
    }
    
    print('🎉 Serverpod backend tests completed!\n');
    
  } catch (e) {
    print('❌ Serverpod service error: $e');
    print('🔍 Error details: ${e.runtimeType}');
    if (e.toString().contains('connection')) {
      print('💡 Suggestion: Check if Serverpod server is running');
      print('💡 Try running: cd letscook_server/letscook_server_server && dart bin/main.dart');
    } else if (e.toString().contains('port')) {
      print('💡 Suggestion: Check if server port is correct in configuration');
    }
    print('');
  }
}

Future<void> testRevenueCatService() async {
  print('💰 Testing RevenueCat Service...');
  print('=' * 50);
  
  try {
    final revenueCatService = RevenueCatService();
    
    // Test 1: Initialize RevenueCat
    print('🚀 Test 1: Initialize RevenueCat');
    await revenueCatService.initialize();
    print('✅ RevenueCat initialized successfully!');
    
    // Test 2: Check customer info
    print('👤 Test 2: Get customer info');
    final customerInfo = await revenueCatService.getCustomerInfo();
    print('✅ Customer info retrieved!');
    print('   User ID: ${customerInfo.originalAppUserId}');
    print('   Entitlements: ${customerInfo.entitlements.all.keys.join(', ')}');
    
    // Test 3: Get available offerings
    print('🛍️ Test 3: Get available offerings');
    final offerings = await revenueCatService.getOfferings();
    if (offerings.current != null) {
      print('✅ Offerings retrieved successfully!');
      print('   Current offering: ${offerings.current!.identifier}');
      print('   Available packages: ${offerings.current!.availablePackages.length}');
      
      for (final package in offerings.current!.availablePackages) {
        print('   - ${package.identifier}: ${package.storeProduct.priceString}');
      }
    } else {
      print('⚠️ No current offering available');
    }
    
    // Test 4: Check entitlements
    print('🎫 Test 4: Check Pro entitlement');
    final hasProEntitlement = await revenueCatService.hasProEntitlement();
    print('✅ Pro entitlement check: ${hasProEntitlement ? 'Active' : 'Not Active'}');
    
    // Test 5: Test restore purchases
    print('🔄 Test 5: Test restore purchases');
    try {
      final restoredInfo = await revenueCatService.restorePurchases();
      print('✅ Restore purchases completed!');
      print('   Restored entitlements: ${restoredInfo.entitlements.all.keys.join(', ')}');
    } catch (e) {
      print('⚠️ Restore purchases: $e (This is normal in test environment)');
    }
    
    print('🎉 RevenueCat tests completed!\n');
    
  } catch (e) {
    print('❌ RevenueCat service error: $e');
    print('🔍 Error details: ${e.runtimeType}');
    if (e.toString().contains('API key')) {
      print('💡 Suggestion: Check if RevenueCat API key is valid');
    } else if (e.toString().contains('network')) {
      print('💡 Suggestion: Check internet connection');
    } else if (e.toString().contains('platform')) {
      print('💡 Suggestion: RevenueCat may not be fully configured for this platform');
    }
    print('');
  }
}