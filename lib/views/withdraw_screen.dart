import 'package:credit_jambo_app/components/buttons.dart';
import 'package:credit_jambo_app/components/textfields.dart';
import 'package:credit_jambo_app/theme/app_theme.dart';
import 'package:credit_jambo_app/views/widgets/circle_decoration_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class WithdrawScreen extends StatefulWidget {
  const WithdrawScreen({super.key});

  @override
  State<WithdrawScreen> createState() => _WithdrawScreenState();
}

class _WithdrawScreenState extends State<WithdrawScreen> {
  bool _isMTNSwitched = true;
  bool _isAirtelSwitched = false;
  final TextEditingController _amountController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  final List<int> _quickAmounts = [5000, 10000, 20000, 50000];

  @override
  void dispose() {
    _amountController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _selectQuickAmount(int amount) {
    setState(() {
      _amountController.text = amount.toString();
    });
  }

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
                          "Withdraw Funds",
                          style: Theme.of(context).textTheme.headlineMedium
                              ?.copyWith(
                                color: AppTheme.whiteColor.withOpacity(0.99),
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 280),
                Text(
                  "Select Withdrawal Method",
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
                      _paymentMethod("MTN MoMo", _isMTNSwitched, (value) {
                        setState(() {
                          _isMTNSwitched = value;
                          if (value) _isAirtelSwitched = false;
                        });
                      }),
                      _paymentMethod("Airtel Money", _isAirtelSwitched, (
                        value,
                      ) {
                        setState(() {
                          _isAirtelSwitched = value;
                          if (value) _isMTNSwitched = false;
                        });
                      }),
                    ],
                  ),
                ),
                const SizedBox(height: 25),
                MyTextField(
                  controller: _phoneController,
                  enabled: true,
                  hintText: "Phone Number",
                  obscureText: false,
                ),
                const SizedBox(height: 15),
                MyTextField(
                  controller: _amountController,
                  enabled: true,
                  hintText: "Enter Amount",
                  obscureText: false,
                ),
                const SizedBox(height: 25),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Quick Amounts",
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: AppTheme.gray4Color,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 15),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: _quickAmounts
                            .map((amount) => _quickAmountButton(amount))
                            .toList(),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30.0),
                  child: Container(
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: AppTheme.grayr5Color,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.info_outline,
                          color: AppTheme.primaryColor,
                          size: 24,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            "Withdrawals are processed instantly",
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(
                                  color: AppTheme.gray3Color,
                                  fontSize: 14,
                                ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 30),
                MyButton(
                  onTap: () {
                    // Handle withdrawal
                  },
                  text: "Withdraw",
                ),
                const SizedBox(height: 20),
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
                    height: 250,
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
                                "Available Balance",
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
                          height: 100,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              Positioned(
                                left: 98,
                                child: Stack(
                                  clipBehavior: Clip.none,
                                  alignment: Alignment.center,
                                  children: [
                                    Positioned(
                                      bottom: 10,
                                      right: 210,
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
                                      "245,800",
                                      style: Theme.of(context)
                                          .textTheme
                                          .headlineLarge
                                          ?.copyWith(
                                            color: AppTheme.primaryColor,
                                            fontSize: 55,
                                            fontWeight: FontWeight.bold,
                                            fontFamily: 'Roboto',
                                          ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 30.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              _balanceInfo(
                                icon: Icons.lock_clock,
                                label: "Pending",
                                value: "FRW 0",
                              ),
                              _balanceInfo(
                                icon: Icons.check_circle,
                                label: "Withdrawable",
                                value: "FRW 245,800",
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

  Widget _paymentMethod(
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

  Widget _quickAmountButton(int amount) {
    return GestureDetector(
      onTap: () => _selectQuickAmount(amount),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: AppTheme.grayr5Color,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: AppTheme.primaryColor.withOpacity(0.3),
            width: 1.5,
          ),
        ),
        child: Text(
          '${amount ~/ 1000}K',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            color: AppTheme.primaryColor,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _balanceInfo({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, color: AppTheme.gray4Color, size: 18),
            const SizedBox(width: 5),
            Text(
              label,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppTheme.gray3Color,
                fontSize: 13,
              ),
            ),
          ],
        ),
        const SizedBox(height: 5),
        Text(
          value,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            color: AppTheme.black1Color.withOpacity(0.99),
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
