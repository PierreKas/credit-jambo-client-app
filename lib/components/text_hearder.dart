import 'package:credit_jambo_app/theme/app_theme.dart';
import 'package:flutter/material.dart';

class MyTextHeader extends StatelessWidget {
  final String content;
  const MyTextHeader({super.key, required this.content});

  @override
  Widget build(BuildContext context) {
    return Text(
      textAlign: TextAlign.center,
      content,
      // style: const TextStyle(
      //   fontWeight: FontWeight.bold,
      //   fontSize: 20,
      //   //color: AppTheme.black1Color,
      // ),
      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
        color: AppTheme.textPrimaryColor.withOpacity(0.8),
      ),
    );
  }
}
