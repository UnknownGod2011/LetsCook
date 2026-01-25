import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../core/models/community_model.dart';
import 'recipe_card.dart';

class CommunityPostCard extends StatefulWidget {
  final CommunityPost post;
  final VoidCallback onLike;
  final VoidCallback onSave;
  final VoidCallback? onShare;
  final Function(String)? onComment;
  final VoidCallback onTap;

  const CommunityPostCard({
    super.key,
    required this.post,
    required this.onLike,
    required this.onSave,
    this.onShare,
    this.onComment,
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
    if (_commentController.text.trim().isNotEmpty && widget.onComment != null) {
      widget.onComment!(_commentController.text.trim());
      _commentController.clear();
      setState(() {
        _showCommentInput = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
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
            ),
          ).animate().fadeIn(delay: 200.ms),
          
          // Actions
          Padding(
            padding: const EdgeInsets.all(8),
            child: Row(
              children: [
                IconButton(
                  icon: Icon(
                    widget.post.isLiked ? Icons.favorite : Icons.favorite_border,
                    color: widget.post.isLiked ? Colors.red : null,
                  ),
                  onPressed: widget.onLike,
                ),
                Text(
                  '${widget.post.likes}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(width: 16),
                IconButton(
                  icon: const Icon(Icons.comment_outlined),
                  onPressed: _toggleCommentInput,
                ),
                Text(
                  '${widget.post.comments}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(width: 16),
                if (widget.onShare != null)
                  IconButton(
                    icon: const Icon(Icons.share_outlined),
                    onPressed: widget.onShare,
                  ),
                if (widget.onShare != null)
                  Text(
                    '${widget.post.shares}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                const Spacer(),
                IconButton(
                  icon: Icon(
                    widget.post.isSaved ? Icons.bookmark : Icons.bookmark_border,
                    color: widget.post.isSaved ? Theme.of(context).primaryColor : null,
                  ),
                  onPressed: widget.onSave,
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
                    TextButton(
                      onPressed: () {
                        // TODO: Show all comments
                      },
                      child: Text('View all ${widget.post.commentsList.length} comments'),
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
