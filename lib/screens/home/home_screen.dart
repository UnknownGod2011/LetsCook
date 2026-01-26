import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/blocs/recipe/recipe_bloc.dart';
import '../../core/blocs/recipe/recipe_event.dart';
import '../../core/blocs/recipe/recipe_state.dart';
import '../../core/blocs/user_interaction/user_interaction_bloc.dart';
import '../../core/blocs/user_interaction/user_interaction_event.dart';
import '../../data/dummy_data.dart';
import '../../widgets/recipe_card.dart';
import '../../widgets/animated_header.dart';
import '../recipe/recipe_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Load recipes when screen initializes
    context.read<RecipeBloc>().add(const RecipeLoadRequested());
    
    // Load user interaction summaries for recipes
    final userInteractionBloc = context.read<UserInteractionBloc>();
    for (final recipe in DummyData.recipes) {
      userInteractionBloc.add(UserInteractionLoadSummary(targetId: recipe.id));
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String query) {
    if (query.isEmpty) {
      context.read<RecipeBloc>().add(const RecipeLoadRequested(refresh: true));
    } else {
      context.read<RecipeBloc>().add(RecipeSearchRequested(query: query));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<RecipeBloc, RecipeState>(
        builder: (context, state) {
          return Column(
            children: [
              // Animated Header
              AnimatedHeader(
                title: 'Discover',
                subtitle: 'Find your next favorite recipe',
                icon: Icons.explore,
                gradientColors: [
                  Colors.orange[400]!,
                  Colors.orange[600]!,
                ],
              ),

              // Search Bar
              Padding(
                padding: const EdgeInsets.all(16),
                child: TextField(
                  controller: _searchController,
                  onChanged: _onSearchChanged,
                  decoration: InputDecoration(
                    hintText: 'Search recipes, cuisines, ingredients...',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: _searchController.text.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              _searchController.clear();
                              _onSearchChanged('');
                            },
                          )
                        : null,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    filled: true,
                    fillColor: Theme.of(context).colorScheme.surface,
                  ),
                ),
              ).animate().fadeIn().slideY(begin: -0.1, end: 0),

              // Content
              Expanded(
                child: _buildContent(context, state),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildContent(BuildContext context, RecipeState state) {
    if (state is RecipeLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (state is RecipeError) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: 64,
              color: Theme.of(context).colorScheme.error,
            ),
            const SizedBox(height: 16),
            Text(
              'Oops! Something went wrong',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              state.message,
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                context.read<RecipeBloc>().add(const RecipeLoadRequested());
              },
              child: const Text('Try Again'),
            ),
          ],
        ),
      );
    }

    if (state is RecipeLoaded) {
      final recipesToShow = state.searchQuery?.isNotEmpty == true 
          ? state.filteredRecipes 
          : state.recipes;
          
      if (recipesToShow.isEmpty) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.search_off,
                size: 64,
                color: Colors.grey[400],
              ),
              const SizedBox(height: 16),
              Text(
                state.searchQuery?.isNotEmpty == true
                    ? 'No recipes found'
                    : 'No recipes available',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              Text(
                state.searchQuery?.isNotEmpty == true
                    ? 'Try searching for something else'
                    : 'Check back later for new recipes',
                style: Theme.of(context).textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        );
      }

      return ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: recipesToShow.length,
        itemBuilder: (context, index) {
          final recipe = recipesToShow[index];
          return RecipeCard(
            recipe: recipe,
            heroTagSuffix: 'home',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => RecipeDetailScreen(recipe: recipe),
                ),
              );
            },
          ).animate().fadeIn(delay: Duration(milliseconds: index * 100)).slideX(begin: 0.1, end: 0);
        },
      );
    }

    if (state is RecipeSearchLoaded) {
      if (state.results.isEmpty) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.search_off,
                size: 64,
                color: Colors.grey[400],
              ),
              const SizedBox(height: 16),
              Text(
                'No recipes found',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              Text(
                'Try searching for something else',
                style: Theme.of(context).textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        );
      }

      return ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: state.results.length,
        itemBuilder: (context, index) {
          final recipe = state.results[index];
          return RecipeCard(
            recipe: recipe,
            heroTagSuffix: 'search',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => RecipeDetailScreen(recipe: recipe),
                ),
              );
            },
          ).animate().fadeIn(delay: Duration(milliseconds: index * 100)).slideX(begin: 0.1, end: 0);
        },
      );
    }

    return const SizedBox.shrink();
  }
}
