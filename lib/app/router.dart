import 'package:evently_app/features/onboarding/presentation/onboarding_details_screen.dart';
import 'package:evently_app/features/onboarding/presentation/onboarding_screen.dart';
import 'package:go_router/go_router.dart';

abstract final class AppRoutes {
  static const String onBoarding = '/onBoarding';
  static const String onBoardingDetailsScreen = '/onBoardingDetailsScreen';
}

abstract final class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: AppRoutes.onBoarding,
    routes: [
      GoRoute(
        path: AppRoutes.onBoarding,
        builder: (context, state) => OnboardingScreen(),
        routes: [
          GoRoute(path: AppRoutes.onBoardingDetailsScreen,
          builder: (context, state) => OnboardingDetailScreen(),
          )
        ]
      ),
    ],
  );
}
