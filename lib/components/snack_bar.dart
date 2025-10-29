// import 'package:attendance_mobile_app/colors/colors.dart';
// import 'package:flutter/material.dart';

// class MySnackBar {
//   static void showSuccessMessage(String message, BuildContext context) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Row(
//           children: [
//             const Icon(Icons.check_circle, color: Colors.greenAccent),
//             const SizedBox(width: 12),
//             Expanded(
//               child: Text(
//                 message,
//                 style: const TextStyle(
//                   color: MyColors.black,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//             ),
//           ],
//         ),
//         backgroundColor: MyColors.skyBlue.withOpacity(0.95),
//         behavior: SnackBarBehavior.floating,
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//         margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
//         duration: const Duration(seconds: 10),
//         elevation: 8,
//       ),
//     );
//   }

//   static void showErrorMessage(String message, BuildContext context) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Row(
//           children: [
//             const Icon(Icons.error, color: Colors.white),
//             const SizedBox(width: 12),
//             Expanded(
//               child: Text(
//                 message,
//                 style: const TextStyle(
//                   color: Colors.white,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//             ),
//           ],
//         ),
//         backgroundColor: Colors.red.shade700,
//         behavior: SnackBarBehavior.floating,
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//         margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
//         duration: const Duration(seconds: 10),
//         elevation: 8,
//       ),
//     );
//   }

//   static void checked(Widget checkIcon, BuildContext context) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(
//         width: 150,
//         content: Icon(
//           Icons.check,
//           color: MyColors.skyBlue,
//         ),
//         backgroundColor: Colors.white,
//         behavior: SnackBarBehavior.floating,
//         duration: Duration(seconds: 10),
//       ),
//     );
//   }
// }
