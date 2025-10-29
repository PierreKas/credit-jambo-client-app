import 'package:credit_jambo_app/theme/app_theme.dart';
import 'package:flutter/material.dart';

class MyTextContent extends StatelessWidget {
  final String content;
  const MyTextContent({super.key, required this.content});

  @override
  Widget build(BuildContext context) {
    return Text(
      content,
      textAlign: TextAlign.center,

      style: Theme.of(context).textTheme.bodySmall?.copyWith(
        color: AppTheme.textSecondaryColor.withOpacity(0.8),
      ),
    );
  }
}
