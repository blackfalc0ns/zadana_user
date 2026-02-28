import 'package:flutter/material.dart';
import 'package:multivendorsapp/core/constants/app_constants.dart';
import 'package:multivendorsapp/core/utils/theme/app_colors.dart';
import 'package:multivendorsapp/core/utils/theme/app_theme.dart';
import 'package:multivendorsapp/core/widgets/custom_button.dart';
import 'package:multivendorsapp/l10n/app_localizations.dart';

/// Location selection dialog with image and address
class LocationSelectionDialog extends StatelessWidget {
  final String addressText;

  const LocationSelectionDialog({
    super.key,
    required this.addressText,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Container(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Başlık
            Text(
              AppLocalizations.of(context)!.map_page_location_selected,
              style: AppTheme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
              textAlign: TextAlign.center,
            ),
            
            const SizedBox(height: 24),
            
            // Location image
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                image: DecorationImage(
                  image: AssetImage(AppConstants.imageLocation),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Adres bilgisi
            Text(
              addressText,
              style: AppTheme.textTheme.bodyMedium?.copyWith(
                color: AppColors.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
            
            const SizedBox(height: 24),
            
            // Tamam butonu
            CustomButton(
              text: AppLocalizations.of(context)!.map_page_ok_button,
              backgroundColor: AppColors.primary,
              textColor: AppColors.white,
              onPressed: () => Navigator.of(context).pop(),
            ),
          ],
        ),
      ),
    );
  }
}
