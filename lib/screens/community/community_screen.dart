import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/blocs/user_interaction/user_interaction_bloc.dart';
import '../../core/blocs/user_interaction/user_interaction_event.dart';
import '../../core/blocs/user_interaction/user_interaction_state.dart';
import '../../core/models/user_interaction_model.dart';
import '../../data/dummy_data.dart';
import '../../widgets/community_post_card.dart';
import '../recipe/recipe_detail_screen.dart';
import 'create_recipe_post_screen.dart';

class CommunityScreen extends StatefulWidget {
  const CommunityScreen({super.key});

  @override
  State<CommunityScreen> createState() => _CommunityScreenState();
}

class _CommunityScreenState extends State<CommunityScreen> {
  @override
  void initState() {
    super.initState();
    // Load user interaction summaries for all community posts
    final userInteractionBloc = context.read<UserInteractionBloc>();
    for (final post in DummyData.communityPosts) {
      userInteractionBloc.add(UserInteractionLoadSummary(targetId: post.id));
    }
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

  void _onShare(String postId) {
    context.read<UserInteractionBloc>().add(
      UserInteractionShare(
        targetId: postId,
        targetType: 'post',
      ),
    );
  }

  void _onComment(String postId, String comment) {
    context.read<UserInteractionBloc>().add(
      UserInteractionAddComment(
        targetId: postId,
        targetType: 'post',
        content: comment,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Community'),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () async {
              final result = await Navigator.of(context).push<bool>(
                MaterialPageRoute(
                  builder: (context) => const CreateRecipePostScreen(),
                ),
              );
              
              if (result == true) {
                // Refresh the community feed after successful post creation
                final userInteractionBloc = context.read<UserInteractionBloc>();
                for (final post in DummyData.communityPosts) {
                  userInteractionBloc.add(UserInteractionLoadSummary(targetId: post.id));
                }
              }
            },
          ),
        ],
      ),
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
          } else if (state is UserInteractionError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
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
                  bool isLiked = post.isLiked;
                  bool isSaved = post.isSaved;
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
                    post: post.copyWith(
                      isLiked: isLiked,
                      isSaved: isSaved,
                      likes: likes,
                    ),
                    onLike: () => _onLike(post.id),
                    onSave: () => _onSave(post.id),
                    onShare: () => _onShare(post.id),
                    onComment: (comment) => _onComment(post.id, comment),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => RecipeDetailScreen(recipe: post.recipe),
                        ),
                      );
                    },
                  ).animate().fadeIn(delay: Duration(milliseconds: index * 100)).slideY(begin: 0.1, end: 0);
                },
              );
            },
          ),
        ),
      ),
    );
  }
}
