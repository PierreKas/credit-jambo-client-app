import 'package:credit_jambo_app/components/text_content.dart';
import 'package:credit_jambo_app/components/text_hearder.dart';
import 'package:credit_jambo_app/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class IntroPage1 extends StatelessWidget {
  const IntroPage1({super.key});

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
                'assets/onboarding/onboarding1.svg',
                width: 350,
                height: 350,
              ),

              const SizedBox(height: 20),
              const MyTextHeader(content: "Manage Your Data"),
              const SizedBox(height: 30),
              const MyTextContent(
                content:
                    "Purchase and manage 4G data packages instantly. Choose from flexible plans that suit your needs.",
              ),
            ],
          ),
        ),
      ),
    );
  }
}
