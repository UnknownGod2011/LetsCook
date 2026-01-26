import 'dart:convert';
import 'package:http/http.dart' as http;

class SocialMediaService {
  static SocialMediaService? _instance;
  static SocialMediaService get instance => _instance ??= SocialMediaService._();
  
  SocialMediaService._();

  /// Extract content from social media URLs
  Future<SocialMediaContent?> extractContent(String url) async {
    try {
      // Determine platform
      final platform = _detectPlatform(url);
      
      switch (platform) {
        case SocialPlatform.instagram:
          return await _extractInstagramContent(url);
        case SocialPlatform.tiktok:
          return await _extractTikTokContent(url);
        case SocialPlatform.twitter:
          return await _extractTwitterContent(url);
        case SocialPlatform.facebook:
          return await _extractFacebookContent(url);
        case SocialPlatform.youtube:
          return await _extractYouTubeContent(url);
        case SocialPlatform.unknown:
          return await _extractGenericContent(url);
      }
    } catch (e) {
      print('Error extracting social media content: $e');
      return null;
    }
  }

  SocialPlatform _detectPlatform(String url) {
    final uri = Uri.tryParse(url);
    if (uri == null) return SocialPlatform.unknown;
    
    final host = uri.host.toLowerCase();
    
    if (host.contains('instagram.com')) return SocialPlatform.instagram;
    if (host.contains('tiktok.com')) return SocialPlatform.tiktok;
    if (host.contains('twitter.com') || host.contains('x.com')) return SocialPlatform.twitter;
    if (host.contains('facebook.com')) return SocialPlatform.facebook;
    if (host.contains('youtube.com') || host.contains('youtu.be')) return SocialPlatform.youtube;
    
    return SocialPlatform.unknown;
  }

  Future<SocialMediaContent?> _extractInstagramContent(String url) async {
    // For Instagram, we'll extract basic metadata
    // In a real app, you'd use Instagram's API or a web scraping service
    return SocialMediaContent(
      platform: SocialPlatform.instagram,
      url: url,
      title: 'Instagram Post',
      description: 'Food content from Instagram',
      extractedText: 'Delicious food post from Instagram. Please describe what you see in this post and I\'ll create a recipe for you.',
      imageUrls: [],
    );
  }

  Future<SocialMediaContent?> _extractTikTokContent(String url) async {
    // For TikTok, we'll extract basic metadata
    // In a real app, you'd use TikTok's API or a web scraping service
    return SocialMediaContent(
      platform: SocialPlatform.tiktok,
      url: url,
      title: 'TikTok Video',
      description: 'Cooking video from TikTok',
      extractedText: 'Cooking video from TikTok. Please describe the recipe or cooking process shown in this video.',
      imageUrls: [],
    );
  }

  Future<SocialMediaContent?> _extractTwitterContent(String url) async {
    // For Twitter/X, we'll extract basic metadata
    return SocialMediaContent(
      platform: SocialPlatform.twitter,
      url: url,
      title: 'Twitter Post',
      description: 'Food-related tweet',
      extractedText: 'Food-related content from Twitter. Please describe the food or recipe mentioned in this tweet.',
      imageUrls: [],
    );
  }

  Future<SocialMediaContent?> _extractFacebookContent(String url) async {
    // For Facebook, we'll extract basic metadata
    return SocialMediaContent(
      platform: SocialPlatform.facebook,
      url: url,
      title: 'Facebook Post',
      description: 'Food content from Facebook',
      extractedText: 'Food content from Facebook. Please describe the recipe or food shown in this post.',
      imageUrls: [],
    );
  }

