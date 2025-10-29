// import 'package:attendance_mobile_app/colors/colors.dart';
// import 'package:flutter/material.dart';

// class MyTimePicker extends StatefulWidget {
//   final TextEditingController controller;
//   final IconData icon;
//   final VoidCallback? onTimeSelected;

//   const MyTimePicker({
//     super.key,
//     required this.controller,
//     required this.icon,
//     this.onTimeSelected,
//   });

//   @override
//   State<MyTimePicker> createState() => _MyTimePickerState();
// }

// class _MyTimePickerState extends State<MyTimePicker> {
//   Future<void> _selectTime() async {
//     final TimeOfDay? picked = await showTimePicker(
//       context: context,
//       initialTime: TimeOfDay.now(),
//       builder: (BuildContext context, Widget? child) {
//         return Theme(
//           data: Theme.of(context).copyWith(
//             colorScheme: ColorScheme.light(
//               primary: MyColors.skyBlue, // Header background color
//               onPrimary: MyColors.white, // Header text color
//               onSurface: MyColors.black, // Body text color
//             ),
//             textButtonTheme: TextButtonThemeData(
//               style: TextButton.styleFrom(
//                 foregroundColor: MyColors.skyBlue, // Button text color
//               ),
//             ),
//           ),
//           child: child!,
//         );
//       },
//     );

//     if (picked != null) {
//       // Format time to 12-hour format with AM/PM
//       final String formattedTime = picked.format(context);
//       widget.controller.text = formattedTime;

//       // Call the callback if provided
//       if (widget.onTimeSelected != null) {
//         widget.onTimeSelected!();
//       }
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         TextFormField(
//           controller: widget.controller,
//           cursorColor: MyColors.skyBlue,
//           style: const TextStyle(color: MyColors.black),
//           decoration: InputDecoration(
//             border: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(10),
//             ),
//             focusedBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(10.0),
//               borderSide: const BorderSide(color: MyColors.skyBlue, width: 2),
//             ),
//             enabledBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(10.0),
//               borderSide: const BorderSide(
//                 color: Colors.grey,
//               ),
//             ),
//             prefixIcon: Icon(
//               widget.icon,
//               color: MyColors.skyBlue,
//             ),
//             fillColor: Colors.white.withOpacity(0.2),
//             filled: true,
//           ),
//           onTap: _selectTime,
//           readOnly: true,
//         ),
//         const SizedBox(height: 16),
//       ],
//     );
//   }
// }
