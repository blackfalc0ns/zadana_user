import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:multivendorsapp/core/utils/theme/app_colors.dart';

class HomeBottomNav extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onTap;

  const HomeBottomNav({
    super.key,
    required this.selectedIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      height: 72,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 16,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _NavItem(
            index: 0,
            selectedIndex: selectedIndex,
            icon: selectedIndex==0?  Iconsax.home_15 : Iconsax.home,
            label: 'Home',
            onTap: onTap,
          ),
          _NavItem(
            index: 1,
            selectedIndex: selectedIndex,
            icon:selectedIndex==1?  Iconsax.heart5 : Iconsax.heart,
            label: 'Favorite',
            onTap: onTap,
          ),
          _NavItem(
            index: 2,
            selectedIndex: selectedIndex,
            icon:selectedIndex==2?  Iconsax.receipt_15 : Iconsax.receipt ,
            label: 'Orders',
            onTap: onTap,
          ),
          _NavItem(
            index: 3,
            selectedIndex: selectedIndex,
            icon:selectedIndex==3? Iconsax.shopping_cart5: Iconsax.shopping_cart,
            label: 'Cart',
            onTap: onTap,
          ),
          _NavItem(
            index: 4,
            selectedIndex: selectedIndex,
            icon: Iconsax.setting_2,
            label: 'Settings',
            onTap: onTap,
          ),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final int index;
  final int selectedIndex;
  final IconData icon;
  final String label;
  final ValueChanged<int> onTap;

  const _NavItem({
    required this.index,
    required this.selectedIndex,
    required this.icon,
    required this.label,
    required this.onTap,
  });

  bool get isActive => selectedIndex == index;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onTap(index),
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: isActive ? AppColors.primary : Colors.transparent,
           shape: BoxShape.circle
            ),
            child: Icon(
              icon,
              color: isActive? Theme.of(context).canvasColor :Theme.of(context).dividerColor,
              size: 24,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              color: Theme.of(context).dividerColor,
              fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}
