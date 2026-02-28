import 'package:flutter/material.dart';
import 'package:multivendorsapp/core/utils/common/custom_text_field.dart';
import 'package:multivendorsapp/core/utils/theme/app_colors.dart';
import 'package:multivendorsapp/core/utils/theme/app_theme.dart';
import 'package:multivendorsapp/core/widgets/custom_button.dart';
import 'package:iconsax/iconsax.dart';
import 'package:multivendorsapp/l10n/app_localizations.dart';
import 'package:multivendorsapp/features/shared/data/model/location_item.dart';

/// Search bar widget for location input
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

/// Button content widget for initial state
class LocationInitialButton extends StatelessWidget {
  final String buttonText;
  final VoidCallback? onPressed;
  final bool isLoading;

  const LocationInitialButton({
    super.key,
    required this.buttonText,
    this.onPressed,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(
          Iconsax.location,
          size: 48,
          color: AppColors.textSecondary,
        ),
        const SizedBox(height: 16),
        Text(
          'Search for your address',
          style: AppTheme.textTheme.bodyMedium?.copyWith(
            color: AppColors.textSecondary,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 24),
        CustomButton(
          size: 18,
          text: buttonText,
          onPressed: onPressed,
          isLoading: isLoading,
        ),
      ],
    );
  }
}

/// Empty state widget for focused search
class LocationEmptyState extends StatelessWidget {
  final VoidCallback? onBackPressed;

  const LocationEmptyState({
    super.key,
    this.onBackPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(
          Iconsax.search_normal,
          size: 48,
          color: AppColors.textSecondary,
        ),
        const SizedBox(height: 16),
        Text(
          'Start typing to search for locations',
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
    );
  }
}

/// Search results widget
class LocationSearchResults extends StatelessWidget {
  final List<LocationItem> locations;
  final bool isLoading;

  const LocationSearchResults({
    super.key,
    required this.locations,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(32.0),
          child: CircularProgressIndicator(),
        ),
      );
    }

    if (locations.isEmpty) {
      return Column(
        children: [
          Icon(
            Iconsax.location,
            size: 48,
            color: AppColors.textSecondary,
          ),
          const SizedBox(height: 16),
          Text(
            'No locations found',
            style: AppTheme.textTheme.bodyMedium?.copyWith(
              color: AppColors.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      );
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

/// Main location sheet widget with clean separation
class AddressListSheet extends StatefulWidget {
  final List<LocationItem> locations;
  final bool isLoading;
  final VoidCallback? onRefresh;
  final Function(String)? onSearch;
  final String? buttonText;
  final VoidCallback? onButtonPressed;
  final VoidCallback? onBackPressed;

  const AddressListSheet({
    super.key,
    required this.locations,
    this.isLoading = false,
    this.onRefresh,
    this.onSearch,
    this.buttonText,
    this.onButtonPressed,
    this.onBackPressed,
  });

  @override
  State<AddressListSheet> createState() => _AddressListSheetState();
}

class _AddressListSheetState extends State<AddressListSheet> {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  bool _isFocused = false;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(_onFocusChange);
    _searchController.addListener(() => _onSearchChanged(_searchController.text));
  }

  @override
  void dispose() {
    _focusNode.removeListener(_onFocusChange);
    _searchController.removeListener(() => _onSearchChanged(_searchController.text));
    _focusNode.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _onFocusChange() {
    setState(() {
      _isFocused = _focusNode.hasFocus;
    });
  }

  void _onSearchChanged(String query) {
    setState(() {
      _searchQuery = query;
    });
    
    // Call the search callback if provided
    if (widget.onSearch != null) {
      widget.onSearch!(_searchQuery);
    }
  }

  void _selectLocation(LocationItem location) {
    // Unfocus keyboard
    FocusScope.of(context).unfocus();
    
    // Call the onTap callback
    if (location.onTap != null) {
      location.onTap!();
    }
  }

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
          // Title with back button
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  AppLocalizations.of(context)!.map_page_title,
                  style: AppTheme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w500,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              if (_isFocused && widget.onBackPressed != null)
                IconButton(
                  onPressed: widget.onBackPressed,
                  icon: Icon(Iconsax.close_circle),
                  color: AppColors.textPrimary,
                ),
            ],
          ),
    
          const SizedBox(height: 24),
    
          // Search bar
          LocationSearchBar(
            hintText: AppLocalizations.of(context)!.map_page_search_hint,
            searchText: _searchQuery.isNotEmpty ? _searchQuery : null,
            onChanged: _onSearchChanged,
            onBackPressed: widget.onBackPressed,
          ),
    
          const SizedBox(height: 16),
    
          // Content based on focus and search state
          if (!_isFocused && _searchQuery.isEmpty && widget.onButtonPressed != null)
            LocationInitialButton(
              buttonText: widget.buttonText ?? AppLocalizations.of(context)!.map_page_select_button,
              onPressed: widget.onButtonPressed,
              isLoading: widget.isLoading,
            )
          else if (_isFocused && _searchQuery.isEmpty)
            LocationEmptyState(onBackPressed: widget.onBackPressed)
          else if (_searchQuery.isNotEmpty)
            LocationSearchResults(
              locations: widget.locations,
              isLoading: widget.isLoading,
            )
          else
            LocationInitialButton(
              buttonText: widget.buttonText ?? AppLocalizations.of(context)!.map_page_select_button,
              onPressed: widget.onButtonPressed,
              isLoading: widget.isLoading,
            ),
    
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
