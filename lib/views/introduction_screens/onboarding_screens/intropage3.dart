import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:credit_jambo_app/components/text_content.dart';
import 'package:credit_jambo_app/components/text_hearder.dart';
import 'package:credit_jambo_app/theme/app_theme.dart';

class IntroPage3 extends StatelessWidget {
  const IntroPage3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.whiteColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 50),
          child: Column(
            children: [
              SvgPicture.asset(
                'assets/onboarding/onboarding3.svg',
                width: 350,
                height: 350,
              ),
              const SizedBox(height: 20),
              const MyTextHeader(content: '24/7 Support Anytime, Anywhere'),
              const SizedBox(height: 30),
              const MyTextContent(
                content:
                    "Get instant help from our dedicated support team. We are always here for you.",
              ),
            ],
          ),
        ),
      ),
    );
  }
}
