import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
// Removed flutter_animate import for performance
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import '../../core/blocs/ai_recipe/ai_recipe_bloc.dart';
import '../../core/blocs/ai_recipe/ai_recipe_event.dart';
import '../../core/blocs/ai_recipe/ai_recipe_state.dart';
import '../../core/blocs/subscription/subscription_bloc.dart';
import '../../core/blocs/subscription/subscription_state.dart';
import '../../core/services/ai_limit_service.dart';
import '../../core/services/revenuecat_service.dart';
import '../../core/services/social_media_service.dart';
import '../../widgets/recipe_card.dart';
import '../../widgets/animated_orb.dart';
import '../../widgets/paywall_widget.dart';
import '../../widgets/animated_header.dart';
import '../../widgets/grocery_list_widget.dart';
import '../../widgets/debug_subscription_widget.dart';
import '../recipe/recipe_detail_screen.dart';
import '../profile/subscription_screen.dart';

class AIRecipeScreen extends StatefulWidget {
  const AIRecipeScreen({super.key});

  @override
  State<AIRecipeScreen> createState() => _AIRecipeScreenState();
}

class _AIRecipeScreenState extends State<AIRecipeScreen> {
  final TextEditingController _promptController = TextEditingController();
  final TextEditingController _youtubeController = TextEditingController();
  final TextEditingController _linkController = TextEditingController();
  final ImagePicker _imagePicker = ImagePicker();
  
  File? _selectedImage;
  int _selectedInputType = 0; // 0: Text, 1: Image, 2: YouTube, 3: Social Links
  int _remainingCredits = 3;
  bool _isPremium = false;

  @override
  void initState() {
    super.initState();
    _loadUsageStats();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Refresh credits when screen becomes visible
    _loadUsageStats();
  }

  Future<void> _loadUsageStats() async {
    print('🔄 Loading usage stats...');
    
    // Force refresh subscription status from RevenueCat
    final revenueCatService = RevenueCatService.instance;
    await revenueCatService.refreshSubscriptionStatus();
    
    final stats = await AILimitService.instance.getUsageStats();
    setState(() {
      _remainingCredits = stats['remainingGenerations'] ?? 3;
      _isPremium = stats['isPremiumUser'] ?? false;
    });
    
    print('🔍 AI Screen - Premium status: $_isPremium, Credits: $_remainingCredits');
  }

