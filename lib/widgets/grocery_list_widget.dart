import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class GroceryListWidget extends StatefulWidget {
  final List<String> ingredients;
  final String title;
  final VoidCallback? onAllChecked;

  const GroceryListWidget({
    super.key,
    required this.ingredients,
    this.title = 'Grocery List',
    this.onAllChecked,
  });

  @override
  State<GroceryListWidget> createState() => _GroceryListWidgetState();
}

class _GroceryListWidgetState extends State<GroceryListWidget> {
  late Map<String, bool> _checkedItems;
  late Map<String, GroceryCategory> _categorizedItems;

  @override
  void initState() {
    super.initState();
    _checkedItems = {for (String item in widget.ingredients) item: false};
    _categorizedItems = _categorizeIngredients(widget.ingredients);
  }

  Map<String, GroceryCategory> _categorizeIngredients(List<String> ingredients) {
    final Map<String, List<String>> categories = {
      'Dairy': [],
      'Meat': [],
      'Pantry': [],
      'Produce': [],
      'Other': [],
    };

    for (String ingredient in ingredients) {
      final lowerIngredient = ingredient.toLowerCase();
      
      if (_isDairy(lowerIngredient)) {
        categories['Dairy']!.add(ingredient);
      } else if (_isMeat(lowerIngredient)) {
        categories['Meat']!.add(ingredient);
      } else if (_isProduce(lowerIngredient)) {
        categories['Produce']!.add(ingredient);
      } else if (_isPantry(lowerIngredient)) {
        categories['Pantry']!.add(ingredient);
      } else {
        categories['Other']!.add(ingredient);
      }
    }

    // Convert to GroceryCategory objects and filter out empty categories
    final Map<String, GroceryCategory> result = {};
    categories.forEach((categoryName, items) {
      if (items.isNotEmpty) {
        result[categoryName] = GroceryCategory(
          name: categoryName,
          items: items,
          icon: _getCategoryIcon(categoryName),
          color: _getCategoryColor(categoryName),
        );
      }
    });

    return result;
  }

  bool _isDairy(String ingredient) {
    final dairyKeywords = ['milk', 'cheese', 'butter', 'cream', 'yogurt', 'egg'];
    return dairyKeywords.any((keyword) => ingredient.contains(keyword));
  }

  bool _isMeat(String ingredient) {
    final meatKeywords = ['chicken', 'beef', 'pork', 'fish', 'turkey', 'bacon', 'ham', 'sausage', 'pancetta'];
    return meatKeywords.any((keyword) => ingredient.contains(keyword));
  }

  bool _isProduce(String ingredient) {
    final produceKeywords = ['tomato', 'onion', 'garlic', 'pepper', 'lettuce', 'spinach', 'carrot', 'potato', 'apple', 'banana', 'lemon', 'lime', 'herb', 'basil', 'parsley', 'cilantro'];
    return produceKeywords.any((keyword) => ingredient.contains(keyword));
  }

  bool _isPantry(String ingredient) {
    final pantryKeywords = ['flour', 'sugar', 'salt', 'pepper', 'oil', 'vinegar', 'pasta', 'rice', 'bread', 'spice', 'sauce', 'stock', 'broth'];
    return pantryKeywords.any((keyword) => ingredient.contains(keyword));
  }

  IconData _getCategoryIcon(String category) {
    switch (category) {
      case 'Dairy':
        return Icons.water_drop;
      case 'Meat':
        return Icons.set_meal;
      case 'Produce':
        return Icons.eco;
      case 'Pantry':
        return Icons.inventory_2;
      default:
        return Icons.shopping_basket;
    }
  }

  Color _getCategoryColor(String category) {
    switch (category) {
      case 'Dairy':
        return Colors.blue;
      case 'Meat':
        return Colors.red;
      case 'Produce':
        return Colors.green;
      case 'Pantry':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  void _toggleItem(String item) {
    setState(() {
      _checkedItems[item] = !_checkedItems[item]!;
    });

    // Check if all items are checked
    if (_checkedItems.values.every((checked) => checked)) {
      widget.onAllChecked?.call();
    }
  }

  int get _totalItems => widget.ingredients.length;
  int get _checkedCount => _checkedItems.values.where((checked) => checked).length;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with progress
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Theme.of(context).primaryColor.withOpacity(0.1),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.shopping_cart,
                      color: Theme.of(context).primaryColor,
                      size: 24,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        widget.title,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).primaryColor,
                        ),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Theme.of(context).primaryColor,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        '$_checkedCount/$_totalItems',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                // Progress bar
                Container(
                  height: 6,
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(3),
                  ),
                  child: FractionallySizedBox(
                    alignment: Alignment.centerLeft,
                    widthFactor: _totalItems > 0 ? _checkedCount / _totalItems : 0,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Theme.of(context).primaryColor,
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                  ),
                ).animate().scaleX(duration: 500.ms),
              ],
            ),
          ),

          // Categorized items
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: _categorizedItems.entries.map((entry) {
                final categoryName = entry.key;
                final category = entry.value;
                final categoryCheckedCount = category.items
                    .where((item) => _checkedItems[item] == true)
                    .length;

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Category header
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8, top: 16),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              color: category.color.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Icon(
                              category.icon,
                              color: category.color,
                              size: 16,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            categoryName,
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: Colors.grey[800],
                            ),
                          ),
                          const Spacer(),
                          if (categoryCheckedCount > 0)
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(
                                color: category.color.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                '$categoryCheckedCount/${category.items.length}',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                  color: category.color,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ).animate().slideX(begin: -0.2, end: 0).fadeIn(),

                    // Category items
                    ...category.items.asMap().entries.map((itemEntry) {
                      final index = itemEntry.key;
                      final item = itemEntry.value;
                      final isChecked = _checkedItems[item] ?? false;

                      return Container(
                        margin: const EdgeInsets.only(bottom: 8),
                        decoration: BoxDecoration(
                          color: isChecked 
                              ? category.color.withOpacity(0.05)
                              : Colors.grey[50],
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isChecked 
                                ? category.color.withOpacity(0.3)
                                : Colors.grey[200]!,
                            width: 1,
                          ),
                        ),
                        child: ListTile(
                          contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                          leading: Container(
                            padding: const EdgeInsets.all(2),
                            decoration: BoxDecoration(
                              color: category.color.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Icon(
                              category.icon,
                              color: category.color,
                              size: 16,
                            ),
                          ),
                          title: Text(
                            item,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              decoration: isChecked 
                                  ? TextDecoration.lineThrough
                                  : TextDecoration.none,
                              color: isChecked 
                                  ? Colors.grey[600]
                                  : Colors.grey[800],
                            ),
                          ),
                          trailing: GestureDetector(
                            onTap: () => _toggleItem(item),
                            child: Container(
                              width: 24,
                              height: 24,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: isChecked 
                                    ? category.color
                                    : Colors.transparent,
                                border: Border.all(
                                  color: isChecked 
                                      ? category.color
                                      : Colors.grey[400]!,
                                  width: 2,
                                ),
                              ),
                              child: isChecked
                                  ? const Icon(
                                      Icons.check,
                                      color: Colors.white,
                                      size: 16,
                                    )
                                  : null,
                            ),
                          ),
                          onTap: () => _toggleItem(item),
                        ),
                      ).animate(delay: (index * 50).ms).slideX(begin: 0.3, end: 0).fadeIn();
                    }),
                  ],
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}

class GroceryCategory {
  final String name;
  final List<String> items;
  final IconData icon;
  final Color color;

  const GroceryCategory({
    required this.name,
    required this.items,
    required this.icon,
    required this.color,
  });
}