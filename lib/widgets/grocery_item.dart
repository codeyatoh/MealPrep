import 'package:flutter/material.dart';
import '../models/grocery.dart';
import '../utils/app_text_styles.dart';

class GroceryItemWidget extends StatelessWidget {
  final String name;
  final String quantity;
  final GroceryCategory category;
  final String image;
  final bool isPurchased;
  final VoidCallback? onToggle;

  const GroceryItemWidget({
    super.key,
    required this.name,
    required this.quantity,
    required this.category,
    required this.image,
    this.isPurchased = false,
    this.onToggle,
  });

  IconData _getIcon() {
    switch (category) {
      case GroceryCategory.proteins:
        return Icons.egg;
      case GroceryCategory.seafood:
        return Icons.set_meal;
      case GroceryCategory.vegetables:
        return Icons.eco;
      case GroceryCategory.fruits:
        return Icons.apple;
      case GroceryCategory.carbs:
        return Icons.bakery_dining;
      case GroceryCategory.canned:
        return Icons.inventory;
      case GroceryCategory.dairy:
        return Icons.local_dining;
      case GroceryCategory.condiments:
        return Icons.opacity;
      case GroceryCategory.snacks:
        return Icons.cookie;
      case GroceryCategory.frozen:
        return Icons.ac_unit;
      case GroceryCategory.essentials:
        return Icons.star;
    }
  }

  Color _getCategoryColor() {
    switch (category) {
      case GroceryCategory.proteins:
        return Colors.red;
      case GroceryCategory.seafood:
        return Colors.blue;
      case GroceryCategory.vegetables:
        return Colors.green;
      case GroceryCategory.fruits:
        return Colors.orange;
      case GroceryCategory.carbs:
        return Colors.amber;
      case GroceryCategory.canned:
        return Colors.grey;
      case GroceryCategory.dairy:
        return Colors.blue;
      case GroceryCategory.condiments:
        return Colors.yellow;
      case GroceryCategory.snacks:
        return Colors.purple;
      case GroceryCategory.frozen:
        return Colors.cyan;
      case GroceryCategory.essentials:
        return Colors.pink;
    }
  }

  @override
  Widget build(BuildContext context) {
    final categoryColor = _getCategoryColor();
    final isSmallScreen = MediaQuery.of(context).size.width < 600;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(isSmallScreen ? 16 : 24),
        border: Border.all(
          color: isPurchased
              ? const Color(0xFFA8E6A1)
              : Colors.grey.shade100,
          width: 2,
        ),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: onToggle,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: isPurchased
                    ? const Color(0xFFA8E6A1)
                    : Colors.transparent,
                border: Border.all(
                  color: isPurchased
                      ? const Color(0xFFA8E6A1)
                      : Colors.grey.shade300,
                  width: 2,
                ),
                borderRadius: BorderRadius.circular(8),
              ),
              child: isPurchased
                  ? const Icon(
                      Icons.check,
                      color: Colors.white,
                      size: 16,
                    )
                  : null,
            ),
          ),
          const SizedBox(width: 12),
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              image: DecorationImage(
                image: NetworkImage(image),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: AppTextStyles.bold(
                    fontSize: 16,
                    color: isPurchased
                        ? Colors.grey.shade400
                        : const Color(0xFF222222),
                  ).copyWith(
                    decoration: isPurchased
                        ? TextDecoration.lineThrough
                        : TextDecoration.none,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  quantity,
                  style: AppTextStyles.light(
                    fontSize: 14,
                    color: isPurchased
                        ? Colors.grey.shade400
                        : Colors.grey.shade500,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: categoryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              _getIcon(),
              color: categoryColor,
              size: 18,
            ),
          ),
        ],
      ),
    );
  }
}

