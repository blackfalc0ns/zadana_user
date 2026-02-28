import 'package:flutter/material.dart';
import 'package:multivendorsapp/core/widgets/custom_app_bar.dart';
import 'package:multivendorsapp/l10n/app_localizations.dart';
import 'package:iconsax/iconsax.dart';

class FavoriteAppBar extends StatelessWidget {
  final Function(String)? onSortSelected;

  const FavoriteAppBar({
    super.key,
    this.onSortSelected,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return AppBars.back(
      title: l10n.nav_favorite,
      showLeading: false
      ,
      actions: [
        PopupMenuButton<String>(
          icon: const Icon(Iconsax.sort),
          onSelected: onSortSelected,
          itemBuilder: (context) => [
            const PopupMenuItem(
              value: 'rating',
              child: Text('Highest Rated'),
            ),
            const PopupMenuItem(
              value: 'price_low',
              child: Text('Price: Low to High'),
            ),
            const PopupMenuItem(
              value: 'price_high',
              child: Text('Price: High to Low'),
            ),
          ],
        ),
      ],
    );
  }
}
