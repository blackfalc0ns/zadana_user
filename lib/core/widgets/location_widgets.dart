import 'package:flutter/material.dart';
import 'package:multivendorsapp/core/utils/common/custom_text_field.dart';
import 'package:multivendorsapp/core/utils/theme/app_colors.dart';
import 'package:multivendorsapp/core/utils/theme/app_theme.dart';
import 'package:multivendorsapp/core/widgets/custom_button.dart';
import 'package:iconsax/iconsax.dart';
import 'package:multivendorsapp/l10n/app_localizations.dart';

/// Location search bar widget
class LocationSearchBar extends StatelessWidget {
  final String? hintText;
  final String? searchText;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onBackPressed;
  final VoidCallback? onClear;

  const LocationSearchBar({
    super.key,
    this.hintText,
    this.searchText,
    this.onChanged,
    this.onBackPressed,
    this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Search input
        CustomTextField(
          hint: hintText ?? AppLocalizations.of(context)!.map_page_search_hint,
          prefix: Icon(Iconsax.search_normal),
          controller: TextEditingController(text: searchText ?? ''),
          onChanged: onChanged,
        ),
        
        const SizedBox(height: 16),
        
        // Action buttons
        if (onClear != null || onBackPressed != null)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              if (onClear != null)
                TextButton(
                  onPressed: onClear,
                  child: Text(
                    'Temizle',
                    style: AppTheme.textTheme.bodySmall?.copyWith(
                      color: AppColors.primary,
                    ),
                  ),
                ),
              if (onBackPressed != null)
                TextButton(
                  onPressed: onBackPressed,
                  child: Text(
                    'Geri',
                    style: AppTheme.textTheme.bodySmall?.copyWith(
                      color: AppColors.primary,
                    ),
                  ),
                ),
            ],
          ),
      ],
    );
  }
}

/// Location title widget with edit button
class LocationTitle extends StatelessWidget {
  final String title;
  final bool hasSelectedLocation;
  final bool isFocused;
  final VoidCallback? onBackPressed;
  final VoidCallback? onEditPressed;

  const LocationTitle({
    super.key,
    required this.title,
    this.hasSelectedLocation = false,
    this.isFocused = false,
    this.onBackPressed,
    this.onEditPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            title,
            style: AppTheme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w500,
              color: AppColors.textPrimary,
            ),
          ),
        ),
        if (isFocused && onBackPressed != null)
          IconButton(
            onPressed: onBackPressed,
            icon: Icon(Iconsax.close_circle),
            color: AppColors.textPrimary,
          ),
        if (hasSelectedLocation)
          TextButton(
            onPressed: onEditPressed,
            child: Text(
              AppLocalizations.of(context)!.map_page_edit_button,
              style: AppTheme.textTheme.bodyMedium?.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
      ],
    );
  }
}

/// Location address message container
class LocationAddressMessage extends StatelessWidget {
  final String message;

  const LocationAddressMessage({
    super.key,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.primary.withOpacity(0.3)),
      ),
      child: Text(
        message,
        style: AppTheme.textTheme.bodyMedium?.copyWith(
          color: AppColors.primary,
          fontWeight: FontWeight.w500,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}

/// Location action button widget
class LocationActionButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;

  const LocationActionButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return CustomButton(
      size: 18,
      text: text,
      onPressed: onPressed,
      isLoading: isLoading,
    );
  }
}

/// Empty state widget for location search
class LocationEmptyState extends StatelessWidget {
  final VoidCallback? onBackPressed;

  const LocationEmptyState({
    super.key,
    this.onBackPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(32),
      child: Column(
        children: [
          Icon(
            Iconsax.search_normal,
            size: 48,
            color: AppColors.textSecondary,
          ),
          const SizedBox(height: 16),
          Text(
            AppLocalizations.of(context)!.map_page_start_typing,
            style: AppTheme.textTheme.bodyMedium?.copyWith(
              color: AppColors.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
          if (onBackPressed != null) ...[
            const SizedBox(height: 24),
            TextButton(
              onPressed: onBackPressed,
              child: Text(
                'Geri',
                style: AppTheme.textTheme.bodySmall?.copyWith(
                  color: AppColors.primary,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// No locations found widget
class LocationNoResults extends StatelessWidget {
  final VoidCallback? onRefresh;

  const LocationNoResults({
    super.key,
    this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(32),
      child: Column(
        children: [
          Icon(
            Iconsax.location,
            size: 48,
            color: AppColors.textSecondary,
          ),
          const SizedBox(height: 16),
          Text(
            AppLocalizations.of(context)!.map_page_no_locations_found,
            style: AppTheme.textTheme.bodyMedium?.copyWith(
              color: AppColors.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
          if (onRefresh != null) ...[
            const SizedBox(height: 16),
            CustomButton(
              size: 14,
              text: AppLocalizations.of(context)!.map_page_refresh,
              onPressed: onRefresh,
              isLoading: false,
            ),
          ],
        ],
      ),
    );
  }
}

/// Loading state widget
class LocationLoadingState extends StatelessWidget {
  const LocationLoadingState({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(32.0),
        child: CircularProgressIndicator(),
      ),
    );
  }
}
