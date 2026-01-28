import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/config/environment.dart';
import 'core/theme/app_theme.dart';
import 'core/services/storage_service.dart';
import 'core/services/gemini_service.dart';
import 'core/services/youtube_service.dart';
import 'core/services/revenuecat_service.dart';
import 'core/repositories/authentication_repository.dart';
import 'core/repositories/recipe_repository.dart';
import 'core/repositories/user_interaction_repository.dart';
import 'core/repositories/ai_recipe_repository.dart';
import 'core/repositories/implementations/mock_authentication_repository.dart';
import 'core/repositories/implementations/mock_recipe_repository.dart';
import 'core/repositories/implementations/mock_user_interaction_repository.dart';
import 'core/repositories/implementations/mock_ai_recipe_repository.dart';
import 'core/blocs/authentication/authentication_bloc.dart';
import 'core/blocs/authentication/authentication_event.dart';
import 'core/blocs/recipe/recipe_bloc.dart';
import 'core/blocs/user_interaction/user_interaction_bloc.dart';
import 'core/blocs/ai_recipe/ai_recipe_bloc.dart';
import 'core/blocs/subscription/subscription_bloc.dart';
import 'core/blocs/subscription/subscription_event.dart';
import 'screens/splash/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Set system UI overlay style
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarColor: Colors.white,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );
  
  // Set preferred orientations for better performance
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);
  
  // Initialize storage
  final storageService = StorageServiceImpl();
  await storageService.init();
  
  // Initialize RevenueCat asynchronously without blocking app startup
  if (Environment.isDevelopment && kDebugMode) {
    debugPrint('Initializing RevenueCat in development mode...');
  }
  
  // Don't await this - let it initialize in background
  RevenueCatService.instance.initialize().catchError((e) {
    if (kDebugMode) {
      debugPrint('Failed to initialize RevenueCat: $e');
    }
  });
  
  runApp(LetsCookApp(storageService: storageService));
}

class LetsCookApp extends StatelessWidget {
  final StorageService storageService;
  
  const LetsCookApp({
    super.key,
    required this.storageService,
  });

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<AuthenticationRepository>(
          create: (context) => MockAuthenticationRepository(),
        ),
        RepositoryProvider<RecipeRepository>(
          create: (context) => MockRecipeRepository(),
        ),
        RepositoryProvider<UserInteractionRepository>(
          create: (context) => MockUserInteractionRepository(),
        ),
        RepositoryProvider<AIRecipeRepository>(
          create: (context) => MockAIRecipeRepository(),
        ),
        RepositoryProvider<StorageService>.value(
          value: storageService,
        ),
        RepositoryProvider<GeminiService>(
          create: (context) => GeminiService(),
        ),
        RepositoryProvider<YoutubeService>(
          create: (context) => YoutubeService.instance,
        ),
        RepositoryProvider<RevenueCatService>.value(
          value: RevenueCatService.instance,
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<AuthenticationBloc>(
            create: (context) => AuthenticationBloc(
              authRepository: context.read<AuthenticationRepository>(),
              storageService: context.read<StorageService>(),
            )..add(const AuthenticationStarted()),
          ),
          BlocProvider<RecipeBloc>(
            create: (context) => RecipeBloc(
              recipeRepository: context.read<RecipeRepository>(),
            ),
          ),
          BlocProvider<UserInteractionBloc>(
            create: (context) => UserInteractionBloc(
              repository: context.read<UserInteractionRepository>(),
              userId: Environment.defaultUserId, // TODO: Get from authentication
            ),
          ),
          BlocProvider<AIRecipeBloc>(
            create: (context) => AIRecipeBloc(
              repository: context.read<AIRecipeRepository>(),
              geminiService: context.read<GeminiService>(),
              youtubeService: context.read<YoutubeService>(),
              userId: Environment.defaultUserId, // TODO: Get from authentication
            ),
          ),
          BlocProvider<SubscriptionBloc>(
            create: (context) => SubscriptionBloc(
              revenueCatService: context.read<RevenueCatService>(),
            )..add(const SubscriptionInitialize()),
          ),
        ],
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'LetsCook',
          theme: AppTheme.theme,
          home: const SplashScreen(),
        ),
      ),
    );
  }
}