  void _generateRecipe() async {
    // Check if user has credits
    if (!_isPremium && _remainingCredits <= 0) {
      _showUpgradeDialog();
      return;
    }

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
            imagePath: _selectedImage!.path,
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
      case 3: // Social Links
        if (_linkController.text.isEmpty) return;
        
        // Show loading state while extracting content
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                ),
                SizedBox(width: 12),
                Text('Extracting content from link...'),
              ],
            ),
            duration: Duration(seconds: 3),
          ),
        );
        
        // Extract content from social media link
        final content = await SocialMediaService.instance.extractContent(_linkController.text);
        
        if (content != null) {
          final prompt = SocialMediaService.instance.generateRecipePrompt(content);
          context.read<AIRecipeBloc>().add(
            AIRecipeGenerateFromText(prompt: prompt),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Could not extract content from the provided link'),
              backgroundColor: Colors.red,
            ),
          );
          return;
        }
        break;
    }

    // Credits will be handled by the bloc and refreshed in the listener
  }

  void _showUpgradeDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            Icon(Icons.star, color: Colors.amber),
            SizedBox(width: 8),
            Text('Upgrade to Premium'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('You\'ve used all your free recipe generations for today!'),
            SizedBox(height: 16),
            Text('Premium benefits:', style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            _buildBenefitRow('100 AI generations per month'),
            _buildBenefitRow('Priority recipe generation'),
            _buildBenefitRow('Advanced customization options'),
            _buildBenefitRow('No ads'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Maybe Later'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => SubscriptionScreen()),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.amber,
              foregroundColor: Colors.black,
            ),
            child: Text('Upgrade Now'),
          ),
        ],
      ),
    );
  }

  Widget _buildBenefitRow(String text) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          Icon(Icons.check, color: Colors.green, size: 16),
          SizedBox(width: 8),
          Expanded(child: Text(text, style: TextStyle(fontSize: 14))),
        ],
      ),
    );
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
    _linkController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Recipe Wizard',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.5,
            foreground: Paint()
              ..shader = LinearGradient(
                colors: [
                  Theme.of(context).colorScheme.primary,
                  Theme.of(context).colorScheme.secondary,
                ],
              ).createShader(Rect.fromLTWH(0.0, 0.0, 200.0, 70.0)),
          ),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        actions: [
          // Credits indicator
          Container(
            margin: EdgeInsets.only(right: 16),
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: _isPremium ? Colors.amber.withOpacity(0.2) : Colors.blue.withOpacity(0.2),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: _isPremium ? Colors.amber : Colors.blue,
                width: 1,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Credits indicator
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: _isPremium ? Colors.amber : Colors.blue,
                    shape: BoxShape.circle,
                  ),
                ),
                SizedBox(width: 6),
                Text(
                  _isPremium ? '∞' : '$_remainingCredits',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: _isPremium ? Colors.amber[800] : Colors.blue[800],
                  ),
                ),
                SizedBox(width: 8),
                Text(
                  _isPremium ? 'Premium' : 'Free',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: _isPremium ? Colors.amber[800] : Colors.blue[800],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: MultiBlocListener(
        listeners: [
          BlocListener<AIRecipeBloc, AIRecipeState>(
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
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => SubscriptionScreen()),
                        );
                      },
                    ),
                  ),
                );
              } else if (state is AIRecipeGenerated) {
                // Refresh credits display when recipe is generated
                _loadUsageStats();
              }
            },
          ),
          BlocListener<SubscriptionBloc, SubscriptionState>(
            listener: (context, state) {
              // Listen for subscription changes and refresh credits
              if (state is SubscriptionLoaded || 
                  state is SubscriptionPurchaseSuccess || 
                  state is SubscriptionRestoreSuccess) {
                _loadUsageStats();
              }
            },
          ),
        ],
        child: BlocBuilder<AIRecipeBloc, AIRecipeState>(
          builder: (context, state) {
            return LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight - 32,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                // Input Section
                Card(
                  elevation: 4,
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Theme.of(context).cardColor,
                          Theme.of(context).cardColor.withOpacity(0.8),
                        ],
                      ),
                    ),
                    child: Stack(
                      children: [
                        // Disabled AnimatedOrb for performance - using simple container instead
                        Positioned(
                          top: -50,
                          right: -50,
                          child: Container(
                            width: 150,
                            height: 150,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Theme.of(context).colorScheme.primary.withOpacity(0.05),
                            ),
                          ),
                        ),
                        // Content
                        Padding(
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  Container(
                                    padding: EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        colors: [
                                          Theme.of(context).colorScheme.primary,
                                          Theme.of(context).colorScheme.secondary,
                                        ],
                                      ),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Icon(Icons.auto_awesome, color: Colors.white, size: 24),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Top Recipe Wizard',
                                          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 22,
                                            letterSpacing: 0.5,
                                            foreground: Paint()
                                              ..shader = LinearGradient(
                                                colors: [
                                                  Theme.of(context).colorScheme.primary,
                                                  Theme.of(context).colorScheme.secondary,
                                                ],
                                              ).createShader(Rect.fromLTWH(0.0, 0.0, 200.0, 70.0)),
                                          ),
                                        ),
                                        Text(
                                          'AI-Powered Recipe Generation',
                                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                            color: Theme.of(context).colorScheme.primary.withOpacity(0.7),
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              Text(
                                'Generate custom recipes from text, images, or social media links',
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
                                    _buildInputTypeButton(0, Icons.text_fields, 'Text', _selectedInputType == 0),
                                    _buildInputTypeButton(1, Icons.image, 'Image', _selectedInputType == 1),
                                    _buildInputTypeButton(2, Icons.video_library, 'YouTube', _selectedInputType == 2),
                                    _buildInputTypeButton(3, Icons.link, 'Social', _selectedInputType == 3),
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
                      ],
                    ),
                  ),
                ), // Animation removed for performance
                
                const SizedBox(height: 24),
                
                // Loading Section with Animated Orb
                if (state is AIRecipeGenerating) ...[
                  Card(
                    elevation: 2,
                    child: Container(
                      height: 400,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          // Animated Orb Background
                          // Disabled AnimatedOrb for performance - using simple loading indicator
                          Container(
                            width: 200,
                            height: 200,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                            ),
                            child: Center(
                              child: CircularProgressIndicator(
                                color: Theme.of(context).colorScheme.primary,
                                strokeWidth: 3,
                              ),
                            ),
                          ),
                          // Loading Content Overlay
                          Container(
                            padding: const EdgeInsets.all(24),
                            decoration: BoxDecoration(
                              color: Theme.of(context).scaffoldBackgroundColor.withOpacity(0.8),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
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
                                  'Recipe Wizard is Cooking',
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: Theme.of(context).colorScheme.primary,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  state.currentStep ?? 'Analyzing your request and generating the perfect recipe...',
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
                        ],
                      ),
                    ),
                  ), // Animation removed for performance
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
                  ), // Animation removed for performance
                  const SizedBox(height: 16),
                  RecipeCard(
                    recipe: state.response.recipe!.copyWith(
                      imageUrl: 'assets/animations/AI chef Generated image thumbnail.jpg', // AI Chef generated image
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => RecipeDetailScreen(
                            recipe: state.response.recipe!.copyWith(
                              imageUrl: 'assets/animations/AI chef Generated image thumbnail.jpg',
                            ),
                          ),
                        ),
                      );
                    },
                  ); // Animation removed for performance
                  const SizedBox(height: 16),
                  
                  // Grocery List Widget
                  if (state.response.groceryList != null && state.response.groceryList!.isNotEmpty)
                    GroceryListWidget(
                      ingredients: state.response.groceryList!,
                      title: 'Shopping List for ${state.response.recipe!.name}',
                      onAllChecked: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Row(
                              children: [
                                Icon(Icons.check_circle, color: Colors.white),
                                SizedBox(width: 8),
                                Text('All ingredients checked! Ready to cook! 🍳'),
                              ],
                            ),
                            backgroundColor: Colors.green,
                          ),
                        );
                      },
                    ); // Animation removed for performance
                  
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
                  ); // Animation removed for performance
                ],
                      ],
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }

  Widget _buildInputTypeButton(int index, IconData icon, String label, bool isSelected) {
    return Flexible(
      child: GestureDetector(
        onTap: () {
          setState(() {
            _selectedInputType = index;
            _selectedImage = null; // Clear image when switching
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
          margin: const EdgeInsets.all(2),
          decoration: BoxDecoration(
            color: isSelected ? Theme.of(context).colorScheme.primary : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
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
                  fontSize: 11,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
                textAlign: TextAlign.center,
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
            ],
          ),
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
          enableInteractiveSelection: true,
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
              enableInteractiveSelection: true,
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
          enableInteractiveSelection: true,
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
      case 3: // Social Links
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _linkController,
              enableInteractiveSelection: true,
              decoration: InputDecoration(
                hintText: 'Paste Instagram, TikTok, or other social media links...\nE.g., https://instagram.com/p/...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
                fillColor: Colors.grey[50],
                prefixIcon: const Icon(Icons.link),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Supported platforms: Instagram, TikTok, Twitter, Facebook',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[600],
              ),
            ),
          ],
        );
      default:
        return const SizedBox.shrink();
    }
  }
}
