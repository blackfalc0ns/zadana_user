import 'package:flutter/material.dart';
import 'package:multivendorsapp/core/utils/theme/app_colors.dart';
import 'package:multivendorsapp/features/shared/data/model/product_item_model.dart';
import 'package:multivendorsapp/features/shared/presentation/widgets/product_card.dart';

class FavoriteContentWidget extends StatelessWidget {
  final List<ProductItemModel> favoriteItems;
  final Function(String)? onFavoriteToggle;
  final Function(ProductItemModel)? onTap;

  const FavoriteContentWidget({
    super.key,
    required this.favoriteItems,
    this.onFavoriteToggle,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        // Trigger refresh callback
      },
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Wrap(
            spacing: 12,
            runSpacing: 12,
            children: favoriteItems.map((item) {
              return HomeProductCard(
                product: item,
                primaryOrange: AppColors.primary,
                onTap: () => onTap?.call(item),
                onFavoriteToggle: () => onFavoriteToggle?.call(item.id),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}
