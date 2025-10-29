// import 'package:attendance_mobile_app/colors/colors.dart';
// import 'package:flutter/material.dart';

// class WeekdaySelector extends StatefulWidget {
//   final List<int> selectedDays;
//   final Function(List<int>) onSelectionChanged;
//   final String? title;

//   const WeekdaySelector({
//     super.key,
//     required this.selectedDays,
//     required this.onSelectionChanged,
//     this.title,
//   });

//   @override
//   State<WeekdaySelector> createState() => _WeekdaySelectorState();
// }

// class _WeekdaySelectorState extends State<WeekdaySelector> {
//   late List<int> _selectedDays;

//   final List<String> _weekdays = [
//     'Monday',
//     'Tuesday',
//     'Wednesday',
//     'Thursday',
//     'Friday',
//     'Saturday',
//     'Sunday'
//   ];

//   @override
//   void initState() {
//     super.initState();
//     _selectedDays = List.from(widget.selectedDays);
//   }

//   void _toggleDay(int dayIndex) {
//     setState(() {
//       if (_selectedDays.contains(dayIndex + 1)) {
//         _selectedDays.remove(dayIndex + 1);
//       } else {
//         _selectedDays.add(dayIndex + 1);
//       }
//       _selectedDays.sort(); // Keep the list sorted
//     });
//     widget.onSelectionChanged(_selectedDays);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         if (widget.title != null) ...[
//           Text(
//             widget.title!,
//             style: const TextStyle(
//               fontSize: 16,
//               fontWeight: FontWeight.w500,
//               color: MyColors.black,
//             ),
//           ),
//           const SizedBox(height: 12),
//         ],
//         Container(
//           padding: const EdgeInsets.all(16),
//           decoration: BoxDecoration(
//             color: Colors.white.withOpacity(0),
//             borderRadius: BorderRadius.circular(10),
//             border: Border.all(color: Colors.grey),
//           ),
//           child: Column(
//             children: _weekdays.asMap().entries.map((entry) {
//               int index = entry.key;
//               String weekday = entry.value;
//               bool isSelected = _selectedDays.contains(index + 1);

//               return InkWell(
//                 onTap: () => _toggleDay(index),
//                 borderRadius: BorderRadius.circular(8),
//                 child: Container(
//                   padding: const EdgeInsets.symmetric(
//                     vertical: 12,
//                     horizontal: 8,
//                   ),
//                   margin: const EdgeInsets.only(bottom: 4),
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(8),
//                     color: isSelected
//                         ? MyColors.skyBlue.withOpacity(0.1)
//                         : Colors.transparent,
//                   ),
//                   child: Row(
//                     children: [
//                       Container(
//                         width: 20,
//                         height: 20,
//                         decoration: BoxDecoration(
//                           shape: BoxShape.circle,
//                           border: Border.all(
//                             color: isSelected ? MyColors.skyBlue : Colors.grey,
//                             width: 2,
//                           ),
//                           color: isSelected
//                               ? MyColors.skyBlue
//                               : Colors.transparent,
//                         ),
//                         child: isSelected
//                             ? const Icon(
//                                 Icons.check,
//                                 size: 14,
//                                 color: Colors.white,
//                               )
//                             : null,
//                       ),
//                       const SizedBox(width: 12),
//                       Expanded(
//                         child: Text(
//                           weekday,
//                           style: TextStyle(
//                             fontSize: 16,
//                             color:
//                                 isSelected ? MyColors.skyBlue : MyColors.black,
//                             fontWeight: isSelected
//                                 ? FontWeight.w500
//                                 : FontWeight.normal,
//                           ),
//                         ),
//                       ),
//                       Text(
//                         '${index + 1}',
//                         style: TextStyle(
//                           fontSize: 14,
//                           color: isSelected ? MyColors.skyBlue : Colors.grey,
//                           fontWeight: FontWeight.w500,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               );
//             }).toList(),
//           ),
//         ),
//         const SizedBox(height: 16),
//       ],
//     );
//   }
// }
