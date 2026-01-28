import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/blocs/subscription/subscription_bloc.dart';
import '../../core/blocs/subscription/subscription_event.dart';
import '../../core/blocs/subscription/subscription_state.dart';
import '../../core/services/revenuecat_service.dart';
import '../../widgets/paywall_widget.dart';

class SubscriptionScreen extends StatefulWidget {
  const SubscriptionScreen({super.key});

  @override
  State<SubscriptionScreen> createState() => _SubscriptionScreenState();
}

class _SubscriptionScreenState extends State<SubscriptionScreen> {
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    context.read<SubscriptionBloc>().add(SubscriptionCheckStatus());
  }

  Future<void> _purchaseSubscription(String productId) async {
    setState(() => _isLoading = true);
    
    try {
      // Get offerings from RevenueCat
      final offerings = await RevenueCatService.instance.getOfferings();
      
      if (offerings?.current != null) {
        // Find the package for the product
        final package = offerings!.current!.availablePackages.firstWhere(
          (p) => p.storeProduct.identifier == productId,
          orElse: () => offerings.current!.availablePackages.first,
        );
        
        // Show RevenueCat paywall widget
        final result = await showDialog<bool>(
          context: context,
          barrierDismissible: false,
          builder: (context) => PaywallWidget(
            onDismiss: () => Navigator.pop(context, false),
            offeringIdentifier: offerings.current!.identifier,
          ),
        );
        
        if (result == true) {
          // Purchase was successful, refresh subscription status
          context.read<SubscriptionBloc>().add(SubscriptionCheckStatus());
          
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Welcome to LetsCook Pro! 🎉'),
              backgroundColor: Colors.green,
            ),
          );
          
          Navigator.pop(context);
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('No subscription plans available'),
            backgroundColor: Colors.orange,
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error: $e'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _restorePurchases() async {
    setState(() => _isLoading = true);
    
    try {
      final result = await RevenueCatService.instance.restorePurchases();
      
      if (result.success && result.hasProEntitlement) {
        context.read<SubscriptionBloc>().add(SubscriptionCheckStatus());
        
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Purchases restored successfully!'),
            backgroundColor: Colors.green,
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('No purchases to restore'),
            backgroundColor: Colors.orange,
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error restoring purchases: $e'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('LetsCook Pro'),
        backgroundColor: Colors.amber,
        foregroundColor: Colors.black,
      ),
      body: BlocBuilder<SubscriptionBloc, SubscriptionState>(
        builder: (context, state) {
          final isPremium = state is SubscriptionLoaded && state.hasProEntitlement;
          
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Current Status
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: isPremium ? Colors.amber[50] : Colors.orange[50],
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isPremium ? Colors.amber[200]! : Colors.orange[200]!,
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        isPremium ? Icons.star : Icons.star_border,
                        color: isPremium ? Colors.amber[700] : Colors.orange[700],
                        size: 32,
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              isPremium ? 'Premium Plan' : 'Free Plan',
                              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: isPremium ? Colors.amber[700] : Colors.orange[700],
                              ),
                            ),
                            Text(
                              isPremium 
                                ? 'Enjoy unlimited AI recipe generations!'
                                : 'Upgrade to unlock unlimited AI recipes',
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                
                if (!isPremium) ...[
                  // Features
                  Text(
                    'LetsCook Pro Features',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildFeatureItem(
                    context,
                    Icons.auto_awesome,
                    '100 AI Generations per Month',
                    'Generate recipes with advanced AI technology',
                  ),
                  _buildFeatureItem(
                    context,
                    Icons.image,
                    'Image-to-Recipe Conversion',
                    'Upload food photos and get instant recipes',
                  ),
                  _buildFeatureItem(
                    context,
                    Icons.video_library,
                    'YouTube Recipe Extraction',
                    'Convert YouTube cooking videos to recipes',
                  ),
                  _buildFeatureItem(
                    context,
                    Icons.link,
                    'Social Media Integration',
                    'Extract recipes from Instagram, TikTok posts',
                  ),
                  _buildFeatureItem(
                    context,
                    Icons.bookmark,
                    'Unlimited Recipe Saves',
                    'Save and organize unlimited recipes',
                  ),
                  _buildFeatureItem(
                    context,
                    Icons.priority_high,
                    'Priority Generation',
                    'Faster AI recipe generation with priority queue',
                  ),
                  const SizedBox(height: 24),
                  
                  // Subscription Options
                  Text(
                    'Choose Your Plan',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  
                  // Monthly Plan
                  _buildPlanCard(
                    context,
                    'Monthly',
                    '\$4.99/month',
                    'Perfect for trying out Pro features',
                    false,
                    _isLoading ? null : () => _purchaseSubscription(RevenueCatService.monthlyProductId),
                  ),
                  
                  const SizedBox(height: 12),
                  
                  // Yearly Plan
                  _buildPlanCard(
                    context,
                    'Yearly',
                    '\$39.99/year',
                    'Save 33% with annual billing',
                    true,
                    _isLoading ? null : () => _purchaseSubscription(RevenueCatService.yearlyProductId),
                  ),
                  
                  const SizedBox(height: 12),
                  
                  // Lifetime Plan
                  _buildPlanCard(
                    context,
                    'Lifetime',
                    '\$99.99 once',
                    'Pay once, use forever',
                    false,
                    _isLoading ? null : () => _purchaseSubscription(RevenueCatService.lifetimeProductId),
                  ),
                  const SizedBox(height: 24),
                ],
                
                // Management Options
                Text(
                  'Account Management',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                
                _buildManagementItem(
                  context,
                  Icons.restore,
                  'Restore Purchases',
                  'Restore your previous purchases',
                  _isLoading ? null : _restorePurchases,
                ),
                
                _buildManagementItem(
                  context,
                  Icons.help_outline,
                  'Help & Support',
                  'Get help with your subscription',
                  () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Contact support at support@letscook.app'),
                      ),
                    );
                  },
                ),
                
                if (isPremium) ...[
                  _buildManagementItem(
                    context,
                    Icons.settings,
                    'Manage Subscription',
                    'Change or cancel your subscription',
                    () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Manage your subscription in the App Store or Google Play'),
                        ),
                      );
                    },
                  ),
                ],
                
                const SizedBox(height: 24),
                
                // Loading indicator
                if (_isLoading)
                  Center(
                    child: Column(
                      children: [
                        CircularProgressIndicator(),
                        SizedBox(height: 16),
                        Text('Processing...'),
                      ],
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildFeatureItem(BuildContext context, IconData icon, String title, String description) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Icon(icon, color: Theme.of(context).primaryColor),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  description,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlanCard(
    BuildContext context,
    String title,
    String price,
    String description,
    bool isRecommended,
    VoidCallback? onTap,
  ) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(
          color: isRecommended ? Theme.of(context).primaryColor : Colors.grey[300]!,
          width: isRecommended ? 2 : 1,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            title,
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          if (isRecommended) ...[
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(
                                color: Theme.of(context).primaryColor,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                'RECOMMENDED',
                                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        price,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).primaryColor,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        description,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios,
                  color: Colors.grey[400],
                  size: 16,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildManagementItem(
    BuildContext context,
    IconData icon,
    String title,
    String description,
    VoidCallback? onTap,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(8),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Icon(icon, color: Colors.grey[600]),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        description,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios,
                  color: Colors.grey[400],
                  size: 16,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}