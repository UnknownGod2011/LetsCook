import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import '../../services/revenuecat_service.dart';
import 'subscription_event.dart';
import 'subscription_state.dart';

class SubscriptionBloc extends Bloc<SubscriptionEvent, SubscriptionState> {
  final RevenueCatService _revenueCatService;
  // StreamSubscription<CustomerInfo>? _customerInfoSubscription;

  SubscriptionBloc({
    RevenueCatService? revenueCatService,
  })  : _revenueCatService = revenueCatService ?? RevenueCatService.instance,
        super(const SubscriptionInitial()) {
    
    on<SubscriptionInitialize>(_onInitialize);
    on<SubscriptionCheckStatus>(_onCheckStatus);
    on<SubscriptionLoadOfferings>(_onLoadOfferings);
    on<SubscriptionPurchasePackage>(_onPurchasePackage);
    on<SubscriptionRestorePurchases>(_onRestorePurchases);
    on<SubscriptionPresentPaywall>(_onPresentPaywall);
    on<SubscriptionPresentCustomerCenter>(_onPresentCustomerCenter);
    on<SubscriptionSetUserId>(_onSetUserId);
    on<SubscriptionLogOut>(_onLogOut);
    on<SubscriptionCustomerInfoUpdated>(_onCustomerInfoUpdated);
  }

  Future<void> _onInitialize(
    SubscriptionInitialize event,
    Emitter<SubscriptionState> emit,
  ) async {
    try {
      emit(const SubscriptionLoading());
      
      await _revenueCatService.initialize();
      
      // Load initial data normally
      final hasProEntitlement = await _revenueCatService.hasProEntitlement();
      CustomerInfo? customerInfo;
      try {
        customerInfo = await _revenueCatService.getCustomerInfo();
      } catch (e) {
        // Customer info might not exist for free users
        customerInfo = null;
      }
      final offerings = await _revenueCatService.getOfferings();
      final subscriptionStatus = await _revenueCatService.getSubscriptionStatus();
      final canMakePayments = await _revenueCatService.canMakePayments();

      emit(SubscriptionLoaded(
        hasProEntitlement: hasProEntitlement,
        customerInfo: customerInfo,
        offerings: offerings,
        subscriptionStatus: subscriptionStatus,
        canMakePayments: canMakePayments,
      ));
    } catch (e) {
      emit(SubscriptionError(message: 'Failed to initialize RevenueCat: $e'));
    }
  }

  Future<void> _onCheckStatus(
    SubscriptionCheckStatus event,
    Emitter<SubscriptionState> emit,
  ) async {
    try {
      // Force refresh subscription status
      final hasProEntitlement = await _revenueCatService.refreshSubscriptionStatus();
      
      CustomerInfo? customerInfo;
      try {
        customerInfo = await _revenueCatService.getCustomerInfo();
      } catch (e) {
        // Customer info might not exist for free users
        customerInfo = null;
      }
      final subscriptionStatus = await _revenueCatService.getSubscriptionStatus();

      if (state is SubscriptionLoaded) {
        final currentState = state as SubscriptionLoaded;
        emit(currentState.copyWith(
          hasProEntitlement: hasProEntitlement,
          customerInfo: customerInfo,
          subscriptionStatus: subscriptionStatus,
        ));
      } else {
        final offerings = await _revenueCatService.getOfferings();
        final canMakePayments = await _revenueCatService.canMakePayments();
        
        emit(SubscriptionLoaded(
          hasProEntitlement: hasProEntitlement,
          customerInfo: customerInfo,
          offerings: offerings,
          subscriptionStatus: subscriptionStatus,
          canMakePayments: canMakePayments,
        ));
      }
    } catch (e) {
      emit(SubscriptionError(message: 'Failed to check subscription status: $e'));
    }
  }

  Future<void> _onLoadOfferings(
    SubscriptionLoadOfferings event,
    Emitter<SubscriptionState> emit,
  ) async {
    try {
      final offerings = await _revenueCatService.getOfferings();
      
      if (state is SubscriptionLoaded) {
        final currentState = state as SubscriptionLoaded;
        emit(currentState.copyWith(offerings: offerings));
      } else {
        // If not loaded yet, load everything
        add(const SubscriptionCheckStatus());
      }
    } catch (e) {
      emit(SubscriptionError(message: 'Failed to load offerings: $e'));
    }
  }

