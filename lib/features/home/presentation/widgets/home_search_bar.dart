import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:multivendorsapp/l10n/app_localizations.dart';


class HomeSearchBar extends StatelessWidget {
  const HomeSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        height: 50,
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Theme.of(context).dividerColor,width: 0.5),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 14),
        child: Row(
          children: [
            Icon(
              Iconsax.search_normal_1,
              color: Theme.of(context).hintColor,
              size: 20,
            ),
            const SizedBox(width: 10),
             Expanded(
              child: Text(
                AppLocalizations.of(context)!.search_hint,
                style: TextStyle(
                  color:Theme.of(context).dividerColor,
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
            Icon(
              Iconsax.filter,
              color: Theme.of(context).hintColor,
              size: 18,
            ),
          ],
        ),
      ),
    );
  }
}
