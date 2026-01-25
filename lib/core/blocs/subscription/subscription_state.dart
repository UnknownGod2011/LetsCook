import 'package:equatable/equatable.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import '../../services/revenuecat_service.dart';

abstract class SubscriptionState extends Equatable {
  const SubscriptionState();

  @override
  List<Object?> get props => [];
}

class SubscriptionInitial extends SubscriptionState {
  const SubscriptionInitial();
}

class SubscriptionLoading extends SubscriptionState {
  const SubscriptionLoading();
}

class SubscriptionLoaded extends SubscriptionState {
  final bool hasProEntitlement;
  final CustomerInfo? customerInfo;
  final Offerings? offerings;
  final SubscriptionStatus subscriptionStatus;
  final bool canMakePayments;

  const SubscriptionLoaded({
    required this.hasProEntitlement,
    this.customerInfo,
    this.offerings,
    required this.subscriptionStatus,
    this.canMakePayments = true,
  });

  SubscriptionLoaded copyWith({
    bool? hasProEntitlement,
    CustomerInfo? customerInfo,
    Offerings? offerings,
    SubscriptionStatus? subscriptionStatus,
    bool? canMakePayments,
  }) {
    return SubscriptionLoaded(
      hasProEntitlement: hasProEntitlement ?? this.hasProEntitlement,
      customerInfo: customerInfo ?? this.customerInfo,
      offerings: offerings ?? this.offerings,
      subscriptionStatus: subscriptionStatus ?? this.subscriptionStatus,
      canMakePayments: canMakePayments ?? this.canMakePayments,
    );
  }

  bool get isPremiumUser => hasProEntitlement;
  bool get hasActiveSubscription => subscriptionStatus.isActive;
  bool get isLifetimeUser => subscriptionStatus.isLifetime;
  
  Package? get monthlyPackage {
    return offerings?.current?.availablePackages
        .where((package) => package.storeProduct.identifier == RevenueCatService.monthlyProductId)
        .firstOrNull;
  }
  
  Package? get yearlyPackage {
    return offerings?.current?.availablePackages
        .where((package) => package.storeProduct.identifier == RevenueCatService.yearlyProductId)
        .firstOrNull;
  }
  
  Package? get lifetimePackage {
    return offerings?.current?.availablePackages
        .where((package) => package.storeProduct.identifier == RevenueCatService.lifetimeProductId)
        .firstOrNull;
  }

  @override
  List<Object?> get props => [
        hasProEntitlement,
        customerInfo,
        offerings,
        subscriptionStatus,
        canMakePayments,
      ];
}

class SubscriptionPurchasing extends SubscriptionState {
  final Package package;

  const SubscriptionPurchasing({required this.package});

  @override
  List<Object?> get props => [package];
}

class SubscriptionPurchaseSuccess extends SubscriptionState {
  final CustomerInfo customerInfo;
  final bool hasProEntitlement;
  final String message;

  const SubscriptionPurchaseSuccess({
    required this.customerInfo,
    required this.hasProEntitlement,
    this.message = 'Purchase successful!',
  });

  @override
  List<Object?> get props => [customerInfo, hasProEntitlement, message];
}

class SubscriptionRestoring extends SubscriptionState {
  const SubscriptionRestoring();
}

class SubscriptionRestoreSuccess extends SubscriptionState {
  final CustomerInfo customerInfo;
  final bool hasProEntitlement;
  final String message;

  const SubscriptionRestoreSuccess({
    required this.customerInfo,
    required this.hasProEntitlement,
    this.message = 'Purchases restored successfully!',
  });

  @override
  List<Object?> get props => [customerInfo, hasProEntitlement, message];
}

class SubscriptionError extends SubscriptionState {
  final String message;
  final String? errorCode;

  const SubscriptionError({
    required this.message,
    this.errorCode,
  });

  @override
  List<Object?> get props => [message, errorCode];
}

class SubscriptionPaywallPresented extends SubscriptionState {
  final String? offeringIdentifier;

  const SubscriptionPaywallPresented({this.offeringIdentifier});

  @override
  List<Object?> get props => [offeringIdentifier];
}

class SubscriptionCustomerCenterPresented extends SubscriptionState {
  const SubscriptionCustomerCenterPresented();
}

class SubscriptionUserUpdated extends SubscriptionState {
  final String userId;
  final CustomerInfo customerInfo;

  const SubscriptionUserUpdated({
    required this.userId,
    required this.customerInfo,
  });

  @override
  List<Object?> get props => [userId, customerInfo];
}