import 'package:flutter/material.dart';
import 'package:multivendorsapp/core/utils/theme/app_colors.dart';
import 'package:multivendorsapp/core/utils/theme/app_theme.dart';
import 'package:multivendorsapp/core/widgets/location_widgets.dart';
import 'package:multivendorsapp/features/shared/data/model/location_item.dart';
import 'package:iconsax/iconsax.dart';
import 'package:multivendorsapp/l10n/app_localizations.dart';

/// Initial state widget - shows button and message
class LocationInitialState extends StatelessWidget {
  final String buttonText;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool hasSelectedLocation;

  const LocationInitialState({
    super.key,
    required this.buttonText,
    this.onPressed,
    this.isLoading = false,
    this.hasSelectedLocation = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 16),
        // Show address message only when location is selected
        if (hasSelectedLocation)
          LocationAddressMessage(
            message: AppLocalizations.of(context)!.map_page_address_message,
          ),
        if (hasSelectedLocation)
          const SizedBox(height: 24),
        LocationActionButton(
          text: buttonText,
          onPressed: onPressed,
          isLoading: isLoading,
        ),
      ],
    );
  }
}

/// Search focused state widget - shows typing prompt
class LocationSearchFocusedState extends StatelessWidget {
  final VoidCallback? onBackPressed;

  const LocationSearchFocusedState({
    super.key,
    this.onBackPressed,
  });

  @override
  Widget build(BuildContext context) {
    return LocationEmptyState(onBackPressed: onBackPressed);
  }
}

/// Search results state widget - shows list of locations
class LocationSearchResultsState extends StatelessWidget {
  final List<LocationItem> locations;
  final bool isLoading;
  final VoidCallback? onRefresh;

  const LocationSearchResultsState({
    super.key,
    required this.locations,
    this.isLoading = false,
    this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const LocationLoadingState();
    }

    if (locations.isEmpty) {
      return LocationNoResults(onRefresh: onRefresh);
    }

    return Container(
      constraints: const BoxConstraints(maxHeight: 300),
      child: ListView.separated(
        shrinkWrap: true,
        itemCount: locations.length,
        separatorBuilder: (context, index) => const SizedBox(height: 8),
        itemBuilder: (context, index) {
          final location = locations[index];
          return _buildLocationItem(context, location);
        },
      ),
    );
  }

  Widget _buildLocationItem(BuildContext context, LocationItem location) {
    Color backgroundColor;
    Color textColor;
    Color borderColor;
    Widget? trailingIcon;

    switch (location.status) {
      case LocationStatus.selected:
        backgroundColor = AppColors.primary.withOpacity(0.1);
        textColor = AppColors.primary;
        borderColor = AppColors.primary;
        trailingIcon = Icon(
          Iconsax.tick_circle,
          color: AppColors.primary,
          size: 20,
        );
        break;
      case LocationStatus.unavailable:
        backgroundColor = AppColors.error.withOpacity(0.1);
        textColor = AppColors.textSecondary;
        borderColor = AppColors.error.withOpacity(0.3);
        trailingIcon = Icon(
          Iconsax.close_circle,
          color: AppColors.error,
          size: 20,
        );
        break;
      case LocationStatus.available:
        backgroundColor = AppColors.white;
        textColor = AppColors.textPrimary;
        borderColor = AppColors.border;
        trailingIcon = null;
        break;
    }

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: location.status == LocationStatus.available ? location.onTap : null,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: backgroundColor,
            border: Border.all(color: borderColor),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      location.title,
                      style: AppTheme.textTheme.bodyLarge?.copyWith(
                        color: textColor,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    if (location.subtitle.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(
                        location.subtitle,
                        style: AppTheme.textTheme.bodySmall?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              if (trailingIcon != null) trailingIcon,
              if (location.status == LocationStatus.available)
                Icon(
                  Iconsax.arrow_right_3,
                  color: AppColors.textSecondary,
                  size: 20,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Error state widget - shows red error button
class LocationErrorState extends StatelessWidget {
  final String errorMessage;
  final VoidCallback? onRetry;

  const LocationErrorState({
    super.key,
    required this.errorMessage,
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 16),
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.error,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onRetry,
              borderRadius: BorderRadius.circular(12),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  AppLocalizations.of(context)!.map_page_error_button,
                  style: AppTheme.textTheme.bodyLarge?.copyWith(
                    color: AppColors.white,
                    fontWeight: FontWeight.w500,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
