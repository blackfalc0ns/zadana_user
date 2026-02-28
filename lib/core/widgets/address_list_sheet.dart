import 'package:flutter/material.dart';
import 'package:multivendorsapp/core/utils/common/custom_text_field.dart';
import 'package:multivendorsapp/core/utils/theme/app_colors.dart';
import 'package:multivendorsapp/core/utils/theme/app_theme.dart';
import 'package:multivendorsapp/core/widgets/custom_button.dart';
import 'package:multivendorsapp/features/shared/data/model/location_item.dart';
import 'package:iconsax/iconsax.dart';
import 'package:multivendorsapp/l10n/app_localizations.dart';

/// Bottom sheet for address input with title, search field and locations list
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
  String? _selectedAddress;
  bool _hasSelectedLocation = false;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(_onFocusChange);
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _focusNode.removeListener(_onFocusChange);
    _searchController.removeListener(_onSearchChanged);
    _focusNode.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _onFocusChange() {
    setState(() {
      _isFocused = _focusNode.hasFocus;
    });
  }

  void _onSearchChanged() {
    setState(() {
      _searchQuery = _searchController.text;
    });

    // Call the search callback if provided
    if (widget.onSearch != null) {
      widget.onSearch!(_searchQuery);
    }
  }

  void _selectLocation(LocationItem location) {
    // Unfocus keyboard
    FocusScope.of(context).unfocus();
    
    // Update selected state
    setState(() {
      _selectedAddress = location.title;
      _hasSelectedLocation = true;
      _searchQuery = '';
      _isFocused = false;
    });
    
    // Call the onTap callback
    if (location.onTap != null) {
      location.onTap!();
    }
  }

  void _clearSelection() {
    // Clear selection and show search status
    setState(() {
      _selectedAddress = null;
      _hasSelectedLocation = false;
      _searchQuery = '';
      _isFocused = true;
    });
    
    // Focus on search field
    _focusNode.requestFocus();
    
    // Clear search results if callback exists
    if (widget.onBackPressed != null) {
      widget.onBackPressed!();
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
          // Title with selected address and edit button
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _hasSelectedLocation 
                          ? _selectedAddress ?? AppLocalizations.of(context)!.map_page_title
                          : AppLocalizations.of(context)!.map_page_title,
                      style: AppTheme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w500,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
              if (_isFocused && widget.onBackPressed != null)
                IconButton(
                  onPressed: widget.onBackPressed,
                  icon: Icon(Iconsax.close_circle),
                  color: AppColors.textPrimary,
                ),
              if (_hasSelectedLocation)
                TextButton(
                  onPressed: _clearSelection,
                  child: Text(
                    AppLocalizations.of(context)!.map_page_edit_button,
                    style: AppTheme.textTheme.bodyMedium?.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
            ],
          ),

          const SizedBox(height: 24),

          // Search bar - hide when location is selected
          if (!_hasSelectedLocation)
            CustomTextField(
              controller: _searchController,
              focusNode: _focusNode,
              hint: AppLocalizations.of(context)!.map_page_search_hint,
              prefix: Icon(Iconsax.search_normal),
            ),

          if (!_hasSelectedLocation)
            const SizedBox(height: 16),

          // Content based on focus and search state
          if (!_isFocused &&
              _searchQuery.isEmpty &&
              widget.onButtonPressed != null)
            _buildButtonContent(context)
          else if (_isFocused && _searchQuery.isEmpty && !_hasSelectedLocation)
            _buildEmptyState(context)
          else if (_searchQuery.isNotEmpty && !_hasSelectedLocation)
            _buildSearchResults(context)
          else
            _buildInitialContent(context),

          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(32),
      child: Column(
        children: [
          Icon(Iconsax.location, size: 48, color: AppColors.textSecondary),
          const SizedBox(height: 16),
          Text(
            'ابدأ الكتابة للبحث عن المواقع',
            style: AppTheme.textTheme.bodyMedium?.copyWith(
              color: AppColors.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildButtonContent(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 16),
        // Show address message only when location is selected
        if (_hasSelectedLocation)
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.primary.withOpacity(0.3)),
            ),
            child: Text(
              AppLocalizations.of(context)!.map_page_address_message,
              style: AppTheme.textTheme.bodyMedium?.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        if (_hasSelectedLocation)
          const SizedBox(height: 24),
        CustomButton(
          size: 18,
          text: _hasSelectedLocation ? AppLocalizations.of(context)!.map_page_accept_button : widget.buttonText ?? AppLocalizations.of(context)!.map_page_select_button,
          onPressed: widget.onButtonPressed,
          isLoading: widget.isLoading,
          backgroundColor: AppColors.primary,
        ),
      ],
    );
  }

  Widget _buildInitialContent(BuildContext context) {
    // Don't show empty content when location is selected
    if (_hasSelectedLocation) {
      return const SizedBox.shrink();
    }
    
    return Container(
      padding: const EdgeInsets.all(32),
      child: Column(
        children: [
          Icon(Iconsax.search_normal, size: 48, color: AppColors.textSecondary),
          const SizedBox(height: 16),
          Text(
            AppLocalizations.of(context)!.map_page_start_typing,
            style: AppTheme.textTheme.bodyMedium?.copyWith(
              color: AppColors.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildSearchResults(BuildContext context) {
    if (widget.isLoading) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(32.0),
          child: CircularProgressIndicator(),
        ),
      );
    }

    if (widget.locations.isEmpty) {
      return Container(
        padding: const EdgeInsets.all(32),
        child: Column(
          children: [
            Icon(Iconsax.location, size: 48, color: AppColors.textSecondary),
            const SizedBox(height: 16),
            Text(
              AppLocalizations.of(context)!.map_page_no_locations_found,
              style: AppTheme.textTheme.bodyMedium?.copyWith(
                color: AppColors.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
            if (widget.onRefresh != null) ...[
              const SizedBox(height: 16),
              CustomButton(
                size: 14,
                text: AppLocalizations.of(context)!.map_page_refresh,
                onPressed: widget.onRefresh,
                isLoading: false,
              ),
            ],
          ],
        ),
      );
    }

    return _buildLocationsList(context);
  }

  Widget _buildLocationsList(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(maxHeight: 300),
      child: ListView.separated(
        shrinkWrap: true,
        itemCount: widget.locations.length,
        separatorBuilder: (context, index) => const SizedBox(height: 8),
        itemBuilder: (context, index) {
          final location = widget.locations[index];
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
      default:
        backgroundColor = AppColors.white;
        textColor = AppColors.textPrimary;
        borderColor = AppColors.border;
        trailingIcon = null;
        break;
    }

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: location.status == LocationStatus.available 
            ? () => _selectLocation(location)
            : null,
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
                          color: location.status == LocationStatus.unavailable 
                              ? AppColors.textSecondary 
                              : AppColors.textSecondary,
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
