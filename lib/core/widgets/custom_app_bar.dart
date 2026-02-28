import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:multivendorsapp/l10n/app_localizations.dart';

enum AppBarType {
  back,
  backWithMenu,
  menu,
  search,
  profile,
}

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final AppBarType type;
  final VoidCallback? onBackPressed;
  final VoidCallback? onMenuPressed;
  final VoidCallback? onSearchPressed;
  final VoidCallback? onProfilePressed;
  final List<Widget>? actions;
  final bool centerTitle;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final Color? titleColor;
  final bool automaticallyImplyLeading;
  final Widget? leading;
  final double? elevation;
  final bool showNotificationBadge;
  final String? notificationCount;

  const CustomAppBar({
    super.key,
    this.title,
    this.type = AppBarType.back,
    this.onBackPressed,
    this.onMenuPressed,
    this.onSearchPressed,
    this.onProfilePressed,
    this.actions,
    this.centerTitle = true,
    this.backgroundColor,
    this.foregroundColor,
    this.titleColor,
    this.automaticallyImplyLeading = true,
    this.leading,
    this.elevation,
    this.showNotificationBadge = false,
    this.notificationCount,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    
    return AppBar(
      title: title != null ? Text(
        title!,
        style: TextStyle(
          color: titleColor ?? (Theme.of(context).brightness == Brightness.dark 
            ? Colors.white 
            : Colors.black),
        ),
      ) : null,
      centerTitle: centerTitle,
      backgroundColor: backgroundColor ?? Theme.of(context).scaffoldBackgroundColor,
      foregroundColor: foregroundColor ?? Theme.of(context).iconTheme.color,
      elevation: elevation ?? 0,
      automaticallyImplyLeading: automaticallyImplyLeading,
      leading: leading ?? _buildLeading(context, l10n),
      actions: actions ?? _buildActions(context, l10n),
    );
  }

  Widget? _buildLeading(BuildContext context, AppLocalizations l10n) {
    switch (type) {
      case AppBarType.back:
        return IconButton(
          icon: const Icon(Iconsax.arrow_left),
          onPressed: onBackPressed ?? () => Navigator.of(context).pop(),
        );
      case AppBarType.backWithMenu:
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: const Icon(Iconsax.arrow_left),
              onPressed: onBackPressed ?? () => Navigator.of(context).pop(),
            ),
            IconButton(
              icon: const Icon(Iconsax.menu),
              onPressed: onMenuPressed,
            ),
          ],
        );
      case AppBarType.menu:
        return IconButton(
          icon: const Icon(Iconsax.menu),
          onPressed: onMenuPressed,
        );
      case AppBarType.search:
        return IconButton(
          icon: const Icon(Iconsax.search_normal_1),
          onPressed: onSearchPressed,
        );
      case AppBarType.profile:
        return IconButton(
          icon: const Icon(Iconsax.user),
          onPressed: onProfilePressed,
        );
    }
  }

  List<Widget>? _buildActions(BuildContext context, AppLocalizations l10n) {
    List<Widget> actionWidgets = [];

    // Add search action if not already in leading
    if (type != AppBarType.search && onSearchPressed != null) {
      actionWidgets.add(
        IconButton(
          icon: const Icon(Iconsax.search_normal_1),
          onPressed: onSearchPressed,
        ),
      );
    }

    // Add notification badge
    if (showNotificationBadge) {
      actionWidgets.add(
        Stack(
          clipBehavior: Clip.none,
          children: [
            IconButton(
              icon: const Icon(Iconsax.notification),
              onPressed: () {
                // Handle notification tap
              },
            ),
            if (notificationCount != null && notificationCount != '0')
              Positioned(
                right: 8,
                top: 8,
                child: Container(
                  padding: const EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  constraints: const BoxConstraints(
                    minWidth: 16,
                    minHeight: 16,
                  ),
                  child: Text(
                    notificationCount!,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
          ],
        ),
      );
    }

    // Add profile action if not already in leading
    if (type != AppBarType.profile && onProfilePressed != null) {
      actionWidgets.add(
        IconButton(
          icon: const Icon(Iconsax.user),
          onPressed: onProfilePressed,
        ),
      );
    }

    // Add cart action
    actionWidgets.add(
      IconButton(
        icon: const Icon(Iconsax.shopping_cart),
        onPressed: () {
          // Navigate to cart
        },
      ),
    );

    return actionWidgets.isEmpty ? null : actionWidgets;
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

// Predefined AppBar configurations for common use cases
class AppBars {
  static CustomAppBar back({
    String? title,
    VoidCallback? onBackPressed,
    List<Widget>? actions,
    bool centerTitle = true,
    bool showLeading = true,
  }) {
    return CustomAppBar(
      title: title,
      type: AppBarType.back,
      onBackPressed: onBackPressed,
      actions: actions,
      centerTitle: centerTitle,
      leading: !showLeading ? const SizedBox.shrink() : null,
      
    );
  }

  static CustomAppBar menu({
    String? title,
    VoidCallback? onMenuPressed,
    List<Widget>? actions,
    bool centerTitle = true,
    bool showNotificationBadge = false,
    String? notificationCount,
  }) {
    return CustomAppBar(
      title: title,
      type: AppBarType.menu,
      onMenuPressed: onMenuPressed,
      actions: actions,
      centerTitle: centerTitle,
      showNotificationBadge: showNotificationBadge,
      notificationCount: notificationCount,
    );
  }

  static CustomAppBar search({
    VoidCallback? onSearchPressed,
    List<Widget>? actions,
  }) {
    return CustomAppBar(
      type: AppBarType.search,
      onSearchPressed: onSearchPressed,
      actions: actions,
      centerTitle: false,
    );
  }

  static CustomAppBar profile({
    String? title,
    VoidCallback? onProfilePressed,
    List<Widget>? actions,
    bool centerTitle = true,
  }) {
    return CustomAppBar(
      title: title,
      type: AppBarType.profile,
      onProfilePressed: onProfilePressed,
      actions: actions,
      centerTitle: centerTitle,
    );
  }

  static CustomAppBar backWithMenu({
    String? title,
    VoidCallback? onBackPressed,
    VoidCallback? onMenuPressed,
    List<Widget>? actions,
    bool centerTitle = true,
  }) {
    return CustomAppBar(
      title: title,
      type: AppBarType.backWithMenu,
      onBackPressed: onBackPressed,
      onMenuPressed: onMenuPressed,
      actions: actions,
      centerTitle: centerTitle,
    );
  }
}