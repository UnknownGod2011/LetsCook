import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import '../../core/blocs/subscription/subscription_bloc.dart';
import '../../core/blocs/subscription/subscription_event.dart';
import '../../core/blocs/subscription/subscription_state.dart';
import '../../core/services/revenuecat_service.dart';

class SubscriptionScreen extends StatefulWidget {
  const SubscriptionScreen({super.key});

  @override
  State<SubscriptionScreen> createState() => _SubscriptionScreenState();
}

class _SubscriptionScreenState extends State<SubscriptionScreen> {
  @override
  void initState() {
    super.initState();
    context.read<SubscriptionBloc>().add(const SubscriptionLoadRequested());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('LetsCook Pro'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: BlocBuilder<SubscriptionBloc, SubscriptionState>(
        builder: (context, state) {
          if (state is SubscriptionLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          
          if (state is SubscriptionError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.error_outline,
                    size: 64,
                    color: Colors.red[400],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Something went wrong',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    state.message,
                    style: Theme.of(context).textTheme.bodyMedium,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () {
                      context.read<SubscriptionBloc>().add(const SubscriptionLoadRequested());
                    },
                    child: const Text('Try Again'),
                  ),
                ],
              ),
            );
          }
          
          if (state is SubscriptionLoaded) {
            return _buildSubscriptionContent(context, state);
          }
          
          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildSubscriptionContent(BuildContext context, SubscriptionLoaded state) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Current Status Card
          _buildStatusCard(context, state),
          const SizedBox(height: 24),
          
          // Features Section
          if (!state.isSubscribed) ...[
            _buildFeaturesSection(context),
            const SizedBox(height: 24),
            
            // Subscription Options
            if (state.offerings != null) ...[
              _buildSubscriptionOptions(context, state.offerings!),
              const SizedBox(height: 24),
            ],
          ],
          
          // Management Section
          _buildManagementSection(context, state),
        ],
      ),
    );
  }

  Widget _buildStatusCard(BuildContext context, SubscriptionLoaded state) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  state.isSubscribed ? Icons.star : Icons.star_border,
                  color: state.isSubscribed ? Colors.amber : Colors.grey,
                  size: 32,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        state.isSubscribed ? 'LetsCook Pro' : 'LetsCook Free',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        state.isSubscribed 
                          ? 'You have unlimited access to all features'
                          : 'Limited to ${RevenueCatService.freeUserAIGenerationsPerDay} AI recipes per day',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            
            if (state.isSubscribed && state.subscriptionStatus != null) ...[
              const SizedBox(height: 16),
              const Divider(),
              const SizedBox(height: 16),
              _buildSubscriptionDetails(context, state.subscriptionStatus!),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildSubscriptionDetails(BuildContext context, SubscriptionStatus status) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Subscription Details',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        
        if (status.productIdentifier != null) ...[
          _buildDetailRow(context, 'Plan', _formatProductName(status.productIdentifier!)),
        ],
        
        if (status.expirationDate != null) ...[
          _buildDetailRow(
            context, 
            status.willRenew ? 'Renews on' : 'Expires on',
            _formatDate(status.expirationDateTime),
          ),
        ] else if (status.isLifetime) ...[
          _buildDetailRow(context, 'Plan', 'Lifetime Access'),
        ],
        
        _buildDetailRow(
          context, 
          'Status', 
          status.isActive ? 'Active' : 'Inactive',
          valueColor: status.isActive ? Colors.green : Colors.red,
        ),
      ],
    );
  }

  Widget _buildDetailRow(BuildContext context, String label, String value, {Color? valueColor}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          Text(
            value,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w500,
              color: valueColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeaturesSection(BuildContext context) {
    final features = [
      {
        'icon': Icons.auto_awesome,
        'title': 'Unlimited AI Recipes',
        'description': 'Generate as many AI-powered recipes as you want',
      },
      {
        'icon': Icons.video_library,
        'title': 'YouTube Recipe Import',
        'description': 'Convert any cooking video into a step-by-step recipe',
      },
      {
        'icon': Icons.bookmark,
        'title': 'Advanced Bookmarking',
        'description': 'Organize your favorite recipes with custom collections',
      },
      {
        'icon': Icons.offline_bolt,
        'title': 'Offline Access',
        'description': 'Access your recipes even without internet connection',
      },
      {
        'icon': Icons.analytics,
        'title': 'Nutrition Insights',
        'description': 'Detailed nutritional analysis for all your recipes',
      },
      {
        'icon': Icons.support_agent,
        'title': 'Priority Support',
        'description': 'Get help faster with priority customer support',
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Pro Features',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        
        ...features.map((feature) => Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  feature['icon'] as IconData,
                  color: Theme.of(context).colorScheme.primary,
                  size: 24,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      feature['title'] as String,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      feature['description'] as String,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        )),
      ],
    );
  }

  Widget _buildSubscriptionOptions(BuildContext context, Offerings offerings) {
    if (offerings.current == null || offerings.current!.availablePackages.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Choose Your Plan',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        
        ...offerings.current!.availablePackages.map((package) => 
          _buildPackageCard(context, package)
        ),
      ],
    );
  }

  Widget _buildPackageCard(BuildContext context, Package package) {
    final isPopular = package.packageType == PackageType.annual;
    
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Stack(
        children: [
          Card(
            elevation: isPopular ? 4 : 1,
            child: InkWell(
              onTap: () => _purchasePackage(package),
              borderRadius: BorderRadius.circular(12),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          _formatPackageName(package),
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          package.storeProduct.priceString,
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _getPackageDescription(package),
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.grey[600],
                      ),
                    ),
                    if (_getPackageSavings(package) != null) ...[
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.green.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          _getPackageSavings(package)!,
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: Colors.green[700],
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
          
          if (isPopular)
            Positioned(
              top: 0,
              right: 16,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary,
                  borderRadius: const BorderRadius.vertical(bottom: Radius.circular(8)),
                ),
                child: Text(
                  'MOST POPULAR',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildManagementSection(BuildContext context, SubscriptionLoaded state) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Manage Subscription',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        
        ListTile(
          leading: const Icon(Icons.restore),
          title: const Text('Restore Purchases'),
          subtitle: const Text('Restore your previous purchases'),
          onTap: _restorePurchases,
        ),
        
        if (state.isSubscribed) ...[
          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text('Manage Subscription'),
            subtitle: const Text('Change or cancel your subscription'),
            onTap: _manageSubscription,
          ),
        ],
        
        ListTile(
          leading: const Icon(Icons.help_outline),
          title: const Text('Help & Support'),
          subtitle: const Text('Get help with your subscription'),
          onTap: _showSupport,
        ),
      ],
    );
  }

  void _purchasePackage(Package package) {
    context.read<SubscriptionBloc>().add(SubscriptionPurchaseRequested(package: package));
  }

  void _restorePurchases() {
    context.read<SubscriptionBloc>().add(const SubscriptionRestoreRequested());
  }

  void _manageSubscription() {
    // This would typically open the platform's subscription management
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Please manage your subscription through your device settings'),
      ),
    );
  }

  void _showSupport() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Help & Support'),
        content: const Text(
          'For subscription support, please contact us at:\n\nsupport@letscook.app\n\nWe typically respond within 24 hours.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  String _formatPackageName(Package package) {
    switch (package.packageType) {
      case PackageType.monthly:
        return 'Monthly';
      case PackageType.annual:
        return 'Annual';
      case PackageType.lifetime:
        return 'Lifetime';
      default:
        return package.storeProduct.title;
    }
  }

  String _getPackageDescription(Package package) {
    switch (package.packageType) {
      case PackageType.monthly:
        return 'Billed monthly, cancel anytime';
      case PackageType.annual:
        return 'Billed annually, cancel anytime';
      case PackageType.lifetime:
        return 'One-time payment, yours forever';
      default:
        return package.storeProduct.description;
    }
  }

  String? _getPackageSavings(Package package) {
    switch (package.packageType) {
      case PackageType.annual:
        return 'Save 40% vs monthly';
      case PackageType.lifetime:
        return 'Best value - no recurring fees';
      default:
        return null;
    }
  }

  String _formatProductName(String productId) {
    switch (productId) {
      case 'monthly':
        return 'Monthly Pro';
      case 'yearly':
        return 'Annual Pro';
      case 'lifetime':
        return 'Lifetime Pro';
      default:
        return productId;
    }
  }

  String _formatDate(DateTime? date) {
    if (date == null) return 'Unknown';
    return '${date.day}/${date.month}/${date.year}';
  }
}