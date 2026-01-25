import 'dart:convert';
import 'package:http/http.dart' as http;

class YoutubeService {
  static const String _baseUrl = 'https://www.googleapis.com/youtube/v3';
  final String? _apiKey;

  YoutubeService({String? apiKey}) : _apiKey = apiKey;

  Future<String> extractCaptions(String youtubeUrl) async {
    try {
      final videoId = _extractVideoId(youtubeUrl);
      if (videoId == null) {
        throw YoutubeException('Invalid YouTube URL');
      }

      // Try to get captions using YouTube API if API key is available
      if (_apiKey != null) {
        return await _getCaptionsFromAPI(videoId);
      }

      // Fallback: Try to extract captions using alternative methods
      return await _getCaptionsFallback(videoId);
    } catch (e) {
      throw YoutubeException('Failed to extract captions: $e');
    }
  }

  Future<Map<String, dynamic>> getVideoInfo(String youtubeUrl) async {
    try {
      final videoId = _extractVideoId(youtubeUrl);
      if (videoId == null) {
        throw YoutubeException('Invalid YouTube URL');
      }

      if (_apiKey != null) {
        return await _getVideoInfoFromAPI(videoId);
      }

      // Fallback: Basic video info extraction
      return await _getVideoInfoFallback(videoId);
    } catch (e) {
      throw YoutubeException('Failed to get video info: $e');
    }
  }

  String? _extractVideoId(String url) {
    final regExp = RegExp(
      r'(?:youtube\.com\/(?:[^\/]+\/.+\/|(?:v|e(?:mbed)?)\/|.*[?&]v=)|youtu\.be\/)([^"&?\/\s]{11})',
      caseSensitive: false,
    );
    
    final match = regExp.firstMatch(url);
    return match?.group(1);
  }

  Future<String> _getCaptionsFromAPI(String videoId) async {
    try {
      // Get caption tracks
      final captionListUrl = '$_baseUrl/captions?part=snippet&videoId=$videoId&key=$_apiKey';
      final captionListResponse = await http.get(Uri.parse(captionListUrl));
      
      if (captionListResponse.statusCode != 200) {
        throw YoutubeException('Failed to get caption list');
      }

      final captionListData = jsonDecode(captionListResponse.body);
      final items = captionListData['items'] as List<dynamic>?;
      
      if (items == null || items.isEmpty) {
        throw YoutubeException('No captions available for this video');
      }

      // Find English captions or use the first available
      String? captionId;
      for (final item in items) {
        final snippet = item['snippet'];
        if (snippet['language'] == 'en') {
          captionId = item['id'];
          break;
        }
      }
      
      captionId ??= items.first['id'];

      // Download caption content
      final captionUrl = '$_baseUrl/captions/$captionId?tfmt=srt&key=$_apiKey';
      final captionResponse = await http.get(Uri.parse(captionUrl));
      
      if (captionResponse.statusCode != 200) {
        throw YoutubeException('Failed to download captions');
      }

      return _parseSRTCaptions(captionResponse.body);
    } catch (e) {
      throw YoutubeException('API caption extraction failed: $e');
    }
  }

  Future<String> _getCaptionsFallback(String videoId) async {
    try {
      // This is a simplified fallback - in a real implementation,
      // you might use libraries like youtube-dl or similar tools
      
      // For now, return a placeholder message
      return 'Captions could not be extracted automatically. Please provide a manual description of the cooking video, including ingredients and steps mentioned.';
    } catch (e) {
      throw YoutubeException('Fallback caption extraction failed: $e');
    }
  }

  Future<Map<String, dynamic>> _getVideoInfoFromAPI(String videoId) async {
    try {
      final url = '$_baseUrl/videos?part=snippet,contentDetails&id=$videoId&key=$_apiKey';
      final response = await http.get(Uri.parse(url));
      
      if (response.statusCode != 200) {
        throw YoutubeException('Failed to get video info from API');
      }

      final data = jsonDecode(response.body);
      final items = data['items'] as List<dynamic>?;
      
      if (items == null || items.isEmpty) {
        throw YoutubeException('Video not found');
      }

      final video = items.first;
      final snippet = video['snippet'];
      final contentDetails = video['contentDetails'];

      return {
        'title': snippet['title'] ?? 'Unknown Title',
        'channel': snippet['channelTitle'] ?? 'Unknown Channel',
        'description': snippet['description'] ?? '',
        'duration': _parseDuration(contentDetails['duration'] ?? ''),
        'publishedAt': snippet['publishedAt'] ?? '',
        'thumbnails': snippet['thumbnails'] ?? {},
      };
    } catch (e) {
      throw YoutubeException('API video info extraction failed: $e');
    }
  }

  Future<Map<String, dynamic>> _getVideoInfoFallback(String videoId) async {
    try {
      // Basic fallback - try to get some info from the video page
      final url = 'https://www.youtube.com/watch?v=$videoId';
      final response = await http.get(Uri.parse(url));
      
      if (response.statusCode != 200) {
        throw YoutubeException('Failed to access video page');
      }

      final html = response.body;
      
      // Extract title using regex (simplified)
      final titleMatch = RegExp(r'"title":"([^"]+)"').firstMatch(html);
      final title = titleMatch?.group(1) ?? 'Unknown Title';
      
      // Extract channel name
      final channelMatch = RegExp(r'"author":"([^"]+)"').firstMatch(html);
      final channel = channelMatch?.group(1) ?? 'Unknown Channel';

      return {
        'title': title,
        'channel': channel,
        'description': '',
        'duration': 'Unknown',
        'publishedAt': '',
        'thumbnails': {},
      };
    } catch (e) {
      throw YoutubeException('Fallback video info extraction failed: $e');
    }
  }

  String _parseSRTCaptions(String srtContent) {
    final lines = srtContent.split('\n');
    final captions = <String>[];
    
    for (int i = 0; i < lines.length; i++) {
      final line = lines[i].trim();
      
      // Skip sequence numbers and timestamps
      if (line.isEmpty || 
          RegExp(r'^\d+$').hasMatch(line) || 
          line.contains('-->')) {
        continue;
      }
      
      // Clean up HTML tags and add to captions
      final cleanLine = line
          .replaceAll(RegExp(r'<[^>]*>'), '')
          .replaceAll('&amp;', '&')
          .replaceAll('&lt;', '<')
          .replaceAll('&gt;', '>')
          .trim();
      
      if (cleanLine.isNotEmpty) {
        captions.add(cleanLine);
      }
    }
    
    return captions.join(' ');
  }

  String _parseDuration(String duration) {
    // Parse ISO 8601 duration format (PT4M13S -> 4:13)
    final match = RegExp(r'PT(?:(\d+)H)?(?:(\d+)M)?(?:(\d+)S)?').firstMatch(duration);
    
    if (match == null) return 'Unknown';
    
    final hours = int.tryParse(match.group(1) ?? '0') ?? 0;
    final minutes = int.tryParse(match.group(2) ?? '0') ?? 0;
    final seconds = int.tryParse(match.group(3) ?? '0') ?? 0;
    
    if (hours > 0) {
      return '$hours:${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
    } else {
      return '$minutes:${seconds.toString().padLeft(2, '0')}';
    }
  }
}

class YoutubeException implements Exception {
  final String message;
  
  const YoutubeException(this.message);
  
  @override
  String toString() => 'YoutubeException: $message';
}