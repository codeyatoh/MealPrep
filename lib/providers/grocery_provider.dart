import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/grocery.dart';
import '../utils/meal_ingredients.dart';

const String _storageKey = 'mealprep_grocery_data';

class GroceryProvider extends ChangeNotifier {
  GroceryData _groceryData = GroceryData(
    items: [],
    settings: GroceryGenerationSettings(
      autoGenerate: true,
      generationDay: 'sunday',
    ),
  );

  GroceryData get groceryData => _groceryData;

  GroceryProvider() {
    _loadData();
    _checkAutoGenerate();
  }

  void _checkAutoGenerate() async {
    if (!_groceryData.settings.autoGenerate) return;

    final today = DateTime.now();
    final dayOfWeek = _getDayOfWeek(today.weekday);
    
    if (dayOfWeek == _groceryData.settings.generationDay) {
      final lastGenerated = _groceryData.settings.lastGenerated;
      final todayStr = today.toIso8601String().split('T')[0];
      
      if (lastGenerated != todayStr) {
        // Auto-generate will be triggered when meal assignments are available
        // This is handled by the StatsProvider listener
      }
    }
  }

  String _getDayOfWeek(int weekday) {
    const days = ['sunday', 'monday', 'tuesday', 'wednesday', 'thursday', 'friday', 'saturday'];
    return days[weekday % 7];
  }

  Future<void> _loadData() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final stored = prefs.getString(_storageKey);
      if (stored != null) {
        final json = jsonDecode(stored) as Map<String, dynamic>;
        _groceryData = GroceryData.fromJson(json);
        notifyListeners();
      }
    } catch (e) {
      debugPrint('Error loading grocery data: $e');
    }
  }

  Future<void> _saveData() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(
        _storageKey,
        jsonEncode(_groceryData.toJson()),
      );
    } catch (e) {
      debugPrint('Error saving grocery data: $e');
    }
  }

  void togglePurchased(String itemId) {
    _groceryData = _groceryData.copyWith(
      items: _groceryData.items.map((item) {
        if (item.id == itemId) {
          return item.copyWith(isPurchased: !item.isPurchased);
        }
        return item;
      }).toList(),
    );
    notifyListeners();
    _saveData();
  }

  void generateGroceryList(Map<String, String> mealAssignments) {
    final ingredientMap = <String, GroceryItem>{};

    mealAssignments.values.forEach((mealId) {
      final ingredients = MEAL_INGREDIENTS[mealId];
      if (ingredients == null) return;

      ingredients.forEach((ingredient) {
        final key = ingredient.name.toLowerCase();
        if (!ingredientMap.containsKey(key)) {
          ingredientMap[key] = GroceryItem(
            id: 'auto-${DateTime.now().millisecondsSinceEpoch}-${ingredientMap.length}',
            name: ingredient.name,
            quantity: ingredient.quantity,
            category: ingredient.category,
            image: ingredient.image,
            isCustom: false,
            mealSource: mealId,
          );
        }
      });
    });

    _groceryData = _groceryData.copyWith(
      items: ingredientMap.values.toList(),
      settings: _groceryData.settings.copyWith(
        lastGenerated: DateTime.now().toIso8601String().split('T')[0],
      ),
    );
    notifyListeners();
    _saveData();
  }

  void updateSettings(GroceryGenerationSettings settings) {
    _groceryData = _groceryData.copyWith(settings: settings);
    notifyListeners();
    _saveData();
  }

  void clearPurchasedItems() {
    _groceryData = _groceryData.copyWith(
      items: _groceryData.items.where((item) => !item.isPurchased).toList(),
    );
    notifyListeners();
    _saveData();
  }
}

