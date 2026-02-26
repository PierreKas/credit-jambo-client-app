import 'package:credit_jambo_app/routes/app_routes.dart';
import 'package:credit_jambo_app/views/dashboard_screen.dart';
import 'package:credit_jambo_app/views/deposit_screen.dart';
import 'package:credit_jambo_app/views/get_loan_screen.dart';
import 'package:credit_jambo_app/views/home_screen.dart';
import 'package:credit_jambo_app/views/introduction_screens/onboarding_screens/onboardingscreen.dart';
import 'package:credit_jambo_app/views/introduction_screens/splash_screen.dart';
import 'package:credit_jambo_app/views/login_screen.dart';
import 'package:credit_jambo_app/views/pay_loan_screen.dart';
import 'package:credit_jambo_app/views/registration_screen.dart';
import 'package:credit_jambo_app/views/withdraw_screen.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';

class AppPages {
  static const initial = AppRoutes.splash;
  static final routes = [
    GetPage(name: AppRoutes.splash, page: () => const SplashScreen()),
    GetPage(name: AppRoutes.onboarding, page: () => const OnboardingScreen()),
    GetPage(name: AppRoutes.homeScreen, page: () => const HomeScreen()),
    GetPage(name: AppRoutes.getLoanScreen, page: () => const GetLoanScreen()),
    GetPage(name: AppRoutes.payLoanScreen, page: () => const PayLoanScreen()),
    GetPage(name: AppRoutes.loginScreen, page: () => const LoginScreen()),
    GetPage(
      name: AppRoutes.dashboardScreen,
      page: () => const DashboardScreen(),
    ),
    GetPage(name: AppRoutes.registerScreen, page: () => const RegisterScreen()),
    GetPage(name: AppRoutes.depositScreen, page: () => const DepositScreen()),
    GetPage(name: AppRoutes.withdrawScreen, page: () => const WithdrawScreen()),
  ];
}
