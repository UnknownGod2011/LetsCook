import 'package:equatable/equatable.dart';
import 'package:purchases_flutter/purchases_flutter.dart';

abstract class SubscriptionEvent extends Equatable {
  const SubscriptionEvent();

  @override
  List<Object?> get props => [];
}

class SubscriptionInitialize extends SubscriptionEvent {
  const SubscriptionInitialize();
}

class SubscriptionCheckStatus extends SubscriptionEvent {
  const SubscriptionCheckStatus();
}

class SubscriptionLoadOfferings extends SubscriptionEvent {
  const SubscriptionLoadOfferings();
}

class SubscriptionPurchasePackage extends SubscriptionEvent {
  final Package package;

  const SubscriptionPurchasePackage({required this.package});

  @override
  List<Object?> get props => [package];
}

class SubscriptionRestorePurchases extends SubscriptionEvent {
  const SubscriptionRestorePurchases();
}

class SubscriptionPresentPaywall extends SubscriptionEvent {
  final String? offeringIdentifier;

  const SubscriptionPresentPaywall({this.offeringIdentifier});

  @override
  List<Object?> get props => [offeringIdentifier];
}

class SubscriptionPresentCustomerCenter extends SubscriptionEvent {
  const SubscriptionPresentCustomerCenter();
}

class SubscriptionSetUserId extends SubscriptionEvent {
  final String userId;

  const SubscriptionSetUserId({required this.userId});

  @override
  List<Object?> get props => [userId];
}

class SubscriptionLogOut extends SubscriptionEvent {
  const SubscriptionLogOut();
}

class SubscriptionCustomerInfoUpdated extends SubscriptionEvent {
  final CustomerInfo customerInfo;

  const SubscriptionCustomerInfoUpdated({required this.customerInfo});

  @override
  List<Object?> get props => [customerInfo];
}