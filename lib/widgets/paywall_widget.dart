import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import '../core/blocs/subscription/subscription_bloc.dart';
import '../core/blocs/subscription/subscription_event.dart';
import '../core/blocs/subscription/subscription_state.dart';

class PaywallWidget extends StatelessWidget {
  final VoidCallback? onDismiss;
  final String? offeringIdentifier;

  const PaywallWidget({
    super.key,
    this.onDismiss,
    this.offeringIdentifier,
  });

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SubscriptionBloc, SubscriptionState>(
      listener: (context, state) {
        if (state is SubscriptionPurchaseSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: Colors.green,
            ),
          );
          // Return success to parent
          Navigator.pop(context, true);
        } else if (state is SubscriptionError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: Colors.red,
            ),
          );
        }
      },
      builder: (context, state) {
        if (state is SubscriptionLoading || state is SubscriptionPurchasing) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        if (state is SubscriptionLoaded && state.offerings?.current != null) {
          return _buildCustomPaywall(context, state);
        }

        return Scaffold(
          appBar: AppBar(
            title: const Text('Upgrade to Pro'),
            leading: IconButton(
              icon: const Icon(Icons.close),
              onPressed: () => Navigator.pop(context, false),
            ),
          ),
          body: const Center(
            child: Text('No offerings available'),
          ),
        );
      },
    );
  }

  Widget _buildCustomPaywall(BuildContext context, SubscriptionLoaded state) {
    final offering = state.offerings!.current!;
    final packages = offering.availablePackages;

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.pop(context, false),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Header
            const Icon(
              Icons.restaurant_menu,
              size: 80,
              color: Colors.orange,
            ),
            const SizedBox(height: 16),
            Text(
              'Upgrade to LetsCook Pro',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              'Unlock unlimited AI recipe generation and premium features',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: Colors.grey[600],
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),

            // Features
            _buildFeaturesList(context),
            const SizedBox(height: 32),

            // Packages
            ...packages.map((package) => _buildPackageCard(context, package)),
            const SizedBox(height: 24),

            // Restore button
            TextButton(
              onPressed: () {
                context.read<SubscriptionBloc>().add(const SubscriptionRestorePurchases());
              },
              child: const Text('Restore Purchases'),
            ),
            const SizedBox(height: 16),

            // Terms and privacy
            Text(
              'By purchasing, you agree to our Terms of Service and Privacy Policy',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Colors.grey[500],
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeaturesList(BuildContext context) {
    final features = [
      'Unlimited AI recipe generation',
      'Generate recipes from images',
      'Extract recipes from YouTube videos',
      'Advanced search and filters',
      'Save unlimited recipes',
      'Priority customer support',
    ];

    return Column(
      children: features.map((feature) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          children: [
            const Icon(
              Icons.check_circle,
              color: Colors.green,
              size: 20,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                feature,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
          ],
        ),
      )).toList(),
    );
  }

  Widget _buildPackageCard(BuildContext context, Package package) {
    final product = package.storeProduct;
    final isPopular = package.packageType == PackageType.annual;
    
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        border: Border.all(
          color: isPopular ? Colors.orange : Colors.grey[300]!,
          width: isPopular ? 2 : 1,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Stack(
        children: [
          if (isPopular)
            Positioned(
              top: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: const BoxDecoration(
                  color: Colors.orange,
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(12),
                    bottomLeft: Radius.circular(12),
                  ),
                ),
                child: const Text(
                  'POPULAR',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _getPackageTitle(package.packageType),
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          if (package.packageType == PackageType.annual)
                            Text(
                              'Save 50%',
                              style: TextStyle(
                                color: Colors.green[600],
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          product.priceString,
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        if (package.packageType != PackageType.lifetime)
                          Text(
                            _getPricePeriod(package.packageType),
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: Colors.grey[600],
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      context.read<SubscriptionBloc>().add(
                        SubscriptionPurchasePackage(package: package),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isPopular ? Colors.orange : null,
                      foregroundColor: isPopular ? Colors.white : null,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text(
                      package.packageType == PackageType.lifetime
                          ? 'Buy Once'
                          : 'Start Free Trial',
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _getPackageTitle(PackageType packageType) {
    switch (packageType) {
      case PackageType.monthly:
        return 'Monthly';
      case PackageType.annual:
        return 'Annual';
      case PackageType.lifetime:
        return 'Lifetime';
      default:
        return 'Subscription';
    }
  }

  String _getPricePeriod(PackageType packageType) {
    switch (packageType) {
      case PackageType.monthly:
        return 'per month';
      case PackageType.annual:
        return 'per year';
      default:
        return '';
    }
  }
}