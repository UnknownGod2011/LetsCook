import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/blocs/user_interaction/user_interaction_bloc.dart';
import '../../core/blocs/user_interaction/user_interaction_event.dart';
import '../../core/blocs/user_interaction/user_interaction_state.dart';
import '../../core/blocs/subscription/subscription_bloc.dart';
import '../../core/blocs/subscription/subscription_state.dart';
import '../../core/blocs/subscription/subscription_event.dart';
import '../../core/blocs/authentication/authentication_bloc.dart';
import '../../core/blocs/authentication/authentication_event.dart';
import '../../core/blocs/authentication/authentication_state.dart';
import '../../core/models/user_interaction_model.dart';
import '../../core/models/recipe_model.dart';
import '../../data/dummy_data.dart';
import '../../widgets/community_post_card.dart';
import '../../widgets/paywall_widget.dart';
import '../../widgets/recipe_card.dart';
import '../../widgets/animated_header.dart';
import '../recipe/recipe_detail_screen.dart';
import 'subscription_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> with TickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    
    // Load user interaction history
    context.read<UserInteractionBloc>().add(
      const UserInteractionLoadUserHistory(),
    );
    
    // Force refresh subscription status when profile loads
    context.read<SubscriptionBloc>().add(
      const SubscriptionCheckStatus(),
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _showPaywall() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const PaywallWidget(),
    );
  }

  void _signOut() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Sign Out'),
        content: const Text('Are you sure you want to sign out?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              context.read<AuthenticationBloc>().add(const AuthenticationLogoutRequested());
            },
            child: const Text('Sign Out'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocListener<UserInteractionBloc, UserInteractionState>(
        listener: (context, state) {
          if (state is UserInteractionError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        child: Column(
          children: [
            // Animated Header
            BlocBuilder<AuthenticationBloc, AuthenticationState>(
              builder: (context, authState) {
                String userName = 'User';
                
                if (authState is AuthenticationAuthenticated) {
                  userName = authState.user.name;
                }
                
                return AnimatedHeader(
                  title: 'My Profile',
                  subtitle: 'Welcome back, $userName!',
                  icon: Icons.person,
                  height: 100, // Slim header
                  gradientColors: [
                    Colors.purple[400]!,
                    Colors.purple[600]!,
                  ],
                );
              },
            ),
            
            // Profile Content
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    const SizedBox(height: 20),
                    
                    // Profile Avatar and Info
                    _buildProfileInfo(),
                    
                    const SizedBox(height: 20),
                    
                    // Subscription Status
                    _buildSubscriptionStatus(),
                    
                    const SizedBox(height: 20),
                    
                    // Profile Options
                    _buildProfileOptions(),
                    
                    const SizedBox(height: 20),
                    
                    // Recent Activity Section
                    _buildRecentActivity(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileInfo() {
    return BlocBuilder<AuthenticationBloc, AuthenticationState>(
      builder: (context, authState) {
        String userName = 'User';
        String userEmail = '';
        
        if (authState is AuthenticationAuthenticated) {
          userName = authState.user.name;
          userEmail = authState.user.email;
        }
        
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              CircleAvatar(
                radius: 50,
                backgroundColor: Colors.purple[100],
                child: Icon(
                  Icons.person,
                  size: 50,
                  color: Colors.purple[600],
                ),
              ).animate().scale(delay: 100.ms),
              const SizedBox(height: 16),
              Text(
                userName,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ).animate().fadeIn(delay: 200.ms),
              const SizedBox(height: 8),
              if (userEmail.isNotEmpty)
                Text(
                  userEmail,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Colors.grey[600],
                  ),
                ).animate().fadeIn(delay: 250.ms),
              const SizedBox(height: 4),
              Text(
                'Home Cook & Food Lover',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.grey[600],
                ),
              ).animate().fadeIn(delay: 300.ms),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSubscriptionStatus() {
    return BlocBuilder<SubscriptionBloc, SubscriptionState>(
      builder: (context, state) {
        bool hasProEntitlement = false;
        String subscriptionType = 'Free Plan';
        String subscriptionDescription = 'Limited AI recipes per day';
        
        if (state is SubscriptionLoaded) {
          hasProEntitlement = state.hasProEntitlement;
          if (hasProEntitlement) {
            // Determine subscription type based on product identifier
            if (state.customerInfo?.entitlements.active.isNotEmpty == true) {
              final activeEntitlement = state.customerInfo!.entitlements.active.values.first;
              final productId = activeEntitlement.productIdentifier;
              
              if (productId.contains('monthly')) {
                subscriptionType = 'LetsCook Pro Monthly';
                subscriptionDescription = 'Unlimited AI recipes & premium features';
              } else if (productId.contains('yearly')) {
                subscriptionType = 'LetsCook Pro Yearly';
                subscriptionDescription = 'Unlimited AI recipes & premium features';
              } else if (productId.contains('lifetime')) {
                subscriptionType = 'LetsCook Pro Lifetime';
                subscriptionDescription = 'Unlimited AI recipes & premium features forever';
              } else {
                subscriptionType = 'LetsCook Pro';
                subscriptionDescription = 'Unlimited AI recipes & premium features';
              }
            }
          }
        }
        
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 16),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: hasProEntitlement 
                  ? [Colors.amber[100]!, Colors.amber[50]!]
                  : [Colors.blue[100]!, Colors.blue[50]!],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: hasProEntitlement ? Colors.amber[200]! : Colors.blue[200]!,
            ),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: hasProEntitlement ? Colors.amber[200] : Colors.blue[200],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  hasProEntitlement ? Icons.star : Icons.star_border,
                  color: hasProEntitlement ? Colors.amber[800] : Colors.blue[800],
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      subscriptionType,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: hasProEntitlement ? Colors.amber[800] : Colors.blue[800],
                      ),
                    ),
                    Text(
                      subscriptionDescription,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const SubscriptionScreen()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: hasProEntitlement ? Colors.amber[600] : Colors.blue[600],
                  foregroundColor: Colors.white,
                ),
                child: Text(hasProEntitlement ? 'Manage' : 'Upgrade'),
              ),
            ],
          ),
        ).animate().fadeIn(delay: 400.ms);
      },
    );
  }

  Widget _buildProfileOptions() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          // Favorites Section - Show liked recipes
          BlocBuilder<UserInteractionBloc, UserInteractionState>(
            builder: (context, state) {
              List<String> likedRecipeIds = [];
              if (state is UserInteractionLoaded) {
                likedRecipeIds = state.userHistory
                    .where((h) => h.type == InteractionType.like)
                    .map((h) => h.targetId)
                    .toList();
              }
              
              return _buildProfileOption(
                icon: Icons.favorite,
                title: 'Favorites',
                subtitle: '${likedRecipeIds.length} liked recipes',
                color: Colors.red,
                onTap: () => _showFavorites(likedRecipeIds),
              ).animate(delay: 500.ms).slideX(begin: -0.3, end: 0).fadeIn();
            },
          ),
          
          // Saved Section - Show saved recipes
          BlocBuilder<UserInteractionBloc, UserInteractionState>(
            builder: (context, state) {
              List<String> savedRecipeIds = [];
              if (state is UserInteractionLoaded) {
                savedRecipeIds = state.userHistory
                    .where((h) => h.type == InteractionType.save)
                    .map((h) => h.targetId)
                    .toList();
              }
              
              return _buildProfileOption(
                icon: Icons.bookmark,
                title: 'Saved Recipes',
                subtitle: '${savedRecipeIds.length} saved recipes',
                color: Colors.blue,
                onTap: () => _showSavedRecipes(savedRecipeIds),
              ).animate(delay: 550.ms).slideX(begin: -0.3, end: 0).fadeIn();
            },
          ),
          
          _buildProfileOption(
            icon: Icons.collections_bookmark,
            title: 'Recipe Collections',
            subtitle: 'Organize your recipes',
            onTap: () => _showComingSoon('Recipe Collections'),
          ).animate(delay: 600.ms).slideX(begin: -0.3, end: 0).fadeIn(),
          
          _buildProfileOption(
            icon: Icons.notifications,
            title: 'Notifications',
            subtitle: 'Manage notifications',
            onTap: () => _showComingSoon('Notifications'),
          ).animate(delay: 650.ms).slideX(begin: -0.3, end: 0).fadeIn(),
          
          _buildProfileOption(
            icon: Icons.settings,
            title: 'Settings',
            subtitle: 'App preferences',
            onTap: () => _showComingSoon('Settings'),
          ).animate(delay: 700.ms).slideX(begin: -0.3, end: 0).fadeIn(),
          
          _buildProfileOption(
            icon: Icons.delete_outline,
            title: 'Clear All Data',
            subtitle: 'Delete all recipes and lists',
            color: Colors.red,
            onTap: () => _showClearDataDialog(),
          ).animate(delay: 750.ms).slideX(begin: -0.3, end: 0).fadeIn(),
          
          const SizedBox(height: 20),
          
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: _signOut,
              icon: const Icon(Icons.logout),
              label: const Text('Sign Out'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red[50],
                foregroundColor: Colors.red[700],
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
            ),
          ).animate(delay: 800.ms).fadeIn(),
        ],
      ),
    );
  }

  Widget _buildProfileOption({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    Color? color,
  }) {
    final optionColor = color ?? Colors.grey[600];
    
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: (color ?? Colors.grey[600])!.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: optionColor, size: 20),
        ),
        title: Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: optionColor,
          ),
        ),
        subtitle: Text(subtitle),
        trailing: Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey[400]),
        onTap: onTap,
      ),
    );
  }

  Widget _buildRecentActivity() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Recent Activity',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ).animate(delay: 800.ms).fadeIn(),
          const SizedBox(height: 16),
          
          // Recent activity items would go here
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.grey[50],
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey[200]!),
            ),
            child: Column(
              children: [
                Icon(Icons.history, size: 48, color: Colors.grey[400]),
                const SizedBox(height: 12),
                Text(
                  'No recent activity',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 4),
                Text(
                  'Your cooking activity will appear here',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Colors.grey[600],
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ).animate(delay: 850.ms).fadeIn(),
          
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  void _showFavorites(List<String> likedRecipeIds) {
    // Get liked recipes from dummy data
    final likedRecipes = DummyData.recipes.where((recipe) => 
        likedRecipeIds.contains(recipe.id)).toList();
    
    // Also check community posts for liked recipes
    final likedCommunityRecipes = DummyData.communityPosts
        .where((post) => likedRecipeIds.contains(post.id))
        .map((post) => post.recipe)
        .toList();
    
    final allLikedRecipes = [...likedRecipes, ...likedCommunityRecipes];
    
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => _RecipeListScreen(
          title: 'Favorites',
          recipes: allLikedRecipes,
          emptyMessage: 'No favorite recipes yet.\nLike some recipes to see them here!',
        ),
      ),
    );
  }

  void _showSavedRecipes(List<String> savedRecipeIds) {
    // Get saved recipes from dummy data
    final savedRecipes = DummyData.recipes.where((recipe) => 
        savedRecipeIds.contains(recipe.id)).toList();
    
    // Also check community posts for saved recipes
    final savedCommunityRecipes = DummyData.communityPosts
        .where((post) => savedRecipeIds.contains(post.id))
        .map((post) => post.recipe)
        .toList();
    
    final allSavedRecipes = [...savedRecipes, ...savedCommunityRecipes];
    
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => _RecipeListScreen(
          title: 'Saved Recipes',
          recipes: allSavedRecipes,
          emptyMessage: 'No saved recipes yet.\nSave some recipes to see them here!',
        ),
      ),
    );
  }

  void _showComingSoon(String feature) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$feature coming soon!'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _showClearDataDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear All Data'),
        content: const Text(
          'This will permanently delete all your saved recipes, lists, and preferences. This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Clear data feature coming soon!'),
                  backgroundColor: Colors.orange,
                ),
              );
            },
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Clear Data'),
          ),
        ],
      ),
    );
  }


}

class _RecipeListScreen extends StatelessWidget {
  final String title;
  final List<Recipe> recipes;
  final String emptyMessage;

  const _RecipeListScreen({
    required this.title,
    required this.recipes,
    required this.emptyMessage,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        elevation: 0,
      ),
      body: recipes.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    title == 'Favorites' ? Icons.favorite_border : Icons.bookmark_border,
                    size: 64,
                    color: Colors.grey[400],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    emptyMessage,
                    style: Theme.of(context).textTheme.bodyLarge,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: recipes.length,
              itemBuilder: (context, index) {
                final recipe = recipes[index];
                return RecipeCard(
                  recipe: recipe,
                  heroTagSuffix: title.toLowerCase(),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => RecipeDetailScreen(recipe: recipe),
                      ),
                    );
                  },
                ).animate().fadeIn(delay: Duration(milliseconds: index * 100));
              },
            ),
    );
  }
}
