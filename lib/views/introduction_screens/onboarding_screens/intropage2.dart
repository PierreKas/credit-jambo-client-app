import 'package:credit_jambo_app/components/text_content.dart';
import 'package:credit_jambo_app/components/text_hearder.dart';
import 'package:credit_jambo_app/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class IntroPage2 extends StatelessWidget {
  const IntroPage2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColors,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 50),
          child: Column(
            children: [
              SvgPicture.asset(
                'assets/onboarding/onboarding2.svg',
                width: 350,
                height: 350,
              ),

              const SizedBox(height: 20),
              const MyTextHeader(content: 'Track Your Usage'),
              const SizedBox(height: 30),
              const MyTextContent(
                content:
                    "Monitor your data consumption in real-time with detailed analytics and insights.",
              ),
            ],
          ),
        ),
      ),
    );
  }
}
