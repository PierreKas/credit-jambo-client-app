import 'dart:async';
import 'package:credit_jambo_app/components/buttons.dart';
import 'package:credit_jambo_app/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:get/route_manager.dart';
import 'package:credit_jambo_app/views/introduction_screens/onboarding_screens/intropage1.dart';
import 'package:credit_jambo_app/views/introduction_screens/onboarding_screens/intropage2.dart';
import 'package:credit_jambo_app/views/introduction_screens/onboarding_screens/intropage3.dart';
import 'package:credit_jambo_app/theme/app_theme.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  bool onLastPage = false;
  bool onSecondPage = false;
  ////
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startAutoSlide();
  }

  void _startAutoSlide() {
    _timer = Timer.periodic(const Duration(seconds: 3), (Timer timer) {
      if (_controller.page != null && _controller.page!.toInt() < 2) {
        _controller.nextPage(
          duration: const Duration(milliseconds: 1500),
          curve: Curves.easeIn,
        );
      } else {
        _timer?.cancel();
      }
    });
  }

  void _resetTimer() {
    _timer?.cancel();
    _startAutoSlide();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  ////
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView(
            controller: _controller,
            onPageChanged: (index) {
              setState(() {
                onLastPage = (index == 2);
                onSecondPage = (index == 1);
              });
              _resetTimer();
            },
            children: const [IntroPage1(), IntroPage2(), IntroPage3()],
          ),
          Container(
            alignment: const Alignment(0, 0.70),
            child: onLastPage
                ? Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: MyButton(
                      // width: double.infinity,
                      onTap: () {
                        _resetTimer();
                        Get.offAllNamed(AppRoutes.baseLayout);
                      },
                      text: "Get started",
                    ),
                  )
                : Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      GestureDetector(
                        onTap: () {
                          _controller.jumpToPage(2);
                          _resetTimer();
                        },
                        child: Text(
                          'Skip',
                          style: Theme.of(context).textTheme.headlineMedium
                              ?.copyWith(
                                color: onLastPage
                                    ? AppTheme.textSecondaryColor.withOpacity(0)
                                    : onSecondPage
                                    ? AppTheme.textSecondaryColor.withOpacity(
                                        0.3,
                                      )
                                    : AppTheme.textSecondaryColor.withOpacity(
                                        0.3,
                                      ),
                              ),
                        ),
                      ),
                      SmoothPageIndicator(
                        controller: _controller,
                        count: 3,
                        effect: CustomizableEffect(
                          //decoration for active page
                          activeDotDecoration: DotDecoration(
                            width: 8,
                            height: 8,
                            color: AppTheme.secondaryColor,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          //decoration for inactive page(s)
                          dotDecoration: DotDecoration(
                            width: 8,
                            height: 8,
                            color: AppTheme.gray2Color.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          spacing: 8.0,
                        ),
                      ),

                      GestureDetector(
                        onTap: () {
                          _controller.nextPage(
                            duration: const Duration(milliseconds: 1500),
                            curve: Curves.ease,
                          );
                          _resetTimer();
                        },
                        child: Text(
                          'Continue',
                          style: Theme.of(context).textTheme.headlineMedium
                              ?.copyWith(
                                color: AppTheme.primaryColor.withOpacity(0.8),
                              ),
                        ),
                      ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}