  Future<SocialMediaContent?> _extractYouTubeContent(String url) async {
    // For YouTube, we can extract video metadata
    try {
      final videoId = _extractYouTubeVideoId(url);
      if (videoId == null) return null;

      // In a real app, you'd use YouTube Data API
      return SocialMediaContent(
        platform: SocialPlatform.youtube,
        url: url,
        title: 'YouTube Cooking Video',
        description: 'Cooking tutorial from YouTube',
        extractedText: 'Cooking video from YouTube. This appears to be a recipe tutorial.',
        imageUrls: ['https://img.youtube.com/vi/$videoId/maxresdefault.jpg'],
      );
    } catch (e) {
      return null;
    }
  }

  Future<SocialMediaContent?> _extractGenericContent(String url) async {
    // For unknown platforms, try to extract basic web metadata
    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final html = response.body;
        
        // Extract basic metadata using simple regex (in production, use proper HTML parser)
        final titleMatch = RegExp(r'<title[^>]*>([^<]+)</title>', caseSensitive: false).firstMatch(html);
        final descriptionMatch = RegExp(r'<meta.*?name="description".*?content="([^"]*)"', caseSensitive: false).firstMatch(html);
        
        return SocialMediaContent(
          platform: SocialPlatform.unknown,
          url: url,
          title: titleMatch?.group(1)?.trim() ?? 'Web Content',
          description: descriptionMatch?.group(1)?.trim() ?? 'Content from web link',
          extractedText: 'Content from web link. Please describe any food or recipe content you see.',
          imageUrls: [],
        );
      }
    } catch (e) {
      // Fallback for any errors
    }
    
    return SocialMediaContent(
      platform: SocialPlatform.unknown,
      url: url,
      title: 'Web Link',
      description: 'Content from provided link',
      extractedText: 'Content from the provided link. Please describe any food or recipe information.',
      imageUrls: [],
    );
  }

  String? _extractYouTubeVideoId(String url) {
    final patterns = [
      RegExp(r'(?:youtube\.com\/watch\?v=|youtu\.be\/)([a-zA-Z0-9_-]{11})'),
      RegExp(r'youtube\.com\/embed\/([a-zA-Z0-9_-]{11})'),
    ];
    
    for (final pattern in patterns) {
      final match = pattern.firstMatch(url);
      if (match != null) {
        return match.group(1);
      }
    }
    
    return null;
  }

  /// Generate a recipe prompt from social media content
  String generateRecipePrompt(SocialMediaContent content) {
    final platformText = content.platform.name.toUpperCase();
    
    return '''
Based on this $platformText content:
Title: ${content.title}
Description: ${content.description}
Content: ${content.extractedText}
URL: ${content.url}

Please create a detailed recipe that matches or is inspired by the food content shown. Include:
1. Recipe name
2. Complete ingredients list with measurements
3. Step-by-step cooking instructions
4. Cooking time and servings
5. Any special techniques or tips mentioned

If the content doesn't clearly show a specific recipe, create a recipe that would be similar to or inspired by the food shown.
''';
  }
}

enum SocialPlatform {
  instagram,
  tiktok,
  twitter,
  facebook,
  youtube,
  unknown,
}

class SocialMediaContent {
  final SocialPlatform platform;
  final String url;
  final String title;
  final String description;
  final String extractedText;
  final List<String> imageUrls;

  SocialMediaContent({
    required this.platform,
    required this.url,
    required this.title,
    required this.description,
    required this.extractedText,
    required this.imageUrls,
  });

  Map<String, dynamic> toJson() {
    return {
      'platform': platform.name,
      'url': url,
      'title': title,
      'description': description,
      'extractedText': extractedText,
      'imageUrls': imageUrls,
    };
  }

  factory SocialMediaContent.fromJson(Map<String, dynamic> json) {
    return SocialMediaContent(
      platform: SocialPlatform.values.firstWhere(
        (e) => e.name == json['platform'],
        orElse: () => SocialPlatform.unknown,
      ),
      url: json['url'],
      title: json['title'],
      description: json['description'],
      extractedText: json['extractedText'],
      imageUrls: List<String>.from(json['imageUrls'] ?? []),
    );
  }
}