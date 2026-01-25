import 'package:flutter_test/flutter_test.dart';
import 'package:letscook/core/models/user_model.dart';

void main() {
  group('User Model Tests', () {
    test('should create user with valid data', () {
      final user = User(
        id: 'test_id',
        email: 'test@example.com',
        name: 'Test User',
        createdAt: DateTime.now(),
        preferences: const UserPreferences(),
      );

      expect(user.id, 'test_id');
      expect(user.email, 'test@example.com');
      expect(user.name, 'Test User');
      expect(user.isPremium, false);
    });

    test('should serialize to JSON correctly', () {
      final user = User(
        id: 'test_id',
        email: 'test@example.com',
        name: 'Test User',
        createdAt: DateTime(2024, 1, 1),
        preferences: const UserPreferences(),
      );

      final json = user.toJson();

      expect(json['id'], 'test_id');
      expect(json['email'], 'test@example.com');
      expect(json['name'], 'Test User');
      expect(json['isPremium'], false);
    });

    test('should deserialize from JSON correctly', () {
      final json = {
        'id': 'test_id',
        'email': 'test@example.com',
        'name': 'Test User',
        'isPremium': true,
        'createdAt': '2024-01-01T00:00:00.000Z',
        'preferences': {
          'dietaryRestrictions': ['vegetarian'],
          'favoritesCuisines': ['Italian'],
          'notificationsEnabled': true,
          'preferredUnits': 'metric',
        },
      };

      final user = User.fromJson(json);

      expect(user.id, 'test_id');
      expect(user.email, 'test@example.com');
      expect(user.name, 'Test User');
      expect(user.isPremium, true);
      expect(user.preferences.dietaryRestrictions, ['vegetarian']);
    });
  });

  group('UserPreferences Tests', () {
    test('should create preferences with default values', () {
      const preferences = UserPreferences();

      expect(preferences.dietaryRestrictions, isEmpty);
      expect(preferences.favoritesCuisines, isEmpty);
      expect(preferences.notificationsEnabled, true);
      expect(preferences.preferredUnits, 'metric');
    });

    test('should serialize and deserialize correctly', () {
      const preferences = UserPreferences(
        dietaryRestrictions: ['vegan', 'gluten-free'],
        favoritesCuisines: ['Italian', 'Mexican'],
        notificationsEnabled: false,
        preferredUnits: 'imperial',
      );

      final json = preferences.toJson();
      final restored = UserPreferences.fromJson(json);

      expect(restored.dietaryRestrictions, ['vegan', 'gluten-free']);
      expect(restored.favoritesCuisines, ['Italian', 'Mexican']);
      expect(restored.notificationsEnabled, false);
      expect(restored.preferredUnits, 'imperial');
    });
  });
}