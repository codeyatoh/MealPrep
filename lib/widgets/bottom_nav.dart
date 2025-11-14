import 'package:flutter/material.dart';

class BottomNav extends StatelessWidget {
  final String currentPath;
  final Function(String) onNavigate;

  const BottomNav({
    super.key,
    required this.currentPath,
    required this.onNavigate,
  });

  @override
  Widget build(BuildContext context) {
    final tabs = [
      {'path': '/dashboard', 'icon': Icons.dashboard, 'label': 'Home'},
      {'path': '/planner', 'icon': Icons.event_note, 'label': 'Planner'},
      {'path': '/add-meals', 'icon': Icons.restaurant, 'label': 'Meals'},
      {'path': '/grocery', 'icon': Icons.shopping_cart, 'label': 'Grocery'},
      {'path': '/profile', 'icon': Icons.account_circle, 'label': 'Profile'},
    ];

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(color: Colors.grey.shade200, width: 1),
        ),
      ),
      child: SafeArea(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          height: 64,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: tabs.map((tab) {
              final isActive = currentPath == tab['path'];
              return GestureDetector(
                onTap: () => onNavigate(tab['path'] as String),
                child: Container(
                  width: 56,
                  height: 56,
                  alignment: Alignment.center,
                  child: Icon(
                    tab['icon'] as IconData,
                    size: 28,
                    color: isActive
                        ? const Color(0xFFA8E6A1)
                        : Colors.grey.shade400,
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}

