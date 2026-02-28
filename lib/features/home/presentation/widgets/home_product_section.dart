import 'package:flutter/material.dart';
import 'package:multivendorsapp/l10n/app_localizations.dart';
import '../../../shared/data/model/product_item_model.dart';
import '../../../shared/presentation/widgets/product_card.dart';

class HomeProductSection extends StatelessWidget {
  final ProductSection section;
  final Color primaryOrange;
  final ValueChanged<String>? onFavoriteToggle;

  const HomeProductSection({
    super.key,
    required this.section,
    required this.primaryOrange,
    this.onFavoriteToggle,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Text(
                  section.title,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1A1A1A),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 12),
              GestureDetector(
                onTap: () {},
                child: Text(
                  l10n.see_all,
                  style: TextStyle(
                    fontSize: 13,
                    color: primaryOrange,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 206,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: section.products.length,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final product = section.products[index];
              return HomeProductCard(
                product: product,
                primaryOrange: primaryOrange,
                onFavoriteToggle: onFavoriteToggle != null
                    ? () => onFavoriteToggle!(product.id)
                    : null,
              );
            },
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}
