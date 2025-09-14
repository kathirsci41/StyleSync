
import 'package:flutter/material.dart';
import '../utils/colors.dart';

class CustomBottomNavigation extends StatelessWidget {
  final String currentScreen;
  final Function(String) onScreenChange;

  const CustomBottomNavigation({
    Key? key,
    required this.currentScreen,
    required this.onScreenChange,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final navItems = [
      NavItem(id: 'home', label: 'Home', icon: Icons.home_outlined),
      NavItem(id: 'favorites', label: 'Favorites', icon: Icons.favorite_outline),
      NavItem(id: 'orders', label: 'Orders', icon: Icons.shopping_bag_outlined),
      NavItem(id: 'profile', label: 'Profile', icon: Icons.person_outline),
    ];

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(
            color: AppColors.neutral200,
            width: 1,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 8,
        bottom: MediaQuery.of(context).padding.bottom + 8,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: navItems.map((item) {
          final isActive = currentScreen == item.id;

          return GestureDetector(
            onTap: () => onScreenChange(item.id),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    item.icon,
                    size: 24,
                    color: isActive
                        ? AppColors.primary
                        : AppColors.neutral500,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    item.label,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: isActive
                          ? AppColors.primary
                          : AppColors.neutral500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  if (isActive)
                    Container(
                      width: 4,
                      height: 4,
                      decoration: const BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                      ),
                    )
                  else
                    const SizedBox(height: 4),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class NavItem {
  final String id;
  final String label;
  final IconData icon;

  NavItem({
    required this.id,
    required this.label,
    required this.icon,
  });
}