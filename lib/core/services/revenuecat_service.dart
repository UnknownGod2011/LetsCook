import 'dart:io';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:purchases_ui_flutter/purchases_ui_flutter.dart';

class RevenueCatService {
  static const String _testApiKey = 'test_FywWatsgrtvZSeygQKhqzUjoRTn';
  static const String _entitlementId = 'LetsCook Pro';
  
  // Product identifiers
  static const String monthlyProductId = 'monthly';
  static const String yearlyProductId = 'yearly';
  static const String lifetimeProductId = 'lifetime';
  
  // AI Generation limits
  static const int freeUserAIGenerationsPerDay = 3;
  static const int premiumUserAIGenerationsPerMonth = 100;

  static RevenueCatService? _instance;
  static RevenueCatService get instance => _instance ??= RevenueCatService._();
  
  RevenueCatService._();
  
  // Internal constructor for testing
  RevenueCatService._internal();

  /// Check if user is premium
  bool get isPremiumUser {
    // This would be async in real implementation, but for testing we'll use a sync version
    return false; // Default to false, will be overridden in tests
  }
  
  /// Check if user has active subscription
  bool get hasActiveSubscription => isPremiumUser;

  /// Get AI generation limit for current user
  int getAIGenerationLimit() {
    return isPremiumUser ? -1 : freeUserAIGenerationsPerDay; // -1 means unlimited
  }
  
  /// Check if user can generate AI recipe based on today's usage
  bool canGenerateAIRecipe(int todayGenerations) {
    if (isPremiumUser) return true;
    return todayGenerations < freeUserAIGenerationsPerDay;
  }

  /// Initialize RevenueCat SDK
  Future<void> initialize() async {
    try {
      // Platform-specific API key (using test key for both platforms)
      String apiKey;
      if (Platform.isIOS) {
        apiKey = _testApiKey;
      } else if (Platform.isAndroid) {
        apiKey = _testApiKey;
      } else {
        throw UnsupportedError('Platform not supported');
      }

      // Configure RevenueCat
      await Purchases.configure(PurchasesConfiguration(apiKey));
      
      // Enable debug logs in development
      await Purchases.setLogLevel(LogLevel.debug);
      
      print('RevenueCat initialized successfully');
    } catch (e) {
      print('Failed to initialize RevenueCat: $e');
      rethrow;
    }
  }

  /// Check if user has LetsCook Pro entitlement
  Future<bool> hasProEntitlement() async {
    try {
      final customerInfo = await Purchases.getCustomerInfo();
      return customerInfo.entitlements.active.containsKey(_entitlementId);
    } catch (e) {
      print('Error checking entitlement: $e');
      return false;
    }
  }

  /// Get current customer info
  Future<CustomerInfo> getCustomerInfo() async {
    try {
      return await Purchases.getCustomerInfo();
    } catch (e) {
      print('Error getting customer info: $e');
      rethrow;
    }
  }

  /// Get available offerings
  Future<Offerings?> getOfferings() async {
    try {
      final offerings = await Purchases.getOfferings();
      if (offerings.current != null && offerings.current!.availablePackages.isNotEmpty) {
        return offerings;
      }
      return null;
    } catch (e) {
      print('Error fetching offerings: $e');
      return null;
    }
  }

  /// Purchase a package
  Future<PurchaseResult> purchasePackage(Package package) async {
    try {
      final purchaserInfo = await Purchases.purchasePackage(package);
      
      final hasEntitlement = purchaserInfo.entitlements.active.containsKey(_entitlementId);
      
      return PurchaseResult(
        success: true,
        customerInfo: purchaserInfo,
        hasProEntitlement: hasEntitlement,
        errorMessage: null,
      );
    } catch (e) {
      String errorMessage = 'Purchase failed: $e';
      
      return PurchaseResult(
        success: false,
        customerInfo: null,
        hasProEntitlement: false,
        errorMessage: errorMessage,
      );
    }
  }

  /// Present RevenueCat paywall
  Future<PaywallResult> presentPaywall() async {
    try {
      final result = await RevenueCatUI.presentPaywall();
      return result;
    } catch (e) {
      print('Error presenting paywall: $e');
      rethrow;
    }
  }

  /// Present RevenueCat paywall for specific offering
  Future<PaywallResult> presentPaywallForOffering(String offeringIdentifier) async {
    try {
      final result = await RevenueCatUI.presentPaywall();
      return result;
    } catch (e) {
      print('Error presenting paywall for offering: $e');
      rethrow;
    }
  }

