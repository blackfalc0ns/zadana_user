import 'package:flutter/material.dart';
import 'package:multivendorsapp/core/utils/common/custom_text_field.dart';
import 'package:multivendorsapp/core/utils/theme/app_colors.dart';
import 'package:multivendorsapp/core/utils/theme/app_theme.dart';
import 'package:multivendorsapp/core/widgets/custom_button.dart';
import 'package:iconsax/iconsax.dart';
import 'package:multivendorsapp/l10n/app_localizations.dart';

/// Bottom sheet for address input with title and search field
class AddressInputSheet extends StatelessWidget {
  final VoidCallback? onSelect;
  final bool isLoading;

  const AddressInputSheet({
    super.key,
    this.onSelect,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Title

   
          Text(
            AppLocalizations.of(context)!.map_page_title,
            style: AppTheme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w500,
              color: AppColors.textPrimary,
            ),
        ),
    
          const SizedBox(height: 24),
    
          // Search bar
          CustomTextField(
            hint: AppLocalizations.of(context)!.map_page_search_hint,
            prefix: Icon(Iconsax.search_normal),
          ),
    
          const SizedBox(height: 24),
    
          // Select button
          CustomButton(
            size: 18,
            text: AppLocalizations.of(context)!.map_page_select_button,
            onPressed: onSelect,
            isLoading: isLoading,
          ),
    
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
