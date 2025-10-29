import 'package:credit_jambo_app/theme/app_theme.dart';
import 'package:flutter/material.dart';

class MyTextField extends StatefulWidget {
  final TextEditingController controller;
  final String hintText;
  final bool obscureText;
  // final IconData prefixIcon;
  final bool enabled;
  final void Function()? onTap;
  final bool readOnly;
  final String? Function(String?)? validator;
  final TextInputType keyboardType;
  final int? maxlines;

  const MyTextField({
    super.key,
    required this.controller,
    required this.enabled,
    required this.hintText,
    required this.obscureText,
    // required this.prefixIcon,
    this.onTap,
    this.readOnly = false,
    this.validator,
    this.keyboardType = TextInputType.text,
    this.maxlines,
  });

  @override
  State<MyTextField> createState() => _MyTextFieldState();
}

class _MyTextFieldState extends State<MyTextField> {
  late bool _obscureText;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.obscureText;
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: 350,
          height: 55,
          decoration: BoxDecoration(
            color: AppTheme.whiteColor,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: AppTheme.black1Color.withOpacity(0.5),
                offset: const Offset(0, 0),
                blurRadius: 5,
                // spreadRadius: 0.1,
              ),
            ],
          ),
        ),
        Container(
          width: 350,
          height: 60,
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(22)),
          child: TextFormField(
            style: Theme.of(
              context,
            ).textTheme.bodySmall?.copyWith(fontSize: 15),
            controller: widget.controller,
            cursorColor: AppTheme.primaryColor,
            enabled: widget.enabled,
            obscureText: _obscureText,
            readOnly: widget.readOnly,
            onTap: widget.onTap,
            validator: widget.validator,
            keyboardType: widget.keyboardType,
            maxLines: widget.obscureText ? 1 : widget.maxlines,
            decoration: InputDecoration(
              hintText: widget.hintText,
              hintStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                fontSize: 17,
                color: AppTheme.gray4Color,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(24),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(24.0),
                borderSide: const BorderSide(color: AppTheme.primaryColor),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(24.0),
                borderSide: BorderSide(
                  color: AppTheme.black1Color.withOpacity(0.1),
                ),
              ),
              // prefixIcon: Icon(widget.prefixIcon, color: AppTheme.primaryColor),
              suffixIcon: widget.obscureText
                  ? IconButton(
                      icon: Icon(
                        _obscureText ? Icons.visibility_off : Icons.visibility,
                        color: AppTheme.primaryColor.withOpacity(0.7),
                      ),
                      onPressed: () {
                        setState(() {
                          _obscureText = !_obscureText;
                        });
                      },
                    )
                  : null,
            ),
          ),
        ),
      ],
    );
  }
}
