import '../models/grocery.dart';

class MealIngredient {
  final String name;
  final String quantity;
  final GroceryCategory category;
  final String image;

  MealIngredient({
    required this.name,
    required this.quantity,
    required this.category,
    required this.image,
  });
}

final Map<String, List<MealIngredient>> MEAL_INGREDIENTS = {
  'berry-smoothie-bowl': [
    MealIngredient(
      name: 'Blueberries',
      quantity: '100g',
      category: GroceryCategory.fruits,
      image: 'https://images.unsplash.com/photo-1498557850523-fd3d118b962e?w=200&h=200&fit=crop',
    ),
    MealIngredient(
      name: 'Strawberries',
      quantity: '80g',
      category: GroceryCategory.fruits,
      image: 'https://images.unsplash.com/photo-1464965911861-746a04b4bca6?w=200&h=200&fit=crop',
    ),
    MealIngredient(
      name: 'Greek Yogurt',
      quantity: '200g',
      category: GroceryCategory.dairy,
      image: 'https://images.unsplash.com/photo-1488477181946-6428a0291777?w=200&h=200&fit=crop',
    ),
    MealIngredient(
      name: 'Granola',
      quantity: '50g',
      category: GroceryCategory.snacks,
      image: 'https://images.unsplash.com/photo-1526318896980-cf78c088247c?w=200&h=200&fit=crop',
    ),
    MealIngredient(
      name: 'Honey',
      quantity: '1 tbsp',
      category: GroceryCategory.essentials,
      image: 'https://uploadthingy.s3.us-west-1.amazonaws.com/9VmfZ9tjfif9AzhB85zFgj/images.jpg',
    ),
  ],
  'avocado-toast': [
    MealIngredient(
      name: 'Avocado',
      quantity: '1 piece',
      category: GroceryCategory.fruits,
      image: 'https://images.unsplash.com/photo-1523049673857-eb18f1d7b578?w=200&h=200&fit=crop',
    ),
    MealIngredient(
      name: 'Whole Wheat Bread',
      quantity: '2 slices',
      category: GroceryCategory.carbs,
      image: 'https://images.unsplash.com/photo-1509440159596-0249088772ff?w=200&h=200&fit=crop',
    ),
    MealIngredient(
      name: 'Eggs',
      quantity: '2 pieces',
      category: GroceryCategory.proteins,
      image: 'https://images.unsplash.com/photo-1582722872445-44dc5f7e3c8f?w=200&h=200&fit=crop',
    ),
    MealIngredient(
      name: 'Cherry Tomatoes',
      quantity: '50g',
      category: GroceryCategory.vegetables,
      image: 'https://images.unsplash.com/photo-1546094096-0df4bcaaa337?w=200&h=200&fit=crop',
    ),
  ],
  // Add more meals as needed - this is a sample
  'grilled-salmon-salad': [
    MealIngredient(
      name: 'Salmon Fillet',
      quantity: '200g',
      category: GroceryCategory.seafood,
      image: 'https://images.unsplash.com/photo-1485704686097-ed47f7263ca4?w=200&h=200&fit=crop',
    ),
    MealIngredient(
      name: 'Mixed Greens',
      quantity: '100g',
      category: GroceryCategory.vegetables,
      image: 'https://images.unsplash.com/photo-1576045057995-568f588f82fb?w=200&h=200&fit=crop',
    ),
    MealIngredient(
      name: 'Cherry Tomatoes',
      quantity: '80g',
      category: GroceryCategory.vegetables,
      image: 'https://images.unsplash.com/photo-1546094096-0df4bcaaa337?w=200&h=200&fit=crop',
    ),
    MealIngredient(
      name: 'Avocado',
      quantity: '1/2 piece',
      category: GroceryCategory.fruits,
      image: 'https://images.unsplash.com/photo-1523049673857-eb18f1d7b578?w=200&h=200&fit=crop',
    ),
    MealIngredient(
      name: 'Olive Oil',
      quantity: '2 tbsp',
      category: GroceryCategory.condiments,
      image: 'https://images.unsplash.com/photo-1474979266404-7eaacbcd87c5?w=200&h=200&fit=crop',
    ),
  ],
  // Add remaining meals from the TypeScript code...
};

