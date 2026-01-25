import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/blocs/user_interaction/user_interaction_bloc.dart';
import '../../core/blocs/user_interaction/user_interaction_event.dart';
import '../../core/blocs/user_interaction/user_interaction_state.dart';
import '../../core/blocs/subscription/subscription_bloc.dart';
import '../../core/blocs/subscription/subscription_state.dart';
import '../../core/blocs/authentication/authentication_bloc.dart';
import '../../core/blocs/authentication/authentication_event.dart';
import '../../core/blocs/authentication/authentication_state.dart';
import '../../core/models/user_interaction_model.dart';
import '../../data/dummy_data.dart';
import '../../widgets/community_post_card.dart';
import '../../widgets/paywall_widget.dart';
import '../recipe/recipe_detail_screen.dart';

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
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _onLike(String postId) {
    context.read<UserInteractionBloc>().add(
      UserInteractionToggleLike(
        targetId: postId,
        targetType: 'post',
      ),
    );
  }

  void _onSave(String postId) {
    context.read<UserInteractionBloc>().add(
      UserInteractionToggleSave(
        targetId: postId,
        targetType: 'post',
      ),
    );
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
      appBar: AppBar(
        title: const Text('My Profile'),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              // TODO: Navigate to settings screen
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Settings coming soon!'),
                ),
              );
            },
          ),
        ],
      ),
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
            // Profile Header
            _buildProfileHeader(),
            
            // Subscription Status
            _buildSubscriptionStatus(),
            
            // Stats
            _buildStats(),
            
            // Tabs
            TabBar(
              controller: _tabController,
              tabs: const [
                Tab(text: 'Saved'),
                Tab(text: 'Liked'),
                Tab(text: 'My Posts'),
              ],
            ),
            
            // Tab Content
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildSavedTab(),
                  _buildLikedTab(),
                  _buildMyPostsTab(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader() {
    return BlocBuilder<AuthenticationBloc, AuthenticationState>(
      builder: (context, authState) {
        String userName = 'User';
        String userEmail = '';
        
        if (authState is AuthenticationAuthenticated) {
          userName = authState.user.name;
          userEmail = authState.user.email;
        }
        
        return Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              CircleAvatar(
                radius: 50,
                backgroundColor: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                child: Icon(
                  Icons.person,
                  size: 50,
                  color: Theme.of(context).colorScheme.primary,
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
              const SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: _signOut,
                icon: const Icon(Icons.logout),
                label: const Text('Sign Out'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red[50],
                  foregroundColor: Colors.red[700],
                ),
              ).animate().fadeIn(delay: 400.ms),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSubscriptionStatus() {
    return BlocBuilder<SubscriptionBloc, SubscriptionState>(
      builder: (context, state) {
        if (state is SubscriptionLoaded) {
          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: state.hasProEntitlement ? Colors.green[50] : Colors.orange[50],
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: state.hasProEntitlement ? Colors.green[200]! : Colors.orange[200]!,
              ),
            ),
            child: Row(
              children: [
                Icon(
                  state.hasProEntitlement ? Icons.star : Icons.star_border,
                  color: state.hasProEntitlement ? Colors.green[700] : Colors.orange[700],
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        state.hasProEntitlement ? 'LetsCook Pro' : 'Free Plan',
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: state.hasProEntitlement ? Colors.green[700] : Colors.orange[700],
                        ),
                      ),
                      Text(
                        state.hasProEntitlement 
                            ? 'Unlimited AI recipes & premium features'
                            : 'Limited AI recipes per day',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                if (!state.hasProEntitlement)
                  TextButton(
                    onPressed: _showPaywall,
                    child: const Text('Upgrade'),
                  ),
              ],
            ),
          ).animate().fadeIn(delay: 500.ms);
        }
        return const SizedBox.shrink();
      },
    );
  }

  Widget _buildStats() {
    return BlocBuilder<UserInteractionBloc, UserInteractionState>(
      builder: (context, state) {
        int savedCount = 0;
        int likedCount = 0;
        int myPostsCount = 0;

        if (state is UserInteractionLoaded) {
          // Count saved and liked items from user history
          savedCount = state.userHistory.where((h) => h.type == InteractionType.save).length;
          likedCount = state.userHistory.where((h) => h.type == InteractionType.like).length;
          // For demo purposes, use a fixed number for posts
          myPostsCount = 3;
        }

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildStat(context, 'My Posts', myPostsCount.toString()),
              _buildStat(context, 'Saved', savedCount.toString()),
              _buildStat(context, 'Liked', likedCount.toString()),
            ],
          ),
        ).animate().fadeIn(delay: 600.ms);
      },
    );
  }

  Widget _buildStat(BuildContext context, String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: Theme.of(context).primaryColor,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }

  Widget _buildSavedTab() {
    return BlocBuilder<UserInteractionBloc, UserInteractionState>(
      builder: (context, state) {
        if (state is UserInteractionLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        // Get saved posts from dummy data (in real app, this would come from the repository)
        final savedPosts = DummyData.communityPosts.where((post) => post.isSaved).toList();

        if (savedPosts.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.bookmark_border,
                  size: 64,
                  color: Colors.grey[400],
                ),
                const SizedBox(height: 16),
                Text(
                  'No saved recipes yet',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                Text(
                  'Save recipes you love to find them here',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Colors.grey[600],
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: savedPosts.length,
          itemBuilder: (context, index) {
            final post = savedPosts[index];
            return CommunityPostCard(
              post: post,
              onLike: () => _onLike(post.id),
              onSave: () => _onSave(post.id),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => RecipeDetailScreen(recipe: post.recipe),
                  ),
                );
              },
            ).animate().fadeIn(delay: Duration(milliseconds: index * 100));
          },
        );
      },
    );
  }

  Widget _buildLikedTab() {
    return BlocBuilder<UserInteractionBloc, UserInteractionState>(
      builder: (context, state) {
        if (state is UserInteractionLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        // Get liked posts from dummy data (in real app, this would come from the repository)
        final likedPosts = DummyData.communityPosts.where((post) => post.isLiked).toList();

        if (likedPosts.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.favorite_border,
                  size: 64,
                  color: Colors.grey[400],
                ),
                const SizedBox(height: 16),
                Text(
                  'No liked posts yet',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                Text(
                  'Like posts to show your appreciation',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Colors.grey[600],
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: likedPosts.length,
          itemBuilder: (context, index) {
            final post = likedPosts[index];
            return CommunityPostCard(
              post: post,
              onLike: () => _onLike(post.id),
              onSave: () => _onSave(post.id),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => RecipeDetailScreen(recipe: post.recipe),
                  ),
                );
              },
            ).animate().fadeIn(delay: Duration(milliseconds: index * 100));
          },
        );
      },
    );
  }

  Widget _buildMyPostsTab() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.add_circle_outline,
            size: 64,
            color: Colors.grey[400],
          ),
          const SizedBox(height: 16),
          Text(
            'No posts yet',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Text(
            'Share your cooking creations with the community',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Colors.grey[600],
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: () {
              // TODO: Navigate to create post screen
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Create post feature coming soon!'),
                ),
              );
            },
            icon: const Icon(Icons.add),
            label: const Text('Create Post'),
          ),
        ],
      ),
    );
  }
}
