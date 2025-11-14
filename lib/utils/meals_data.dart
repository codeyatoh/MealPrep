import '../models/stats.dart';

// Library of available meals that users can assign to days
final Map<String, MealLibraryItem> MEAL_LIBRARY = {
  // Breakfast options
  'berry-smoothie-bowl': MealLibraryItem(
    id: 'berry-smoothie-bowl',
    meal: MealData(
      type: MealType.breakfast,
      name: 'Berry Smoothie Bowl',
      image: 'https://images.unsplash.com/photo-1590301157890-4810ed352733?w=800&h=600&fit=crop',
      nutrition: Nutrition(calories: 420, protein: 28, fats: 12, carbs: 52),
    ),
  ),
  'avocado-toast': MealLibraryItem(
    id: 'avocado-toast',
    meal: MealData(
      type: MealType.breakfast,
      name: 'Avocado Toast with Eggs',
      image: 'https://images.unsplash.com/photo-1525351484163-7529414344d8?w=800&h=600&fit=crop',
      nutrition: Nutrition(calories: 450, protein: 24, fats: 22, carbs: 38),
    ),
  ),
  'protein-pancakes': MealLibraryItem(
    id: 'protein-pancakes',
    meal: MealData(
      type: MealType.breakfast,
      name: 'Protein Pancakes',
      image: 'https://images.unsplash.com/photo-1528207776546-365bb710ee93?w=800&h=600&fit=crop',
      nutrition: Nutrition(calories: 480, protein: 32, fats: 16, carbs: 54),
    ),
  ),
  'greek-yogurt-parfait': MealLibraryItem(
    id: 'greek-yogurt-parfait',
    meal: MealData(
      type: MealType.breakfast,
      name: 'Greek Yogurt Parfait',
      image: 'https://images.unsplash.com/photo-1488477181946-6428a0291777?w=800&h=600&fit=crop',
      nutrition: Nutrition(calories: 380, protein: 26, fats: 12, carbs: 42),
    ),
  ),
  'oatmeal-berries': MealLibraryItem(
    id: 'oatmeal-berries',
    meal: MealData(
      type: MealType.breakfast,
      name: 'Oatmeal with Berries',
      image: 'https://images.unsplash.com/photo-1517673132405-a56a62b18caf?w=800&h=600&fit=crop',
      nutrition: Nutrition(calories: 420, protein: 22, fats: 14, carbs: 62),
    ),
  ),
  'veggie-omelet': MealLibraryItem(
    id: 'veggie-omelet',
    meal: MealData(
      type: MealType.breakfast,
      name: 'Veggie Omelet',
      image: 'https://images.unsplash.com/photo-1525351484163-7529414344d8?w=800&h=600&fit=crop',
      nutrition: Nutrition(calories: 460, protein: 30, fats: 26, carbs: 32),
    ),
  ),
  'protein-waffles': MealLibraryItem(
    id: 'protein-waffles',
    meal: MealData(
      type: MealType.breakfast,
      name: 'Protein Waffles',
      image: 'https://images.unsplash.com/photo-1562376552-0d160a2f238d?w=800&h=600&fit=crop',
      nutrition: Nutrition(calories: 500, protein: 34, fats: 18, carbs: 58),
    ),
  ),
  // Lunch options
  'grilled-salmon-salad': MealLibraryItem(
    id: 'grilled-salmon-salad',
    meal: MealData(
      type: MealType.lunch,
      name: 'Grilled Salmon Salad',
      image: 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=800&h=600&fit=crop',
      nutrition: Nutrition(calories: 580, protein: 45, fats: 28, carbs: 35),
    ),
  ),
  'turkey-wrap': MealLibraryItem(
    id: 'turkey-wrap',
    meal: MealData(
      type: MealType.lunch,
      name: 'Turkey Wrap with Veggies',
      image: 'https://images.unsplash.com/photo-1626700051175-6818013e1d4f?w=800&h=600&fit=crop',
      nutrition: Nutrition(calories: 520, protein: 38, fats: 18, carbs: 48),
    ),
  ),
  'tuna-poke-bowl': MealLibraryItem(
    id: 'tuna-poke-bowl',
    meal: MealData(
      type: MealType.lunch,
      name: 'Tuna Poke Bowl',
      image: 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=800&h=600&fit=crop',
      nutrition: Nutrition(calories: 560, protein: 42, fats: 20, carbs: 58),
    ),
  ),
  'shrimp-caesar': MealLibraryItem(
    id: 'shrimp-caesar',
    meal: MealData(
      type: MealType.lunch,
      name: 'Shrimp Caesar Salad',
      image: 'https://images.unsplash.com/photo-1546793665-c74683f339c1?w=800&h=600&fit=crop',
      nutrition: Nutrition(calories: 540, protein: 40, fats: 26, carbs: 38),
    ),
  ),
  'chicken-burrito-bowl': MealLibraryItem(
    id: 'chicken-burrito-bowl',
    meal: MealData(
      type: MealType.lunch,
      name: 'Chicken Burrito Bowl',
      image: 'https://images.unsplash.com/photo-1626700051175-6818013e1d4f?w=800&h=600&fit=crop',
      nutrition: Nutrition(calories: 640, protein: 48, fats: 24, carbs: 68),
    ),
  ),
  'grilled-steak-salad': MealLibraryItem(
    id: 'grilled-steak-salad',
    meal: MealData(
      type: MealType.lunch,
      name: 'Grilled Steak Salad',
      image: 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=800&h=600&fit=crop',
      nutrition: Nutrition(calories: 620, protein: 52, fats: 32, carbs: 38),
    ),
  ),
  'mediterranean-bowl': MealLibraryItem(
    id: 'mediterranean-bowl',
    meal: MealData(
      type: MealType.lunch,
      name: 'Mediterranean Bowl',
      image: 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=800&h=600&fit=crop',
      nutrition: Nutrition(calories: 580, protein: 38, fats: 24, carbs: 62),
    ),
  ),
  // Dinner options
  'chicken-quinoa-bowl': MealLibraryItem(
    id: 'chicken-quinoa-bowl',
    meal: MealData(
      type: MealType.dinner,
      name: 'Chicken Quinoa Bowl',
      image: 'https://images.unsplash.com/photo-1546793665-c74683f339c1?w=800&h=600&fit=crop',
      nutrition: Nutrition(calories: 650, protein: 52, fats: 22, carbs: 68),
    ),
  ),
  'beef-stir-fry': MealLibraryItem(
    id: 'beef-stir-fry',
    meal: MealData(
      type: MealType.dinner,
      name: 'Beef Stir Fry',
      image: 'https://images.unsplash.com/photo-1603133872878-684f208fb84b?w=800&h=600&fit=crop',
      nutrition: Nutrition(calories: 680, protein: 48, fats: 32, carbs: 52),
    ),
  ),
  'grilled-chicken-breast': MealLibraryItem(
    id: 'grilled-chicken-breast',
    meal: MealData(
      type: MealType.dinner,
      name: 'Grilled Chicken Breast',
      image: 'https://images.unsplash.com/photo-1598103442097-8b74394b95c6?w=800&h=600&fit=crop',
      nutrition: Nutrition(calories: 620, protein: 55, fats: 24, carbs: 48),
    ),
  ),
  'baked-cod-vegetables': MealLibraryItem(
    id: 'baked-cod-vegetables',
    meal: MealData(
      type: MealType.dinner,
      name: 'Baked Cod with Vegetables',
      image: 'https://images.unsplash.com/photo-1519708227418-c8fd9a32b7a2?w=800&h=600&fit=crop',
      nutrition: Nutrition(calories: 590, protein: 46, fats: 22, carbs: 52),
    ),
  ),
  'salmon-sweet-potato': MealLibraryItem(
    id: 'salmon-sweet-potato',
    meal: MealData(
      type: MealType.dinner,
      name: 'Salmon with Sweet Potato',
      image: 'https://images.unsplash.com/photo-1467003909585-2f8a72700288?w=800&h=600&fit=crop',
      nutrition: Nutrition(calories: 680, protein: 50, fats: 28, carbs: 58),
    ),
  ),
  'pasta-chicken': MealLibraryItem(
    id: 'pasta-chicken',
    meal: MealData(
      type: MealType.dinner,
      name: 'Pasta with Chicken',
      image: 'https://images.unsplash.com/photo-1621996346565-e3dbc646d9a9?w=800&h=600&fit=crop',
      nutrition: Nutrition(calories: 720, protein: 45, fats: 28, carbs: 78),
    ),
  ),
  'roasted-chicken-thighs': MealLibraryItem(
    id: 'roasted-chicken-thighs',
    meal: MealData(
      type: MealType.dinner,
      name: 'Roasted Chicken Thighs',
      image: 'https://images.unsplash.com/photo-1598103442097-8b74394b95c6?w=800&h=600&fit=crop',
      nutrition: Nutrition(calories: 660, protein: 54, fats: 30, carbs: 48),
    ),
  ),
};

