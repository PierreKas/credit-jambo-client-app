import 'package:credit_jambo_app/components/buttons.dart';
import 'package:credit_jambo_app/theme/app_theme.dart';
import 'package:credit_jambo_app/views/widgets/circle_decoration_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final List<Map<String, dynamic>> _transactions = [
    {
      'type': 'Deposit',
      'amount': 'FRW 50,000',
      'date': '28 Oct, 2025',
      'time': '10:30 AM',
      'isCredit': true,
    },
    {
      'type': 'Withdrawal',
      'amount': 'FRW 20,000',
      'date': '27 Oct, 2025',
      'time': '03:45 PM',
      'isCredit': false,
    },
    {
      'type': 'Deposit',
      'amount': 'FRW 75,000',
      'date': '25 Oct, 2025',
      'time': '11:20 AM',
      'isCredit': true,
    },
    {
      'type': 'Withdrawal',
      'amount': 'FRW 15,000',
      'date': '24 Oct, 2025',
      'time': '02:15 PM',
      'isCredit': false,
    },
    {
      'type': 'Deposit',
      'amount': 'FRW 100,000',
      'date': '22 Oct, 2025',
      'time': '09:00 AM',
      'isCredit': true,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.whiteColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 12.0),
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
                  Row(
                    children: [
                      IconButton(
                        onPressed: () {},
                        icon: Stack(
                          children: [
                            Icon(
                              Icons.notifications_outlined,
                              color: AppTheme.primaryColor,
                              size: 35,
                            ),
                            Positioned(
                              right: 0,
                              top: 0,
                              child: Container(
                                padding: const EdgeInsets.all(4),
                                decoration: BoxDecoration(
                                  color: AppTheme.primaryColor,
                                  shape: BoxShape.circle,
                                ),
                                child: Text(
                                  '3',
                                  style: TextStyle(
                                    color: AppTheme.whiteColor,
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 10),
                      CircleAvatar(
                        radius: 30,
                        backgroundImage: AssetImage("assets/mypicture.jpeg"),
                        backgroundColor: AppTheme.gray4Color,
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppTheme.grayr5Color,
                  borderRadius: BorderRadius.circular(40),
                  // boxShadow: [
                  //   BoxShadow(
                  //     color: AppTheme.black1Color.withOpacity(0.1),
                  //     offset: const Offset(0, 4),
                  //     blurRadius: 12,
                  //     spreadRadius: 2,
                  //   ),
                  // ],
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Account Balance",
                          style: Theme.of(context).textTheme.bodyLarge
                              ?.copyWith(
                                color: AppTheme.black3Color.withOpacity(0.8),
                                fontSize: 18,
                              ),
                        ),
                        CircleDecorationWidget(),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Stack(
                      clipBehavior: Clip.none,
                      alignment: Alignment.center,
                      children: [
                        Positioned(
                          bottom: 10,
                          left: -45,
                          child: Text(
                            "FRW",
                            style: Theme.of(context).textTheme.bodyLarge
                                ?.copyWith(
                                  color: AppTheme.primaryColor,
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                        ),
                        Text(
                          "245,800",
                          style: Theme.of(context).textTheme.headlineLarge
                              ?.copyWith(
                                color: AppTheme.primaryColor,
                                fontSize: 60,
                                fontWeight: FontWeight.bold,
                                fontFamily: 'Roboto',
                              ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 30),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _quickActionButton(
                          context: context,
                          icon: Icons.add_circle_outline,
                          label: "Deposit",
                          onTap: () {
                            Get.toNamed('/deposit');
                          },
                        ),
                        _quickActionButton(
                          context: context,
                          icon: Icons.remove_circle_outline,
                          label: "Withdraw",
                          onTap: () {
                            Get.toNamed('/withdraw');
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Transaction History",
                      style: Theme.of(context).textTheme.headlineMedium
                          ?.copyWith(
                            color: AppTheme.black1Color.withOpacity(0.99),
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    TextButton(
                      onPressed: () {
                        // View all transactions
                      },
                      child: Text(
                        "See all",
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: AppTheme.infoColor,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Expanded(
                child: ListView.builder(
                  itemCount: _transactions.length,
                  itemBuilder: (context, index) {
                    final transaction = _transactions[index];
                    return _transactionCard(
                      type: transaction['type'],
                      amount: transaction['amount'],
                      date: transaction['date'],
                      time: transaction['time'],
                      isCredit: transaction['isCredit'],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _quickActionButton({
    required BuildContext context,
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 8),
        decoration: BoxDecoration(
          color: AppTheme.primaryColor,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Row(
          children: [
            Icon(icon, color: AppTheme.whiteColor, size: 28),
            const SizedBox(width: 10),
            Text(
              label,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: AppTheme.whiteColor,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _transactionCard({
    required String type,
    required String amount,
    required String date,
    required String time,
    required bool isCredit,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.grayr5Color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: isCredit
                  ? AppTheme.primaryColor.withOpacity(0.2)
                  : AppTheme.gray3Color.withOpacity(0.2),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Icon(
              isCredit ? Icons.arrow_downward : Icons.arrow_upward,
              color: isCredit ? AppTheme.primaryColor : AppTheme.gray3Color,
              size: 28,
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  type,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: AppTheme.black1Color.withOpacity(0.99),
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '$date • $time',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppTheme.gray3Color,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          Text(
            '${isCredit ? '+' : '-'} $amount',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: isCredit ? AppTheme.primaryColor : AppTheme.gray3Color,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
