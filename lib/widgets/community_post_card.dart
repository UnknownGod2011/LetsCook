import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../core/models/community_model.dart';
import '../core/blocs/user_interaction/user_interaction_bloc.dart';
import '../core/blocs/user_interaction/user_interaction_event.dart';
import '../core/blocs/user_interaction/user_interaction_state.dart';
import '../screens/community/comments_screen.dart';
import 'recipe_card.dart';

class CommunityPostCard extends StatefulWidget {
  final CommunityPost post;
  final VoidCallback onTap;

  const CommunityPostCard({
    super.key,
    required this.post,
    required this.onTap,
  });

  @override
  State<CommunityPostCard> createState() => _CommunityPostCardState();
}

class _CommunityPostCardState extends State<CommunityPostCard> {
  final TextEditingController _commentController = TextEditingController();
  bool _showCommentInput = false;

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  void _toggleCommentInput() {
    setState(() {
      _showCommentInput = !_showCommentInput;
    });
  }

  void _submitComment() {
    if (_commentController.text.trim().isNotEmpty) {
      context.read<UserInteractionBloc>().add(
        UserInteractionAddComment(
          targetId: widget.post.id,
          targetType: 'post',
          content: _commentController.text.trim(),
        ),
      );
      _commentController.clear();
      setState(() {
        _showCommentInput = false;
      });
    }
  }

  void _onLike() {
    context.read<UserInteractionBloc>().add(
      UserInteractionToggleLike(
        targetId: widget.post.id,
        targetType: 'post',
      ),
    );
  }

  void _onSave() {
    context.read<UserInteractionBloc>().add(
      UserInteractionToggleSave(
        targetId: widget.post.id,
        targetType: 'post',
      ),
    );
  }

  void _onShare() {
    context.read<UserInteractionBloc>().add(
      UserInteractionShare(
        targetId: widget.post.id,
        targetType: 'post',
      ),
    );
  }

  void _onDonate() {
    _showDonationDialog();
  }