// Helper class for meal library items
class MealLibraryItem {
  final String id;
  final MealData meal;

  MealLibraryItem({
    required this.id,
    required this.meal,
  });
}

// Meal data without id and timestamp
class MealData {
  final MealType type;
  final String name;
  final String image;
  final Nutrition nutrition;

  MealData({
    required this.type,
    required this.name,
    required this.image,
    required this.nutrition,
  });
}

// Default meal assignments for the week
final Map<String, String> DEFAULT_MEAL_ASSIGNMENTS = {
  // Monday
  'mon-1': 'berry-smoothie-bowl',
  'mon-2': 'grilled-salmon-salad',
  'mon-3': 'chicken-quinoa-bowl',
  // Tuesday
  'tue-1': 'avocado-toast',
  'tue-2': 'turkey-wrap',
  'tue-3': 'beef-stir-fry',
  // Wednesday
  'wed-1': 'protein-pancakes',
  'wed-2': 'tuna-poke-bowl',
  'wed-3': 'grilled-chicken-breast',
  // Thursday
  'thu-1': 'greek-yogurt-parfait',
  'thu-2': 'shrimp-caesar',
  'thu-3': 'baked-cod-vegetables',
  // Friday
  'fri-1': 'oatmeal-berries',
  'fri-2': 'chicken-burrito-bowl',
  'fri-3': 'salmon-sweet-potato',
  // Saturday
  'sat-1': 'veggie-omelet',
  'sat-2': 'grilled-steak-salad',
  'sat-3': 'pasta-chicken',
  // Sunday
  'sun-1': 'protein-waffles',
  'sun-2': 'mediterranean-bowl',
  'sun-3': 'roasted-chicken-thighs',
};

MealData? getMealFromLibrary(String mealLibraryId) {
  return MEAL_LIBRARY[mealLibraryId]?.meal;
}

List<MealLibraryItem> getAllLibraryMeals() {
  return MEAL_LIBRARY.values.toList();
}

List<MealLibraryItem> getMealsByType(MealType type) {
  return MEAL_LIBRARY.values
      .where((item) => item.meal.type == type)
      .toList();
}
