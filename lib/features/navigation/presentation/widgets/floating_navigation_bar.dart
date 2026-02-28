import 'package:flutter/material.dart';
import 'package:multivendorsapp/core/utils/theme/app_colors.dart';
import 'package:multivendorsapp/features/favorite/presentation/views/favorite_page.dart';
import 'package:multivendorsapp/l10n/app_localizations.dart';
import 'package:multivendorsapp/features/home/presentation/views/home_page.dart';
import '../../data/models/navigation_item.dart';

class FloatingNavigationBar extends StatefulWidget {
  final Color? backgroundColor;
  final Color? selectedItemColor;
  final Color? unselectedItemColor;
  final double? height;
  final EdgeInsets? margin;
  final double? borderRadius;

  const FloatingNavigationBar({
    super.key,
    this.backgroundColor,
    this.selectedItemColor,
    this.unselectedItemColor,
    this.height = 75,
    this.margin = const EdgeInsets.all(15),
    this.borderRadius = 20,
  });

  @override
  State<FloatingNavigationBar> createState() => _FloatingNavigationBarState();
}

class _FloatingNavBarContainer extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onItemSelected;
  final Color? backgroundColor;
  final Color? selectedItemColor;
  final Color? unselectedItemColor;
  final double? height;
  final EdgeInsets? margin;
  final double? borderRadius;

  const _FloatingNavBarContainer({
    required this.selectedIndex,
    required this.onItemSelected,
    this.backgroundColor,
    this.selectedItemColor,
    this.unselectedItemColor,
    this.height,
    this.margin,
    this.borderRadius,
  });

  String _getNavigationLabel(AppLocalizations l10n, String labelKey) {
    switch (labelKey) {
      case 'nav_home':
        return l10n.nav_home;
      case 'nav_favorite':
        return l10n.nav_favorite;
      case 'nav_orders':
        return l10n.nav_orders;
      case 'nav_cart':
        return l10n.nav_cart;
      case 'nav_settings':
        return l10n.nav_settings;
      default:
        return labelKey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin,
      height: height,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(borderRadius!),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius!),
        child: BottomNavigationBar(
          currentIndex: selectedIndex,
          onTap: onItemSelected,
          items: NavigationItems.items.asMap().entries.map((entry) {
          final index = entry.key;
          final item = entry.value;
          final isSelected = selectedIndex == index;
          final l10n = AppLocalizations.of(context)!;
          
          return BottomNavigationBarItem(
            icon: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primary.withOpacity(0.1) : Colors.transparent,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                item.icon,
                color: isSelected ? (selectedItemColor ?? AppColors.primary) : (unselectedItemColor ?? Colors.grey),
              ),
            ),
            activeIcon: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Icon(
                item.activeIcon,
                color: selectedItemColor ?? Theme.of(context).colorScheme.onPrimary,
              ),
            ),
            label: _getNavigationLabel(l10n, item.labelKey),
            
          );
        }).toList(),
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.transparent,
          elevation: 0,
          selectedItemColor: Theme.of(context).colorScheme.onSurface,
          unselectedItemColor: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
          selectedLabelStyle: TextStyle(fontSize: 14),
          unselectedLabelStyle: TextStyle(fontSize: 12),
        ),
      ),
    );
  }
}

class _FloatingNavigationBarState extends State<FloatingNavigationBar> {
  int selectedIndex = 0;

  void _onItemSelected(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  Widget _getBodyWidget(int index) {
    final l10n = AppLocalizations.of(context)!;
    
    switch (index) {
      case 0: // Home
        return HomePage();
      case 1: // Favorite
        return FavoritePage();
      case 2: // Orders
        return Center(
          child: Text(l10n.nav_orders_page, style: const TextStyle(fontSize: 24)),
        );
      case 3: // Cart
        return Center(
          child: Text(l10n.nav_cart_page, style: const TextStyle(fontSize: 24)),
        );
      case 4: // Settings
        return Center(
          child: Text(l10n.nav_settings_page, style: const TextStyle(fontSize: 24)),
        );
      default:
        return Center(
          child: Text(l10n.nav_page_not_found, style: const TextStyle(fontSize: 24)),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          _getBodyWidget(selectedIndex),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: _FloatingNavBarContainer(
              selectedIndex: selectedIndex,
              onItemSelected: _onItemSelected,
              backgroundColor: widget.backgroundColor,
              selectedItemColor: widget.selectedItemColor,
              unselectedItemColor: widget.unselectedItemColor,
              height: widget.height,
              margin: widget.margin,
              borderRadius: widget.borderRadius,
            ),
          ),
        ],
      ),
    );
  }
}
