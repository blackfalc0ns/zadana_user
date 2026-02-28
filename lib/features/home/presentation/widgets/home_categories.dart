import 'package:flutter/material.dart';
import 'package:multivendorsapp/l10n/app_localizations.dart';

class HomeCategories extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onSelected;
  final Color primaryOrange;

  const HomeCategories({
    super.key,
    required this.selectedIndex,
    required this.onSelected,
    required this.primaryOrange,
  });

  List<Map<String, String>> _getCategories(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return [
      {'name': l10n.category_all, 'icon': '🧺'},
      {'name': l10n.category_veggie, 'icon': '🥬'},
      {'name': l10n.category_meat, 'icon': '🥩'},
      {'name': l10n.category_fruits, 'icon': '🍎'},
      {'name': l10n.category_fish, 'icon': '🐟'},
    ];
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final categories = _getCategories(context);
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                l10n.categories_title,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).secondaryHeaderColor,
                ),
              ),
              GestureDetector(
                onTap: () {},
                child: Text(
                  l10n.see_all,
                  style: TextStyle(
                    fontSize: 13,
                    color: Theme.of(context).canvasColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 80,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: categories.length,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final isSelected = selectedIndex == index;
              final cat = categories[index];
              return GestureDetector(
                onTap: () => onSelected(index),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 60,
                  decoration: BoxDecoration(
                    color: isSelected
                        ? Theme.of(context).primaryColor
                        : Theme.of(context).canvasColor,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        alignment: Alignment.center,
                        height: 40,
                        width: 40,
                        decoration: BoxDecoration(
                          color: Theme.of(context).canvasColor,
                          shape: BoxShape.circle,
                        ),

                        child: Text(
                          cat['icon']!,
                          style: const TextStyle(fontSize: 26),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        cat['name']!,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: isSelected
                              ? Theme.of(context).canvasColor
                              : Theme.of(context).dividerColor,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
