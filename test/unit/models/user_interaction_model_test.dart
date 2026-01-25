import 'package:flutter_test/flutter_test.dart';
import 'package:letscook/core/models/user_interaction_model.dart';

void main() {
  group('UserInteraction Model Tests', () {
    late UserInteraction testInteraction;

    setUp(() {
      testInteraction = UserInteraction(
        id: 'interaction_1',
        userId: 'user_1',
        targetId: 'recipe_1',
        type: InteractionType.like,
        createdAt: DateTime(2024, 1, 1),
        metadata: {'source': 'home_feed'},
      );
    });

    test('should create user interaction with valid data', () {
      expect(testInteraction.id, 'interaction_1');
      expect(testInteraction.userId, 'user_1');
      expect(testInteraction.targetId, 'recipe_1');
      expect(testInteraction.type, InteractionType.like);
      expect(testInteraction.metadata, {'source': 'home_feed'});
    });

    test('should serialize to JSON correctly', () {
      final json = testInteraction.toJson();

      expect(json['id'], 'interaction_1');
      expect(json['userId'], 'user_1');
      expect(json['targetId'], 'recipe_1');
      expect(json['type'], 'like');
      expect(json['createdAt'], '2024-01-01T00:00:00.000');
      expect(json['metadata'], {'source': 'home_feed'});
    });

    test('should deserialize from JSON correctly', () {
      final json = {
        'id': 'interaction_2',
        'userId': 'user_2',
        'targetId': 'recipe_2',
        'type': 'save',
        'createdAt': '2024-01-02T00:00:00.000Z',
        'metadata': {'source': 'search'},
      };

      final interaction = UserInteraction.fromJson(json);

      expect(interaction.id, 'interaction_2');
      expect(interaction.userId, 'user_2');
      expect(interaction.targetId, 'recipe_2');
      expect(interaction.type, InteractionType.save);
      expect(interaction.metadata, {'source': 'search'});
    });

    test('should handle copyWith correctly', () {
      final updatedInteraction = testInteraction.copyWith(
        type: InteractionType.save,
        metadata: {'source': 'profile'},
      );

      expect(updatedInteraction.type, InteractionType.save);
      expect(updatedInteraction.metadata, {'source': 'profile'});
      expect(updatedInteraction.id, testInteraction.id); // unchanged
      expect(updatedInteraction.userId, testInteraction.userId); // unchanged
    });

    test('should handle unknown interaction type gracefully', () {
      final json = {
        'id': 'interaction_3',
        'userId': 'user_3',
        'targetId': 'recipe_3',
        'type': 'unknown_type',
        'createdAt': '2024-01-03T00:00:00.000Z',
      };

      final interaction = UserInteraction.fromJson(json);

      expect(interaction.type, InteractionType.like); // fallback to like
    });
  });

  group('UserInteractionSummary Model Tests', () {
    late UserInteractionSummary testSummary;

    setUp(() {
      testSummary = const UserInteractionSummary(
        targetId: 'recipe_1',
        likes: 25,
        saves: 10,
        shares: 5,
        comments: 8,
        views: 100,
        cooks: 15,
        averageRating: 4.5,
        isLikedByUser: true,
        isSavedByUser: false,
        isCookedByUser: true,
        userRating: 5.0,
      );
    });

    test('should create user interaction summary with valid data', () {
      expect(testSummary.targetId, 'recipe_1');
      expect(testSummary.likes, 25);
      expect(testSummary.saves, 10);
      expect(testSummary.shares, 5);
      expect(testSummary.comments, 8);
      expect(testSummary.views, 100);
      expect(testSummary.cooks, 15);
      expect(testSummary.averageRating, 4.5);
      expect(testSummary.isLikedByUser, true);
      expect(testSummary.isSavedByUser, false);
      expect(testSummary.isCookedByUser, true);
      expect(testSummary.userRating, 5.0);
    });

    test('should create summary with default values', () {
      const summary = UserInteractionSummary(targetId: 'recipe_2');

      expect(summary.targetId, 'recipe_2');
      expect(summary.likes, 0);
      expect(summary.saves, 0);
      expect(summary.shares, 0);
      expect(summary.comments, 0);
      expect(summary.views, 0);
      expect(summary.cooks, 0);
      expect(summary.averageRating, 0.0);
      expect(summary.isLikedByUser, false);
      expect(summary.isSavedByUser, false);
      expect(summary.isCookedByUser, false);
      expect(summary.userRating, null);
    });

    test('should serialize to JSON correctly', () {
      final json = testSummary.toJson();

      expect(json['targetId'], 'recipe_1');
      expect(json['likes'], 25);
      expect(json['saves'], 10);
      expect(json['shares'], 5);
      expect(json['comments'], 8);
      expect(json['views'], 100);
      expect(json['cooks'], 15);
      expect(json['averageRating'], 4.5);
      expect(json['isLikedByUser'], true);
      expect(json['isSavedByUser'], false);
      expect(json['isCookedByUser'], true);
      expect(json['userRating'], 5.0);
    });

    test('should deserialize from JSON correctly', () {
      final json = {
        'targetId': 'recipe_2',
        'likes': 30,
        'saves': 12,
        'shares': 3,
        'comments': 6,
        'views': 150,
        'cooks': 20,
        'averageRating': 4.2,
        'isLikedByUser': false,
        'isSavedByUser': true,
        'isCookedByUser': false,
        'userRating': 4.0,
      };

      final summary = UserInteractionSummary.fromJson(json);

      expect(summary.targetId, 'recipe_2');
      expect(summary.likes, 30);
      expect(summary.saves, 12);
      expect(summary.averageRating, 4.2);
      expect(summary.isLikedByUser, false);
      expect(summary.isSavedByUser, true);
      expect(summary.userRating, 4.0);
    });

    test('should handle copyWith correctly', () {
      final updatedSummary = testSummary.copyWith(
        likes: 30,
        isLikedByUser: false,
        userRating: 4.0,
      );

      expect(updatedSummary.likes, 30);
      expect(updatedSummary.isLikedByUser, false);
      expect(updatedSummary.userRating, 4.0);
      expect(updatedSummary.targetId, testSummary.targetId); // unchanged
      expect(updatedSummary.saves, testSummary.saves); // unchanged
    });
  });

  group('InteractionType Enum Tests', () {
    test('should have all expected interaction types', () {
      expect(InteractionType.values, hasLength(7));
      expect(InteractionType.values, contains(InteractionType.like));
      expect(InteractionType.values, contains(InteractionType.save));
      expect(InteractionType.values, contains(InteractionType.share));
      expect(InteractionType.values, contains(InteractionType.comment));
      expect(InteractionType.values, contains(InteractionType.view));
      expect(InteractionType.values, contains(InteractionType.cook));
      expect(InteractionType.values, contains(InteractionType.rate));
    });

    test('should have correct string names', () {
      expect(InteractionType.like.name, 'like');
      expect(InteractionType.save.name, 'save');
      expect(InteractionType.share.name, 'share');
      expect(InteractionType.comment.name, 'comment');
      expect(InteractionType.view.name, 'view');
      expect(InteractionType.cook.name, 'cook');
      expect(InteractionType.rate.name, 'rate');
    });
  });
}