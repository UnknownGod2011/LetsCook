import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../core/models/recipe_model.dart';
import '../core/blocs/user_interaction/user_interaction_bloc.dart';
import '../core/blocs/user_interaction/user_interaction_event.dart';
import '../core/blocs/user_interaction/user_interaction_state.dart';

class RecipeCard extends StatelessWidget {
  final Recipe recipe;
  final VoidCallback onTap;
  final bool showInteractionButtons;
  final String? heroTagSuffix;

  const RecipeCard({
    super.key,
    required this.recipe,
    required this.onTap,
    this.showInteractionButtons = true,
    this.heroTagSuffix,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
              child: Hero(
                tag: 'recipe_${recipe.id}_${heroTagSuffix ?? 'default'}',
                child: CachedNetworkImage(
                  imageUrl: recipe.imageUrl,
                  height: 200,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => Container(
                    color: Colors.grey[200],
                    height: 200,
                    child: const Center(child: Icon(Icons.restaurant, color: Colors.grey)),
                  ),
                  errorWidget: (context, url, error) => Container(
                    color: Colors.grey[200],
                    height: 200,
                    child: const Icon(Icons.error),
                  ),
                ),
              ),
            ),
            
            // Content
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          recipe.name,
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Row(
                        children: [
                          const Icon(Icons.star, color: Colors.amber, size: 18),
                          const SizedBox(width: 4),
                          Text(
                            recipe.rating.toString(),
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    recipe.description,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Colors.grey[600],
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.timer_outlined, size: 16, color: Colors.grey[600]),
                          const SizedBox(width: 4),
                          Text(
                            '${recipe.durationMinutes} min',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                          const SizedBox(width: 12),
                          Icon(Icons.local_fire_department_outlined, size: 16, color: Colors.grey[600]),
                          const SizedBox(width: 4),
                          Text(
                            '${recipe.nutritionalInfo.calories} kcal',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                      Text(
                        recipe.authorName,
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: Theme.of(context).colorScheme.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  
                  // Interaction buttons
                  if (showInteractionButtons) ...[
                    const SizedBox(height: 12),
                    BlocBuilder<UserInteractionBloc, UserInteractionState>(
                      builder: (context, state) {
                        bool isLiked = false;
                        bool isSaved = false;
                        
                        if (state is UserInteractionLoaded) {
                          final summary = state.getSummary(recipe.id);
                          if (summary != null) {
                            isLiked = summary.isLikedByUser;
                            isSaved = summary.isSavedByUser;
                          }
                        }
                        
                        return Row(
                          children: [
                            Expanded(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                children: [
                                  IconButton(
                                    icon: Icon(
                                      isLiked ? Icons.favorite : Icons.favorite_border,
                                      color: isLiked ? Colors.red : Colors.grey[600],
                                      size: 20,
                                    ),
                                    onPressed: () {
                                      context.read<UserInteractionBloc>().add(
                                        UserInteractionToggleLike(
                                          targetId: recipe.id,
                                          targetType: 'recipe',
                                        ),
                                      );
                                    },
                                  ),
                                  IconButton(
                                    icon: Icon(
                                      isSaved ? Icons.bookmark : Icons.bookmark_border,
                                      color: isSaved ? Theme.of(context).primaryColor : Colors.grey[600],
                                      size: 20,
                                    ),
                                    onPressed: () {
                                      context.read<UserInteractionBloc>().add(
                                        UserInteractionToggleSave(
                                          targetId: recipe.id,
                                          targetType: 'recipe',
                                        ),
                                      );
                                    },
                                  ),
                                  IconButton(
                                    icon: Icon(Icons.share_outlined, color: Colors.grey[600], size: 20),
                                    onPressed: () {
                                      context.read<UserInteractionBloc>().add(
                                        UserInteractionShare(
                                          targetId: recipe.id,
                                          targetType: 'recipe',
                                        ),
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
