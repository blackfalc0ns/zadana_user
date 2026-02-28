import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:multivendorsapp/core/constants/app_constants.dart';
import 'package:multivendorsapp/core/router/navigation_guide.dart';
import 'package:multivendorsapp/core/utils/theme/app_colors.dart';
import 'package:multivendorsapp/core/utils/theme/app_theme.dart';
import 'package:multivendorsapp/core/widgets/custom_button.dart';

class StartSelectLocationPage extends StatelessWidget {
  const StartSelectLocationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 50),

            // Logo and brand name
            Image.asset(AppConstants.logoDark, height: 40),

            const Spacer(flex: 1),

            // Title
            Text(
              'ما هو موقعك؟',
              style: AppTheme.textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: AppColors.textDark,
              ),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 10),

            // Description
            Text(
              'نحن بحاجة إلى معرفة موقعك الحالي لاقتراح أفضل الخدمات والمتاجر القريبة منك.',
              style: AppTheme.textTheme.bodyMedium?.copyWith(
                color: AppColors.textDark.withValues(alpha: 0.7),
                fontSize: 16,
              ),
              textAlign: TextAlign.start,
            ),

            const Spacer(flex: 2),

            // Location circle graphic
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  AppConstants.imageLocation,
                  width: 200,
                  height: 200,
                ),
              ],
            ),

            const Spacer(flex: 3),

            // Share location button
            CustomButton(
              text: 'مشاركة موقعي الحالي',
              backgroundColor: AppColors.primary,
              // onPressed: () => context.go(AppRoutes.selectAddress),
            ),

            const SizedBox(height: 16),

            // Enter address manually button
            CustomButton(
              text: 'أدخل العنوان يدويا',
              backgroundColor: Colors.transparent,
              textColor: AppColors.textPrimary,
              isOutlined: true,
              onPressed: () => context.go(AppRoutes.selectAddress),
            ),

            const SizedBox(height: 20),

            // Home indicator bar
            Container(
              width: 134,
              height: 5,
              decoration: BoxDecoration(
                color: AppColors.textDark.withOpacity(0.3),
                borderRadius: BorderRadius.circular(100),
              ),
              
            ),
          ],
        ),
      ),
    );
  }
}
