import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class NavigationItem {
  final String id;
  final String labelKey;
  final IconData icon;
  final IconData activeIcon;

  const NavigationItem({
    required this.id,
    required this.labelKey,
    required this.icon,
    required this.activeIcon,
  });
}

class NavigationItems {
  static const List<NavigationItem> items = [
    NavigationItem(
      id: 'home',
      labelKey: 'nav_home',
      icon: Iconsax.home,
      activeIcon: Iconsax.home_15,
    ),
    NavigationItem(
      id: 'favorite',
      labelKey: 'nav_favorite',
      icon: Iconsax.heart,
      activeIcon: Iconsax.heart5,
    ),
    NavigationItem(
      id: 'orders',
      labelKey: 'nav_orders',
      icon: Iconsax.receipt,
      activeIcon: Iconsax.receipt_15,
    ),
    NavigationItem(
      id: 'cart',
      labelKey: 'nav_cart',
      icon: Iconsax.shopping_cart,
      activeIcon: Iconsax.shopping_cart5,
    ),
    NavigationItem(
      id: 'settings',
      labelKey: 'nav_settings',
      icon: Iconsax.setting_2,
      activeIcon: Iconsax.setting_2,
    ),
  ];
}
