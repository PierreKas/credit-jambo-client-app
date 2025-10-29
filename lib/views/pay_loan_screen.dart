import 'package:credit_jambo_app/components/buttons.dart';
import 'package:credit_jambo_app/components/textfields.dart';
import 'package:credit_jambo_app/theme/app_theme.dart';
import 'package:credit_jambo_app/views/widgets/circle_decoration_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PayLoanScreen extends StatefulWidget {
  const PayLoanScreen({super.key});

  @override
  State<PayLoanScreen> createState() => _PayLoanScreenState();
}

class _PayLoanScreenState extends State<PayLoanScreen> {
  bool _isMTNSwitched = true;
  bool _isAirtelSwitched = false;
  TextEditingController _textController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.whiteColor,
      body: SingleChildScrollView(
        child: Stack(
          children: [
            Column(
              children: [
                Container(
                  height: MediaQuery.of(context).size.height / 3,
                  decoration: BoxDecoration(color: AppTheme.primaryColor),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(
                          left: 15.0,
                          right: 15.0,
                          top: 35.0,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              width: 50,
                              height: 50,
                              decoration: BoxDecoration(
                                color: AppTheme.primaryColor.withOpacity(0.99),
                                borderRadius: BorderRadius.circular(25),
                                border: Border.all(
                                  color: AppTheme.whiteColor,
                                  width: 2,
                                ),
                              ),

                              child: Center(
                                child: IconButton(
                                  padding: EdgeInsets.zero,
                                  onPressed: () {
                                    Get.back();
                                  },
                                  icon: Icon(
                                    Icons.arrow_back_rounded,
                                    color: AppTheme.whiteColor.withOpacity(
                                      0.99,
                                    ),
                                    size: 40,
                                  ),
                                ),
                              ),
                            ),
                            CircleAvatar(
                              radius: 35,
                              backgroundImage: AssetImage(
                                "assets/mypicture.jpeg",
                              ),
                              backgroundColor: AppTheme.gray4Color,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),
                      Padding(
                        padding: const EdgeInsets.only(left: 30.0),
                        child: Text(
                          "Loan Payment",
                          style: Theme.of(context).textTheme.headlineMedium
                              ?.copyWith(
                                color: AppTheme.whiteColor.withOpacity(0.99),
                                // fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 280),
                Text(
                  "Top Up your Wallet to make payment",
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: AppTheme.gray3Color.withOpacity(0.75),
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 25),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _paymetMethod("MTN MoMo", _isMTNSwitched, (value) {
                        setState(() {
                          _isMTNSwitched = value;
                        });
                      }),
                      _paymetMethod("Airtel Money", _isAirtelSwitched, (value) {
                        setState(() {
                          _isAirtelSwitched = value;
                        });
                      }),
                    ],
                  ),
                ),
                const SizedBox(height: 25),
                MyTextField(
                  controller: _textController,
                  enabled: true,
                  hintText: "Enter Amount",
                  obscureText: false,
                ),

                const SizedBox(height: 15),
                MyButton(onTap: () {}, text: "Pay"),
              ],
            ),
            Positioned(
              top: MediaQuery.of(context).size.height / 5,
              left: 14,
              child: SizedBox(
                height: 350,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12.0),
                  child: Container(
                    width: 380,
                    height: 400,

                    decoration: BoxDecoration(
                      color: AppTheme.grayr5Color,
                      borderRadius: BorderRadius.circular(40),
                      boxShadow: [
                        BoxShadow(
                          color: AppTheme.black1Color.withOpacity(0.5),
                          offset: const Offset(0, 0),
                          blurRadius: 12,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,

                      children: [
                        Padding(
                          padding: const EdgeInsets.only(
                            top: 20.0,
                            left: 25.0,
                            right: 25.0,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Current Amount Due",
                                style: Theme.of(context).textTheme.bodyLarge
                                    ?.copyWith(
                                      color: AppTheme.black3Color.withOpacity(
                                        0.8,
                                      ),
                                      fontSize: 20,
                                    ),
                              ),
                              CircleDecorationWidget(),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 80,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              Positioned(
                                left: 80,
                                child: Stack(
                                  clipBehavior: Clip.none,
                                  alignment: Alignment.center,
                                  children: [
                                    Positioned(
                                      bottom: 10,
                                      right: 178,
                                      child: Text(
                                        "FRW",
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyLarge
                                            ?.copyWith(
                                              color: AppTheme.primaryColor,
                                              fontSize: 18,
                                              fontWeight: FontWeight.bold,
                                            ),
                                      ),
                                    ),
                                    Text(
                                      "31,050",
                                      style: Theme.of(context)
                                          .textTheme
                                          .headlineLarge
                                          ?.copyWith(
                                            color: AppTheme.primaryColor,
                                            fontSize: 55,
                                            fontWeight: FontWeight.bold,
                                            fontFamily: 'Roboto',
                                            // fontStyle: FontStyle.italic,
                                          ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: 20.0,
                            horizontal: 18,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            // crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              _paymentDetails(
                                label: "Payment Date",
                                value: "20-12-2022",
                                crossAxisAlignment: CrossAxisAlignment.center,
                                labelTextAlign: TextAlign.center,
                                valueTextAlign: TextAlign.center,
                              ),
                              _paymentDetails(
                                label: "Payment Amount",
                                value: "FRW 2,050",
                                crossAxisAlignment: CrossAxisAlignment.end,
                                labelTextAlign: TextAlign.end,
                                valueTextAlign: TextAlign.end,
                              ),
                            ],
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Row(
                            children: [
                              Icon(
                                Icons.check_circle,
                                color: AppTheme.primaryColor,
                                size: 45,
                              ),
                              SizedBox(width: 8),
                              _paymentDetails(
                                label: "Recent payment",
                                value: "FRW 4,100",
                                crossAxisAlignment: CrossAxisAlignment.start,
                                labelTextAlign: TextAlign.start,
                                valueTextAlign: TextAlign.start,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _paymetMethod(
    String method,
    bool isSwitched,
    void Function(bool)? onChanged,
  ) {
    return Row(
      children: [
        Text(
          method,
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            color: AppTheme.black1Color.withOpacity(0.99),
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        Transform.scale(
          scale: 0.75,
          child: Switch(
            inactiveThumbColor: AppTheme.gray3Color,
            inactiveTrackColor: AppTheme.grayr5Color,
            value: isSwitched,
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }

  Widget _paymentDetails({
    required String label,
    required String value,
    required CrossAxisAlignment crossAxisAlignment,
    required TextAlign labelTextAlign,
    required TextAlign valueTextAlign,
  }) {
    return Column(
      crossAxisAlignment: crossAxisAlignment,
      children: [
        Text(
          label,
          textAlign: labelTextAlign,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            color: AppTheme.black1Color.withOpacity(0.99),
            fontSize: 15,
          ),
        ),
        Text(
          textAlign: valueTextAlign,
          value,
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            color: AppTheme.black1Color.withOpacity(0.99),
            fontSize: 23,
          ),
        ),
      ],
    );
  }
}
