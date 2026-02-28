import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:multivendorsapp/core/constants/app_constants.dart';
import 'package:multivendorsapp/core/router/navigation_guide.dart';
import 'package:multivendorsapp/core/utils/helper/on_genrated_routes.dart';
import 'package:multivendorsapp/core/utils/theme/app_colors.dart';
import 'package:multivendorsapp/core/utils/theme/app_theme.dart';
import 'package:multivendorsapp/core/widgets/custom_button.dart';
import 'package:multivendorsapp/l10n/app_localizations.dart';

class StartPage extends StatelessWidget {
  const StartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage(AppConstants.startPageBackground),fit: BoxFit.cover)
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(height: 30,),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Container(
                  width: 100,
                  height: 40,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(AppConstants.logoLight),
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ],
            ),
Spacer(flex: 20,),
        
            Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title
                    Text(
                      AppLocalizations.of(context)!.start_page_title,
                      style: AppTheme.textTheme.headlineLarge!.copyWith(
                        fontSize: 36,
                        fontWeight: FontWeight.w900,
                        color: AppColors.white,
                        height: 1.2,
                        shadows: [
                          Shadow(
                            color: AppColors.black.withOpacity(0.3),
                            offset: Offset(0, 2),
                            blurRadius: 4,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 12),
                    // Subtitle
                    Text(
                      AppLocalizations.of(context)!.start_page_subtitle,
                      style: AppTheme.textTheme.headlineMedium!.copyWith(
                        fontSize: 28,
                        fontWeight: FontWeight.w700,
                        color: AppColors.white.withOpacity(0.9),
                        height: 1.3,
                       
                      ),
                    ),
                  ],
                ),
              ],
            ),
        
        Spacer(flex: 3,),

        
            SizedBox(
              height: 46,
              child: CustomButton(
                text: AppLocalizations.of(context)!.start_page_button,
                textColor: AppColors.black,
                backgroundColor: AppColors.cardBackground,
                onPressed: () => context.go(AppRoutes.location),
              ),
            ),
       Spacer(flex: 1,),

        
          ],
        ),
              ),
      )
    );

  }
}
