import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import '../../core/blocs/ai_recipe/ai_recipe_bloc.dart';
import '../../core/blocs/ai_recipe/ai_recipe_event.dart';
import '../../core/blocs/ai_recipe/ai_recipe_state.dart';
import '../../widgets/recipe_card.dart';
import '../recipe/recipe_detail_screen.dart';

class AIRecipeScreen extends StatefulWidget {
  const AIRecipeScreen({super.key});

  @override
  State<AIRecipeScreen> createState() => _AIRecipeScreenState();
}

class _AIRecipeScreenState extends State<AIRecipeScreen> {
  final TextEditingController _promptController = TextEditingController();
  final TextEditingController _youtubeController = TextEditingController();
  final ImagePicker _imagePicker = ImagePicker();
  
  File? _selectedImage;
  int _selectedInputType = 0; // 0: Text, 1: Image, 2: YouTube

  void _generateRecipe() {
    // Unfocus keyboard
    FocusScope.of(context).unfocus();
    
    switch (_selectedInputType) {
      case 0: // Text
        if (_promptController.text.isEmpty) return;
        context.read<AIRecipeBloc>().add(
          AIRecipeGenerateFromText(prompt: _promptController.text),
        );
        break;
      case 1: // Image
        if (_selectedImage == null) return;
        context.read<AIRecipeBloc>().add(
          AIRecipeGenerateFromImage(
            imageFile: _selectedImage!,
            additionalPrompt: _promptController.text.isNotEmpty ? _promptController.text : null,
          ),
        );
        break;
      case 2: // YouTube
        if (_youtubeController.text.isEmpty) return;
        context.read<AIRecipeBloc>().add(
          AIRecipeGenerateFromYoutube(youtubeUrl: _youtubeController.text),
        );
        break;
    }
  }

  Future<void> _pickImage() async {
    final XFile? image = await _imagePicker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        _selectedImage = File(image.path);
      });
    }
  }

  @override
  void dispose() {
    _promptController.dispose();
    _youtubeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AI Chef'),
      ),
      body: BlocConsumer<AIRecipeBloc, AIRecipeState>(
        listener: (context, state) {
          if (state is AIRecipeError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red,
              ),
            );
          } else if (state is AIRecipeUsageLimitExceeded) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.orange,
                action: SnackBarAction(
                  label: 'Upgrade',
                  onPressed: () {
                    // TODO: Show paywall
                  },
                ),
              ),
            );
          }
        },
        builder: (context, state) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Input Section
                Card(
                  elevation: 4,
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Icon(Icons.auto_awesome, color: Theme.of(context).colorScheme.primary),
                            const SizedBox(width: 8),
                            Text(
                              'AI Recipe Generator',
                              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: Theme.of(context).colorScheme.primary,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Generate custom recipes using text, images, or YouTube videos',
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Colors.grey[600],
                          ),
                        ),
                        const SizedBox(height: 20),
                        
                        // Input Type Selector
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.grey[100],
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: _buildInputTypeButton(0, Icons.text_fields, 'Text', _selectedInputType == 0),
                              ),
                              Expanded(
                                child: _buildInputTypeButton(1, Icons.image, 'Image', _selectedInputType == 1),
                              ),
                              Expanded(
                                child: _buildInputTypeButton(2, Icons.video_library, 'YouTube', _selectedInputType == 2),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),
                        
                        // Input Fields
                        _buildInputField(),
                        
                        const SizedBox(height: 20),
                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton.icon(
                            onPressed: state is AIRecipeGenerating ? null : _generateRecipe,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Theme.of(context).colorScheme.primary,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            icon: state is AIRecipeGenerating 
                              ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                              : const Icon(Icons.auto_awesome),
                            label: Text(
                              state is AIRecipeGenerating ? 'Generating Recipe...' : 'Generate Recipe',
                              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ).animate().fadeIn().slideY(begin: 0.1, end: 0),
                
                const SizedBox(height: 24),
                
                // Loading Section
                if (state is AIRecipeGenerating) ...[
                  Card(
                    elevation: 2,
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                              shape: BoxShape.circle,
                            ),
                            child: CircularProgressIndicator(
                              color: Theme.of(context).colorScheme.primary,
                              strokeWidth: 3,
                            ),
                          ),
                          const SizedBox(height: 20),
                          Text(
                            'Creating Your Perfect Recipe',
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            state.currentStep ?? 'Analyzing your request and generating ingredients...',
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Colors.grey[600],
                            ),
                            textAlign: TextAlign.center,
                          ),
                          if (state.progress != null) ...[
                            const SizedBox(height: 20),
                            LinearProgressIndicator(
                              value: state.progress,
                              backgroundColor: Colors.grey[200],
                              valueColor: AlwaysStoppedAnimation<Color>(
                                Theme.of(context).colorScheme.primary,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ).animate().fadeIn().pulse(),
                ],
                
                // Result Section
                if (state is AIRecipeGenerated) ...[
                  Row(
                    children: [
                      Icon(Icons.check_circle, color: Colors.green, size: 24),
                      const SizedBox(width: 8),
                      Text(
                        'Recipe Generated Successfully!',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                    ],
                  ).animate().fadeIn(),
                  const SizedBox(height: 16),
                  RecipeCard(
                    recipe: state.response.recipe!,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => RecipeDetailScreen(recipe: state.response.recipe!),
                        ),
                      );
                    },
                  ).animate().fadeIn().scale(),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () {
                            // TODO: Save recipe
                          },
                          icon: const Icon(Icons.bookmark_border),
                          label: const Text('Save Recipe'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () {
                            // TODO: Share recipe
                          },
                          icon: const Icon(Icons.share),
                          label: const Text('Share'),
                        ),
                      ),
                    ],
                  ).animate().fadeIn(delay: 200.ms),
                ],
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildInputTypeButton(int index, IconData icon, String label, bool isSelected) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedInputType = index;
          _selectedImage = null; // Clear image when switching
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? Theme.of(context).colorScheme.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: isSelected ? Colors.white : Colors.grey[600],
              size: 20,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.grey[600],
                fontSize: 12,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInputField() {
    switch (_selectedInputType) {
      case 0: // Text
        return TextField(
          controller: _promptController,
          maxLines: 4,
          decoration: InputDecoration(
            hintText: 'Describe what you want to cook...\nE.g., "A high-protein vegan dinner with avocado and quinoa"',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            filled: true,
            fillColor: Colors.grey[50],
          ),
        );
      case 1: // Image
        return Column(
          children: [
            if (_selectedImage != null) ...[
              Container(
                height: 200,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  image: DecorationImage(
                    image: FileImage(_selectedImage!),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(height: 12),
            ],
            OutlinedButton.icon(
              onPressed: _pickImage,
              icon: const Icon(Icons.add_photo_alternate),
              label: Text(_selectedImage == null ? 'Select Food Image' : 'Change Image'),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _promptController,
              maxLines: 2,
              decoration: InputDecoration(
                hintText: 'Optional: Add specific instructions or preferences...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
                fillColor: Colors.grey[50],
              ),
            ),
          ],
        );
      case 2: // YouTube
        return TextField(
          controller: _youtubeController,
          decoration: InputDecoration(
            hintText: 'Paste YouTube video URL here...\nE.g., https://youtube.com/watch?v=...',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            filled: true,
            fillColor: Colors.grey[50],
            prefixIcon: const Icon(Icons.link),
          ),
        );
      default:
        return const SizedBox.shrink();
    }
  }
}
