import 'package:credit_jambo_app/components/buttons.dart';
import 'package:credit_jambo_app/theme/app_theme.dart';
import 'package:credit_jambo_app/views/widgets/circle_decoration_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.whiteColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset(
                    'assets/CJ-logo-icon.jpeg',
                    width: 75,
                    height: 75,
                  ),

                  TextButton(
                    onPressed: () {},
                    child: Text(
                      'Edit',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: AppTheme.primaryColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 25,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              SizedBox(
                height: 350,
                child: Stack(
                  children: [
                    Positioned(
                      top: 100,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12.0),
                        child: Container(
                          width: 400,
                          height: 250,
                          decoration: BoxDecoration(
                            color: AppTheme.grayr5Color,
                            borderRadius: BorderRadius.circular(40),
                          ),
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              Positioned(
                                top: 80,
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Text(
                                      'Hello,\nPierre',
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyLarge
                                          ?.copyWith(
                                            color: AppTheme.textPrimaryColor
                                                .withOpacity(0.8),
                                            fontSize: 32,
                                          ),
                                    ),
                                    const SizedBox(height: 30),
                                    CircleDecorationWidget(),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      // top: 130,
                      right: 115,
                      child: Stack(
                        children: [
                          CircleAvatar(
                            radius: 90,
                            backgroundImage: AssetImage(
                              "assets/mypicture.jpeg",
                            ),
                            backgroundColor: AppTheme.gray4Color,
                            // child: Icon(
                            //   Icons.person,
                            //   size: 120,
                            //   color: AppTheme.primaryColor.withOpacity(0.3),
                            // ),
                          ),
                          Positioned(
                            right: 15,
                            //top: 1,
                            child: CircleAvatar(
                              backgroundColor: AppTheme.black1Color.withOpacity(
                                0.8,
                              ),
                              child: CircleAvatar(
                                backgroundColor: AppTheme.primaryColor,
                                child: Text(
                                  '4',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 25,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              Text(
                "Let's get started",
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: AppTheme.gray4Color,
                  fontSize: 20,
                ),
              ),
              const SizedBox(height: 30),
              MyButton(
                onTap: () {
                  Get.toNamed('/get-loan');
                },
                text: "Get a Loan",
              ),
              const SizedBox(height: 30),
              MyButton(
                onTap: () {
                  Get.toNamed('/pay-loan');
                },
                text: "Pay a Loan",
              ),
            ],
          ),
        ),
      ),
    );
  }
}
