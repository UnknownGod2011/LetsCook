import 'package:flutter_test/flutter_test.dart';
import 'package:letscook/core/models/community_model.dart';
import 'package:letscook/core/models/recipe_model.dart';

void main() {
  group('CommunityPost Model Tests', () {
    late Recipe testRecipe;
    late CommunityPost testPost;
    late List<Comment> testComments;

    setUp(() {
      testRecipe = Recipe(
        id: 'recipe_1',
        name: 'Test Recipe',
        description: 'A test recipe',
        imageUrl: 'https://example.com/recipe.jpg',
        ingredients: ['ingredient1', 'ingredient2'],
        steps: [
          const CookingStep(
            stepNumber: 1,
            instruction: 'Test step',
            cookingTime: Duration(minutes: 5),
          ),
        ],
        nutritionalInfo: const NutritionalInfo(
          calories: 200,
          protein: 10.0,
          carbs: 20.0,
          fat: 5.0,
          fiber: 3.0,
          highlights: ['Healthy'],
        ),
        source: RecipeSource.community,
        createdAt: DateTime(2024, 1, 1),
        authorName: 'Recipe Author',
        durationMinutes: 30,
        servings: 2,
        cuisine: 'Test Cuisine',
      );

      testComments = [
        Comment(
          id: 'comment_1',
          postId: 'post_1',
          authorId: 'user_1',
          authorName: 'Commenter 1',
          content: 'Great recipe!',
          createdAt: DateTime(2024, 1, 2),
        ),
      ];

      testPost = CommunityPost(
        id: 'post_1',
        authorId: 'user_1',
        authorName: 'Post Author',
        recipe: testRecipe,
        caption: 'Check out my recipe!',
        imageUrls: ['https://example.com/post1.jpg'],
        likes: 10,
        comments: 5,
        shares: 2,
        isLiked: true,
        isSaved: false,
        createdAt: DateTime(2024, 1, 1),
        commentsList: testComments,
      );
    });

    test('should create community post with valid data', () {
      expect(testPost.id, 'post_1');
      expect(testPost.authorId, 'user_1');
      expect(testPost.authorName, 'Post Author');
      expect(testPost.recipe.id, 'recipe_1');
      expect(testPost.likes, 10);
      expect(testPost.isLiked, true);
      expect(testPost.isSaved, false);
      expect(testPost.commentsList, hasLength(1));
    });

    test('should serialize to JSON correctly', () {
      final json = testPost.toJson();

      expect(json['id'], 'post_1');
      expect(json['authorId'], 'user_1');
      expect(json['authorName'], 'Post Author');
      expect(json['caption'], 'Check out my recipe!');
      expect(json['likes'], 10);
      expect(json['comments'], 5);
      expect(json['shares'], 2);
      expect(json['isLiked'], true);
      expect(json['isSaved'], false);
      expect(json['recipe'], isA<Map<String, dynamic>>());
      expect(json['commentsList'], hasLength(1));
    });

    test('should deserialize from JSON correctly', () {
      final json = {
        'id': 'post_2',
        'authorId': 'user_2',
        'authorName': 'Test Author',
        'authorImageUrl': 'https://example.com/avatar.jpg',
        'recipe': {
          'id': 'recipe_2',
          'name': 'JSON Recipe',
          'description': 'From JSON',
          'imageUrl': 'https://example.com/recipe2.jpg',
          'ingredients': ['test'],
          'steps': [],
          'nutritionalInfo': {
            'calories': 100,
            'protein': 5.0,
            'carbs': 10.0,
            'fat': 2.0,
            'fiber': 1.0,
            'highlights': [],
          },
          'source': 'community',
          'createdAt': '2024-01-01T00:00:00.000Z',
          'authorName': 'Recipe Author',
          'durationMinutes': 15,
          'servings': 1,
          'cuisine': 'Test',
        },
        'caption': 'Test caption',
        'imageUrls': ['https://example.com/image1.jpg'],
        'likes': 15,
        'comments': 3,
        'shares': 1,
        'isLiked': false,
        'isSaved': true,
        'createdAt': '2024-01-01T00:00:00.000Z',
        'commentsList': [],
      };

      final post = CommunityPost.fromJson(json);

      expect(post.id, 'post_2');
      expect(post.authorId, 'user_2');
      expect(post.authorName, 'Test Author');
      expect(post.authorImageUrl, 'https://example.com/avatar.jpg');
      expect(post.recipe.name, 'JSON Recipe');
      expect(post.likes, 15);
      expect(post.isLiked, false);
      expect(post.isSaved, true);
    });

    test('should handle copyWith correctly', () {
      final updatedPost = testPost.copyWith(
        likes: 20,
        isLiked: false,
        caption: 'Updated caption',
      );

      expect(updatedPost.likes, 20);
      expect(updatedPost.isLiked, false);
      expect(updatedPost.caption, 'Updated caption');
      expect(updatedPost.id, testPost.id); // unchanged
      expect(updatedPost.authorId, testPost.authorId); // unchanged
    });
  });

  group('Comment Model Tests', () {
    late Comment testComment;

    setUp(() {
      testComment = Comment(
        id: 'comment_1',
        postId: 'post_1',
        authorId: 'user_1',
        authorName: 'Commenter',
        content: 'This looks delicious!',
        createdAt: DateTime(2024, 1, 1),
        likes: 5,
        isLiked: true,
        replies: [
          Comment(
            id: 'reply_1',
            postId: 'post_1',
            authorId: 'user_2',
            authorName: 'Replier',
            content: 'I agree!',
            createdAt: DateTime(2024, 1, 2),
          ),
        ],
      );
    });

    test('should create comment with valid data', () {
      expect(testComment.id, 'comment_1');
      expect(testComment.postId, 'post_1');
      expect(testComment.authorId, 'user_1');
      expect(testComment.authorName, 'Commenter');
      expect(testComment.content, 'This looks delicious!');
      expect(testComment.likes, 5);
      expect(testComment.isLiked, true);
      expect(testComment.replies, hasLength(1));
    });

    test('should serialize to JSON correctly', () {
      final json = testComment.toJson();

      expect(json['id'], 'comment_1');
      expect(json['postId'], 'post_1');
      expect(json['authorId'], 'user_1');
      expect(json['authorName'], 'Commenter');
      expect(json['content'], 'This looks delicious!');
      expect(json['likes'], 5);
      expect(json['isLiked'], true);
      expect(json['replies'], hasLength(1));
    });

    test('should deserialize from JSON correctly', () {
      final json = {
        'id': 'comment_2',
        'postId': 'post_2',
        'authorId': 'user_2',
        'authorName': 'Test Commenter',
        'authorImageUrl': 'https://example.com/avatar.jpg',
        'content': 'Great recipe!',
        'createdAt': '2024-01-01T00:00:00.000Z',
        'likes': 3,
        'isLiked': false,
        'replies': [],
      };

      final comment = Comment.fromJson(json);

      expect(comment.id, 'comment_2');
      expect(comment.postId, 'post_2');
      expect(comment.authorId, 'user_2');
      expect(comment.authorName, 'Test Commenter');
      expect(comment.authorImageUrl, 'https://example.com/avatar.jpg');
      expect(comment.content, 'Great recipe!');
      expect(comment.likes, 3);
      expect(comment.isLiked, false);
      expect(comment.replies, isEmpty);
    });

    test('should handle copyWith correctly', () {
      final updatedComment = testComment.copyWith(
        likes: 10,
        isLiked: false,
        content: 'Updated content',
      );

      expect(updatedComment.likes, 10);
      expect(updatedComment.isLiked, false);
      expect(updatedComment.content, 'Updated content');
      expect(updatedComment.id, testComment.id); // unchanged
      expect(updatedComment.postId, testComment.postId); // unchanged
    });
  });
}