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
    GetPage(name: AppRoutes.LoginScreen, page: () => const LoginScreen()),
    GetPage(
      name: AppRoutes.DashboardScreen,
      page: () => const DashboardScreen(),
    ),
    GetPage(name: AppRoutes.RegisterScreen, page: () => const RegisterScreen()),
    GetPage(name: AppRoutes.DepositScreen, page: () => const DepositScreen()),
    GetPage(name: AppRoutes.WithdrawScreen, page: () => const WithdrawScreen()),

    /**
     * static const String LoginScreen = '/login';
  static const String RegisterScreen = '/register';
  static const String DashboardScreen = '/dashboard';
  static const String DepositScreen = '/deposit';
  static const String WithdrawScreen = '/withdraw';
     */
    // GetPage(name: AppRoutes.analytics, page: () => const Analytics()),
    // GetPage(name: AppRoutes.baseLayout, page: () => const BaseLayout()),
    // GetPage(name: AppRoutes.homeScreen, page: () => const Home()),
    // GetPage(name: AppRoutes.packagesScreen, page: () => const Packages()),

    // GetPage(name: AppRoutes.quickScreen, page: () => const Quick()),
    // GetPage(name: AppRoutes.supportScreen, page: () => const Support()),

    // GetPage(name: AppRoutes.home, page: () => const HomeScreen(),
    //  binding: BindingsBuilder(() {
    //     Get.put(MainController());
    //   }),),
    // GetPage(name: AppRoutes.main, page: () => const MainScreen(),
    //  binding: BindingsBuilder(() {
    //     Get.put(MainController());
    //   }),),
    // GetPage(name: AppRoutes.profile, page: () => const ProfileScreen(), binding: BindingsBuilder(() {
    //     Get.put(ProfileController());
    //   }),),
    // GetPage(name: AppRoutes.chat, page: () => const ChartScreen(), binding: BindingsBuilder(() {
    //     Get.put(ChartController());
    //   }),),
    // GetPage(name: AppRoutes.usersList, page: () => const UsersListScreen(), binding: BindingsBuilder(() {
    //     Get.put(UsersListController());
    //   }),),
    // GetPage(name: AppRoutes.friends, page: () => const FriendsScreen(), binding: BindingsBuilder(() {
    //     Get.put(FriendsController());
    //   }),),
    // GetPage(
    //   name: AppRoutes.friendRequest,
    //   page: () => const FriendsRequestsScreen(),
    //   binding: BindingsBuilder(() {
    //     Get.put(FriendsRequestsController());
    //   }),
    // ),
    //   GetPage(
    //   name: AppRoutes.notifications,
    //   page: () => const NotificationsScreen(),
    //   binding: BindingsBuilder(() {
    //     Get.put(NotificationsController());
    //   }),
    // ),
  ];
}
