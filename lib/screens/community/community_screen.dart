import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
// Removed flutter_animate import for performance
import '../../core/blocs/user_interaction/user_interaction_bloc.dart';
import '../../core/blocs/user_interaction/user_interaction_event.dart';
import '../../core/blocs/user_interaction/user_interaction_state.dart';
import '../../core/models/user_interaction_model.dart';
import '../../core/config/performance_config.dart';
import '../../data/dummy_data.dart';
import '../../widgets/community_post_card.dart';
import '../../widgets/animated_header.dart';
import '../recipe/recipe_detail_screen.dart';
import 'create_recipe_post_screen.dart';

class CommunityScreen extends StatefulWidget {
  final Function(int)? onNavigateToTab;
  
  const CommunityScreen({super.key, this.onNavigateToTab});

  @override
  State<CommunityScreen> createState() => _CommunityScreenState();
}

class _CommunityScreenState extends State<CommunityScreen> {
  @override
  void initState() {
    super.initState();
    // Disabled batch loading for performance - interactions will load on demand
    // WidgetsBinding.instance.addPostFrameCallback((_) {
    //   final userInteractionBloc = context.read<UserInteractionBloc>();
    //   _loadCommunityInteractionSummariesInBatches(userInteractionBloc);
    // });
  }

  void _loadCommunityInteractionSummariesInBatches(UserInteractionBloc bloc) async {
    final batchSize = PerformanceConfig.adaptiveBatchSize;
    final posts = DummyData.communityPosts;
    
    for (int i = 0; i < posts.length; i += batchSize) {
      final batch = posts.skip(i).take(batchSize);
      for (final post in batch) {
        bloc.add(UserInteractionLoadSummary(targetId: post.id));
      }
      // Use adaptive delay based on performance mode
      if (i + batchSize < posts.length) {
        await Future.delayed(PerformanceConfig.adaptiveDelay);
      }
    }
  }

  void _handleShare(BuildContext context, String targetId, String targetType) {
    // Find the item to share
    String shareText = '';
    
    if (targetType == 'post') {
      final post = DummyData.communityPosts.firstWhere(
        (p) => p.id == targetId,
        orElse: () => DummyData.communityPosts.first,
      );
      shareText = 'Check out this amazing recipe: ${post.recipe.name}\n\n${post.recipe.description}\n\nShared from LetsCook App';
    } else if (targetType == 'recipe') {
      final recipe = DummyData.recipes.firstWhere(
        (r) => r.id == targetId,
        orElse: () => DummyData.recipes.first,
      );
      shareText = 'Check out this amazing recipe: ${recipe.name}\n\n${recipe.description}\n\nShared from LetsCook App';
    }

    // Show share options
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Share Recipe',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            ListTile(
              leading: const Icon(Icons.email),
              title: const Text('Email'),
              onTap: () {
                Navigator.pop(context);
                _shareViaEmail(shareText);
              },
            ),
            ListTile(
              leading: const Icon(Icons.copy),
              title: const Text('Copy to Clipboard'),
              onTap: () {
                Navigator.pop(context);
                _copyToClipboard(context, shareText);
              },
            ),
            ListTile(
              leading: const Icon(Icons.share),
              title: const Text('System Share'),
              onTap: () {
                Navigator.pop(context);
                _systemShare(shareText);
              },
            ),
          ],
        ),
      ),
    );
  }

  void _shareViaEmail(String text) {
    // For Windows, we'll show a dialog with the email content
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Email Share'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Copy this content to your email:'),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(4),
              ),
              child: SelectableText(text),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _copyToClipboard(context, text);
            },
            child: const Text('Copy'),
          ),
        ],
      ),
    );
  }

  void _copyToClipboard(BuildContext context, String text) {
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Recipe content copied to clipboard!'),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _systemShare(String text) {
    // For Windows, we'll show the content in a dialog
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Share Recipe'),
        content: SelectableText(text),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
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
          if (state is UserInteractionOperationSuccess) {
            String message = '';
            switch (state.type) {
              case InteractionType.like:
                message = 'Post liked!';
                break;
              case InteractionType.save:
                message = 'Post saved!';
                break;
              case InteractionType.share:
                message = 'Post shared!';
                break;
              case InteractionType.comment:
                message = 'Comment added!';
                break;
              default:
                message = 'Action completed!';
            }
            
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(message),
                duration: const Duration(seconds: 1),
              ),
            );
          } else if (state is UserInteractionShareRequested) {
            // Handle actual sharing
            _handleShare(context, state.targetId, state.targetType);
          } else if (state is UserInteractionError) {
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
            AnimatedHeader(
              title: 'Community',
              subtitle: 'Share and discover amazing recipes',
              icon: Icons.people,
              gradientColors: [
                Colors.green[400]!,
                Colors.green[600]!,
              ],
              trailing: Container(
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: IconButton(
                  icon: const Icon(Icons.add, color: Colors.white),
                  onPressed: () async {
                    final result = await Navigator.of(context).push<Map<String, dynamic>>(
                      MaterialPageRoute(
                        builder: (context) => const CreateRecipePostScreen(),
                      ),
                    );
                    
                    if (result != null && result['success'] == true) {
                      // Refresh the community feed after successful post creation
                      setState(() {
                        // This will trigger a rebuild and show the new post
                      });
                      
                      // Reload interaction summaries for all posts
                      final userInteractionBloc = context.read<UserInteractionBloc>();
                      for (final post in DummyData.communityPosts) {
                        userInteractionBloc.add(UserInteractionLoadSummary(targetId: post.id));
                      }
                      
                      // Show additional success message
                      if (result['refresh'] == true) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Your recipe is now live in the community! 🎉'),
                            backgroundColor: Colors.green,
                            duration: Duration(seconds: 2),
                          ),
                        );
                      }
                    }
                  },
                ),
              ),
            ),
            
            // Community Posts
            Expanded(
              child: RefreshIndicator(
                onRefresh: () async {
                  // Reload all community post interactions
                  final userInteractionBloc = context.read<UserInteractionBloc>();
                  for (final post in DummyData.communityPosts) {
                    userInteractionBloc.add(UserInteractionLoadSummary(targetId: post.id));
                  }
                },
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: DummyData.communityPosts.length,
                  itemBuilder: (context, index) {
                    final post = DummyData.communityPosts[index];
                    return BlocBuilder<UserInteractionBloc, UserInteractionState>(
                      builder: (context, state) {
                        // Get interaction summary for this post
                        bool isLiked = false;
                        bool isSaved = false;
                        int likes = post.likes;
                        
                        if (state is UserInteractionLoaded) {
                          final summary = state.getSummary(post.id);
                          if (summary != null) {
                            isLiked = summary.isLikedByUser;
                            isSaved = summary.isSavedByUser;
                            likes = summary.likes;
                          }
                        }
                        
                        return CommunityPostCard(
                          post: post,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => RecipeDetailScreen(recipe: post.recipe),
                              ),
                            );
                          },
                        ); // Removed animation for performance
                      },
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