  Future<void> _onPurchasePackage(
    SubscriptionPurchasePackage event,
    Emitter<SubscriptionState> emit,
  ) async {
    try {
      emit(SubscriptionPurchasing(package: event.package));
      
      final result = await _revenueCatService.purchasePackage(event.package);
      
      if (result.success) {
        emit(SubscriptionPurchaseSuccess(
          customerInfo: result.customerInfo!,
          hasProEntitlement: result.hasProEntitlement,
        ));
        
        // Refresh the loaded state
        add(const SubscriptionCheckStatus());
      } else {
        emit(SubscriptionError(message: result.errorMessage ?? 'Purchase failed'));
      }
    } catch (e) {
      emit(SubscriptionError(message: 'Purchase error: $e'));
    }
  }

  Future<void> _onRestorePurchases(
    SubscriptionRestorePurchases event,
    Emitter<SubscriptionState> emit,
  ) async {
    try {
      emit(const SubscriptionRestoring());
      
      final result = await _revenueCatService.restorePurchases();
      
      if (result.success) {
        emit(SubscriptionRestoreSuccess(
          customerInfo: result.customerInfo!,
          hasProEntitlement: result.hasProEntitlement,
        ));
        
        // Refresh the loaded state
        add(const SubscriptionCheckStatus());
      } else {
        emit(SubscriptionError(message: result.errorMessage ?? 'Restore failed'));
      }
    } catch (e) {
      emit(SubscriptionError(message: 'Restore error: $e'));
    }
  }

  Future<void> _onPresentPaywall(
    SubscriptionPresentPaywall event,
    Emitter<SubscriptionState> emit,
  ) async {
    try {
      if (event.offeringIdentifier != null) {
        await _revenueCatService.presentPaywallForOffering(event.offeringIdentifier!);
      } else {
        await _revenueCatService.presentPaywall();
      }
      
      emit(SubscriptionPaywallPresented(offeringIdentifier: event.offeringIdentifier));
      
      // Check status after paywall is dismissed
      add(const SubscriptionCheckStatus());
    } catch (e) {
      emit(SubscriptionError(message: 'Failed to present paywall: $e'));
    }
  }

  Future<void> _onPresentCustomerCenter(
    SubscriptionPresentCustomerCenter event,
    Emitter<SubscriptionState> emit,
  ) async {
    try {
      await _revenueCatService.presentCustomerCenter();
      emit(const SubscriptionCustomerCenterPresented());
    } catch (e) {
      emit(SubscriptionError(message: 'Failed to present customer center: $e'));
    }
  }

  Future<void> _onSetUserId(
    SubscriptionSetUserId event,
    Emitter<SubscriptionState> emit,
  ) async {
    try {
      await _revenueCatService.setUserId(event.userId);
      final customerInfo = await _revenueCatService.getCustomerInfo();
      
      emit(SubscriptionUserUpdated(
        userId: event.userId,
        customerInfo: customerInfo,
      ));
      
      // Refresh the loaded state
      add(const SubscriptionCheckStatus());
    } catch (e) {
      emit(SubscriptionError(message: 'Failed to set user ID: $e'));
    }
  }

  Future<void> _onLogOut(
    SubscriptionLogOut event,
    Emitter<SubscriptionState> emit,
  ) async {
    try {
      await _revenueCatService.logOut();
      
      // Reset to initial state after logout
      add(const SubscriptionCheckStatus());
    } catch (e) {
      emit(SubscriptionError(message: 'Failed to log out: $e'));
    }
  }

  Future<void> _onCustomerInfoUpdated(
    SubscriptionCustomerInfoUpdated event,
    Emitter<SubscriptionState> emit,
  ) async {
    try {
      final hasProEntitlement = event.customerInfo.entitlements.active.containsKey('LetsCook Pro');
      final subscriptionStatus = await _revenueCatService.getSubscriptionStatus();

      if (state is SubscriptionLoaded) {
        final currentState = state as SubscriptionLoaded;
        emit(currentState.copyWith(
          hasProEntitlement: hasProEntitlement,
          customerInfo: event.customerInfo,
          subscriptionStatus: subscriptionStatus,
        ));
      }
    } catch (e) {
      // Log error for debugging
      // print('Error handling customer info update: $e');
    }
  }
}