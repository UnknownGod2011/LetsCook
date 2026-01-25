import 'package:flutter/material.dart';
import '../core/models/recipe_model.dart';
import '../core/models/community_model.dart';
import '../data/dummy_data.dart';
import '../core/constants/app_constants.dart';

class AppState extends ChangeNotifier {
  // Data
  final List<Recipe> _recipes = List.from(DummyData.recipes);
  final List<CommunityPost> _communityPosts = List.from(DummyData.communityPosts);
  final List<CommunityPost> _savedPosts = [];
  
  // Getters
  List<Recipe> get recipes => _recipes;
  List<CommunityPost> get communityPosts => _communityPosts;
  List<CommunityPost> get savedPosts => _savedPosts;
  List<CommunityPost> get likedPosts => _communityPosts.where((p) => p.isLiked).toList();
  
  // User Info
  String get userName => AppConstants.dummyUserName;
  String get userImage => AppConstants.dummyUserImage;

  // Actions
  void toggleLike(String postId) {
    final index = _communityPosts.indexWhere((p) => p.id == postId);
    if (index != -1) {
      final post = _communityPosts[index];
      _communityPosts[index] = post.copyWith(
        isLiked: !post.isLiked,
        likes: post.isLiked ? post.likes - 1 : post.likes + 1,
      );
      notifyListeners();
    }
  }

  void toggleSave(String postId) {
    final index = _communityPosts.indexWhere((p) => p.id == postId);
    if (index != -1) {
      final post = _communityPosts[index];
      final newStatus = !post.isSaved;
      
      _communityPosts[index] = post.copyWith(isSaved: newStatus);
      
      if (newStatus) {
        _savedPosts.add(_communityPosts[index]);
      } else {
        _savedPosts.removeWhere((p) => p.id == postId);
      }
      notifyListeners();
    }
  }

  void addPost(CommunityPost post) {
    _communityPosts.insert(0, post);
    notifyListeners();
  }
}