  void _showDonationDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: Row(
          children: [
            CircleAvatar(
              radius: 20,
              backgroundImage: widget.post.authorImageUrl != null 
                  ? NetworkImage(widget.post.authorImageUrl!) 
                  : null,
              child: widget.post.authorImageUrl == null 
                  ? const Icon(Icons.person, size: 20) 
                  : null,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Support ${widget.post.authorName}',
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    'Show appreciation for their recipe',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 16),
            Text(
              'Choose an amount to tip:',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildTipButton(context, '\$1', 1.0),
                _buildTipButton(context, '\$3', 3.0),
                _buildTipButton(context, '\$5', 5.0),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildTipButton(context, '\$10', 10.0),
                _buildTipButton(context, '\$20', 20.0),
                _buildTipButton(context, 'Custom', 0.0),
              ],
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
        ],
      ),
    );
  }

  Widget _buildTipButton(BuildContext context, String label, double amount) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: ElevatedButton(
          onPressed: () {
            Navigator.pop(context);
            if (amount > 0) {
              _processTip(amount);
            } else {
              _showCustomTipDialog();
            }
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Theme.of(context).primaryColor.withOpacity(0.1),
            foregroundColor: Theme.of(context).primaryColor,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
              side: BorderSide(color: Theme.of(context).primaryColor.withOpacity(0.3)),
            ),
          ),
          child: Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }

  void _showCustomTipDialog() {
    final TextEditingController customAmountController = TextEditingController();
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: const Text('Custom Tip Amount'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: customAmountController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Enter amount',
                prefixText: '\$ ',
                border: OutlineInputBorder(),
              ),
              autofocus: true,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final amount = double.tryParse(customAmountController.text);
              if (amount != null && amount > 0) {
                Navigator.pop(context);
                _processTip(amount);
              }
            },
            child: const Text('Send Tip'),
          ),
        ],
      ),
    );
  }

  void _processTip(double amount) {
    // Show success message
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle, color: Colors.white),
            const SizedBox(width: 8),
            Text('Sent \$${amount.toStringAsFixed(2)} tip to ${widget.post.authorName}!'),
          ],
        ),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );

    // Here you would integrate with payment processing
    // For now, we'll just show the success message
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UserInteractionBloc, UserInteractionState>(
      builder: (context, state) {
        // Get interaction summary for this post
        bool isLiked = false;
        bool isSaved = false;
        int likes = widget.post.likes;
        int comments = widget.post.commentsList.length; // Use actual comment count
        int shares = widget.post.shares;
        
        if (state is UserInteractionLoaded) {
          final summary = state.getSummary(widget.post.id);
          if (summary != null) {
            isLiked = summary.isLikedByUser;
            isSaved = summary.isSavedByUser;
            likes = summary.likes;
            // Keep using actual comment count from post data
            // comments = summary.comments; // Don't use this
            shares = summary.shares;
          }
        }

        return Card(
          margin: const EdgeInsets.only(bottom: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // User Header
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 20,
                      backgroundImage: widget.post.authorImageUrl != null 
                          ? NetworkImage(widget.post.authorImageUrl!) 
                          : null,
                      child: widget.post.authorImageUrl == null 
                          ? const Icon(Icons.person) 
                          : null,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.post.authorName,
                            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            _formatTimeAgo(widget.post.createdAt),
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.more_horiz),
                      onPressed: () {
                        // TODO: Show post options
                      },
                    ),
                  ],
                ),
              ).animate().fadeIn().slideX(begin: -0.1, end: 0),
              
              // Caption if available
              if (widget.post.caption != null && widget.post.caption!.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Text(
                    widget.post.caption!,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ).animate().fadeIn(delay: 100.ms),
              
              // Recipe Content
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: RecipeCard(
                  recipe: widget.post.recipe,
                  onTap: widget.onTap,
                  heroTagSuffix: 'community',
                ),
              ).animate().fadeIn(delay: 200.ms),
              
              // Actions
              Padding(
                padding: const EdgeInsets.all(8),
                child: Row(
                  children: [
                    IconButton(
                      icon: Icon(
                        isLiked ? Icons.favorite : Icons.favorite_border,
                        color: isLiked ? Colors.red : null,
                      ),
                      onPressed: _onLike,
                    ),
                    Text(
                      '$likes',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    const SizedBox(width: 16),
                    IconButton(
                      icon: const Icon(Icons.comment_outlined),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => CommentsScreen(post: widget.post),
                          ),
                        );
                      },
                    ),
                    Text(
                      '$comments',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    const SizedBox(width: 16),
                    IconButton(
                      icon: const Icon(Icons.share_outlined),
                      onPressed: _onShare,
                    ),
                    Text(
                      '$shares',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    const SizedBox(width: 16),
                    IconButton(
                      icon: Icon(
                        Icons.attach_money,
                        color: Colors.green[600],
                      ),
                      onPressed: _onDonate,
                      tooltip: 'Tip ${widget.post.authorName}',
                    ),
                    const Spacer(),
                    IconButton(
                      icon: Icon(
                        isSaved ? Icons.bookmark : Icons.bookmark_border,
                        color: isSaved ? Theme.of(context).primaryColor : null,
                      ),
                      onPressed: _onSave,
                    ),
                  ],
                ),
              ).animate().fadeIn(delay: 300.ms),
              
              // Comment Input
              if (_showCommentInput)
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _commentController,
                          decoration: const InputDecoration(
                            hintText: 'Add a comment...',
                            border: OutlineInputBorder(),
                            contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          ),
                          maxLines: null,
                          textInputAction: TextInputAction.send,
                          onSubmitted: (_) => _submitComment(),
                        ),
                      ),
                      const SizedBox(width: 8),
                      IconButton(
                        icon: const Icon(Icons.send),
                        onPressed: _submitComment,
                      ),
                    ],
                  ),
                ).animate().fadeIn().slideY(begin: -0.2, end: 0),
              
              // Recent Comments Preview
              if (widget.post.commentsList.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (widget.post.commentsList.length > 2)
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => CommentsScreen(post: widget.post),
                              ),
                            );
                          },
                          child: Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: Text(
                              'View all ${widget.post.commentsList.length} comments',
                              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: Colors.grey[600],
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      ...widget.post.commentsList.take(2).map((comment) => 
                        Padding(
                          padding: const EdgeInsets.only(bottom: 4),
                          child: RichText(
                            text: TextSpan(
                              style: Theme.of(context).textTheme.bodySmall,
                              children: [
                                TextSpan(
                                  text: '${comment.authorName} ',
                                  style: const TextStyle(fontWeight: FontWeight.w600),
                                ),
                                TextSpan(text: comment.content),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ).animate().fadeIn(delay: 400.ms),
            ],
          ),
        );
      },
    );
  }

  String _formatTimeAgo(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inDays > 0) {
      return '${difference.inDays}d ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours}h ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes}m ago';
    } else {
      return 'Just now';
    }
  }
}
