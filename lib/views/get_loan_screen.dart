import 'package:credit_jambo_app/components/buttons.dart';
import 'package:credit_jambo_app/theme/app_theme.dart';
import 'package:credit_jambo_app/views/widgets/circle_decoration_widget.dart';
import 'package:flutter/material.dart';

class GetLoanScreen extends StatefulWidget {
  const GetLoanScreen({super.key});

  @override
  State<GetLoanScreen> createState() => _GetLoanScreenState();
}

class _GetLoanScreenState extends State<GetLoanScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.whiteColor,
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.only(
              left: 10.0,
              right: 10.0,
              bottom: 10.0,
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Image.asset(
                          'assets/CJ-logo-icon.jpeg',
                          width: 75,
                          height: 75,
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 40.0),
                          child: Text(
                            'Hello\nPierre',
                            style: Theme.of(context).textTheme.bodyLarge
                                ?.copyWith(
                                  color: AppTheme.textPrimaryColor.withOpacity(
                                    0.8,
                                  ),
                                  fontSize: 32,
                                ),
                          ),
                        ),
                      ],
                    ),

                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        CircleAvatar(
                          radius: 35,
                          backgroundImage: AssetImage("assets/mypicture.jpeg"),
                          backgroundColor: AppTheme.gray4Color,
                        ),
                        Positioned(
                          right: 44,
                          //top: 1,
                          child: CircleAvatar(
                            radius: 15,
                            backgroundColor: AppTheme.black1Color.withOpacity(
                              0.8,
                            ),
                            child: CircleAvatar(
                              backgroundColor: AppTheme.primaryColor,
                              child: Text(
                                '4',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  //fontSize: 8,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                SizedBox(
                  height: 400,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12.0),
                    child: Container(
                      width: 400,
                      height: 400,
                      decoration: BoxDecoration(
                        color: AppTheme.grayr5Color,
                        borderRadius: BorderRadius.circular(40),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 15.0),
                            child: CircleDecorationWidget(),
                          ),
                          const SizedBox(height: 18),
                          Text(
                            "Top-Up Loan available",
                            style: Theme.of(context).textTheme.bodyLarge
                                ?.copyWith(
                                  color: AppTheme.black1Color.withOpacity(0.99),
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                          const SizedBox(height: 18),
                          Text(
                            "Eligible Amount",
                            style: Theme.of(context).textTheme.bodyLarge
                                ?.copyWith(
                                  color: AppTheme.gray4Color,
                                  fontSize: 20,
                                ),
                          ),
                          const SizedBox(height: 10),
                          SizedBox(
                            height: 80,
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                Positioned(
                                  left: 120,
                                  child: Stack(
                                    clipBehavior: Clip.none,
                                    alignment: Alignment.center,
                                    children: [
                                      Positioned(
                                        bottom: 10,
                                        right: 188,
                                        child: Text(
                                          "FRW",
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodyLarge
                                              ?.copyWith(
                                                color: AppTheme.primaryColor,
                                                fontSize: 20,
                                                fontWeight: FontWeight.bold,
                                              ),
                                        ),
                                      ),
                                      Text(
                                        "50,000",
                                        style: Theme.of(context)
                                            .textTheme
                                            .headlineLarge
                                            ?.copyWith(
                                              color: AppTheme.primaryColor,
                                              fontSize: 60,
                                              fontWeight: FontWeight.bold,
                                              fontFamily: 'Roboto',
                                              fontStyle: FontStyle.italic,
                                            ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),

                          Text(
                            "Duration: 30 days",
                            style: Theme.of(context).textTheme.bodyLarge
                                ?.copyWith(
                                  color: AppTheme.black1Color.withOpacity(0.99),
                                  fontSize: 20,
                                ),
                          ),
                          const SizedBox(height: 40),
                          MyButton(onTap: () {}, text: "Request"),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 30),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Loan History",
                        style: Theme.of(context).textTheme.headlineLarge
                            ?.copyWith(
                              color: AppTheme.black1Color.withOpacity(0.99),
                              // fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      Text(
                        "See all",
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: AppTheme.infoColor,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 30),
                Card(
                  color: AppTheme.grayr5Color,
                  margin: const EdgeInsets.symmetric(
                    vertical: 8,
                    horizontal: 4,
                  ),
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ExpansionTile(
                    controlAffinity: ListTileControlAffinity.leading,
                    title: Text(
                      "Loan ID CJ018",
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: AppTheme.black1Color.withOpacity(0.99),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    trailing: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: AppTheme.black1Color,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        "Closed",
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppTheme.primaryColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _infoRow('Loan Amount', "FRW 30,000"),
                            const SizedBox(height: 8),
                            _infoRow('Duration', "20 days"),
                            const SizedBox(height: 8),
                            _infoRow('Issued on', "07 August, 2022"),
                            const SizedBox(height: 8),
                            _infoRow('Closed on', "27 August, 2022"),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: Theme.of(
            context,
          ).textTheme.bodyMedium?.copyWith(color: AppTheme.gray3Color),
        ),
        Text(
          value,
          style: Theme.of(
            context,
          ).textTheme.bodyMedium?.copyWith(color: AppTheme.gray3Color),
        ),
      ],
    );
  }
}
