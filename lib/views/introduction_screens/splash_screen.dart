import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:credit_jambo_app/routes/app_routes.dart';
import 'package:credit_jambo_app/theme/app_theme.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: Duration(seconds: 2),
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInCirc),
    );
    _scaleAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.elasticOut),
    );
    _animationController.forward();
    _checkAuthAndNavigate();
  }

  void _checkAuthAndNavigate() async {
    await Future.delayed(Duration(seconds: 4));
    // final authController = Get.put(AuthController(), permanent: true);
    await Future.delayed(Duration(milliseconds: 500));

    ///As I don't have authentication yet
    Get.offAllNamed(AppRoutes.loginScreen);
    // Get.offAllNamed(AppRoutes.baseLayout);

    // if (authController.isAuthenticated) {
    //   Get.offAllNamed(AppRoutes.main);
    // } else {
    //   Get.offAllNamed(AppRoutes.onboarding);
    // }
  }

  @override
  void dispose() {
    // TODO: implement dispose
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.primaryColor,
      body: Center(
        child: AnimatedBuilder(
          animation: _animationController,
          builder: (context, child) {
            return FadeTransition(
              opacity: _fadeAnimation,
              child: ScaleTransition(
                scale: _scaleAnimation,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      width: 200,
                      height: 150,
                      "assets/CJ logo-white.png",
                      fit: BoxFit.contain,
                    ),

                    SizedBox(height: 64),
                    CircularProgressIndicator(
                      color: AppTheme.whiteColor,
                      strokeWidth: 2,
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
