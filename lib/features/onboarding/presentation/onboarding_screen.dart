import 'package:evently_app/app/router.dart';
import 'package:evently_app/core/constant/app_assets.dart';
import 'package:evently_app/core/theme/app_colors.dart';
import 'package:evently_app/features/onboarding/presentation/widgets/theme_toggle.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = false;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Image.asset(AppAssets.headerOnboarding, height: 50.h),
              ),
              SizedBox(height: 28.h),
              Center(
                child: Image.asset(
                  AppAssets.mainOnboarding,
                  fit: BoxFit.contain,
                ),
              ),
              SizedBox(height: 28.h),
              Text(
                'Personalize Your Experience',
                style: TextStyle(
                  color: AppColors.primary,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 28.h),
              Text(
                '''Choose your preferred theme and language to get started with a comfortable, tailored experience that suits your style.''',
                style: TextStyle(
                  color: isDark ? AppColors.white : AppColors.black,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 28.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Language',
                    style: TextStyle(
                      color: AppColors.primary,
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  ThemeToggle(),
                ],
              ),
              SizedBox(height: 28.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Theme',
                    style: TextStyle(
                      color: AppColors.primary,
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Icon(Icons.circle),
                ],
              ),
              SizedBox(height: 28.h),
              ElevatedButton(
                onPressed: () {
                  context.go(AppRoutes.onBoardingDetailsScreen);
                },
                child: Text("Let’s Start"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