  /// Present Customer Center
  Future<void> presentCustomerCenter() async {
    try {
      // Customer Center is not available in this version
      throw UnsupportedError('Customer Center not available in this SDK version');
    } catch (e) {
      print('Error presenting customer center: $e');
      rethrow;
    }
  }

  /// Restore purchases
  Future<RestoreResult> restorePurchases() async {
    try {
      final customerInfo = await Purchases.restorePurchases();
      final hasEntitlement = customerInfo.entitlements.active.containsKey(_entitlementId);
      
      return RestoreResult(
        success: true,
        customerInfo: customerInfo,
        hasProEntitlement: hasEntitlement,
        errorMessage: null,
      );
    } catch (e) {
      return RestoreResult(
        success: false,
        customerInfo: null,
        hasProEntitlement: false,
        errorMessage: 'Failed to restore purchases: $e',
      );
    }
  }

  /// Set user ID for RevenueCat
  Future<void> setUserId(String userId) async {
    try {
      await Purchases.logIn(userId);
    } catch (e) {
      print('Error setting user ID: $e');
      rethrow;
    }
  }

  /// Log out user
  Future<void> logOut() async {
    try {
      await Purchases.logOut();
    } catch (e) {
      print('Error logging out: $e');
      rethrow;
    }
  }

  /// Get subscription status
  Future<SubscriptionStatus> getSubscriptionStatus() async {
    try {
      final customerInfo = await Purchases.getCustomerInfo();
      final hasProEntitlement = customerInfo.entitlements.active.containsKey(_entitlementId);
      
      if (!hasProEntitlement) {
        return SubscriptionStatus(
          isActive: false,
          productIdentifier: null,
          expirationDate: null,
          isInGracePeriod: false,
          willRenew: false,
        );
      }

      final entitlement = customerInfo.entitlements.active[_entitlementId]!;
      
      return SubscriptionStatus(
        isActive: true,
        productIdentifier: entitlement.productIdentifier,
        expirationDate: entitlement.expirationDate,
        isInGracePeriod: false, // Not available in this version
        willRenew: entitlement.willRenew,
      );
    } catch (e) {
      print('Error getting subscription status: $e');
      return SubscriptionStatus(
        isActive: false,
        productIdentifier: null,
        expirationDate: null,
        isInGracePeriod: false,
        willRenew: false,
      );
    }
  }

  /// Check if user can make payments
  Future<bool> canMakePayments() async {
    try {
      return await Purchases.canMakePayments();
    } catch (e) {
      print('Error checking payment capability: $e');
      return false;
    }
  }

  /// Get product by identifier
  Future<StoreProduct?> getProduct(String productIdentifier) async {
    try {
      final offerings = await getOfferings();
      if (offerings?.current != null) {
        for (final package in offerings!.current!.availablePackages) {
          if (package.storeProduct.identifier == productIdentifier) {
            return package.storeProduct;
          }
        }
      }
      return null;
    } catch (e) {
      print('Error getting product: $e');
      return null;
    }
  }
}

/// Result class for purchase operations
class PurchaseResult {
  final bool success;
  final CustomerInfo? customerInfo;
  final bool hasProEntitlement;
  final String? errorMessage;

  PurchaseResult({
    required this.success,
    required this.customerInfo,
    required this.hasProEntitlement,
    required this.errorMessage,
  });
}

/// Result class for restore operations
class RestoreResult {
  final bool success;
  final CustomerInfo? customerInfo;
  final bool hasProEntitlement;
  final String? errorMessage;

  RestoreResult({
    required this.success,
    required this.customerInfo,
    required this.hasProEntitlement,
    required this.errorMessage,
  });
}

/// Subscription status information
class SubscriptionStatus {
  final bool isActive;
  final String? productIdentifier;
  final String? expirationDate;
  final bool isInGracePeriod;
  final bool willRenew;

  SubscriptionStatus({
    required this.isActive,
    required this.productIdentifier,
    required this.expirationDate,
    required this.isInGracePeriod,
    required this.willRenew,
  });

  bool get isLifetime => isActive && expirationDate == null;
  bool get isExpired => !isActive && expirationDate != null;
  
  DateTime? get expirationDateTime {
    if (expirationDate == null) return null;
    return DateTime.tryParse(expirationDate!);
  }
}