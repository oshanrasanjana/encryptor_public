// import 'package:encrypter/packagemng.dart';

// class AgeScreen extends StatefulWidget {
//   const AgeScreen({super.key});

//   @override
//   State<AgeScreen> createState() => _AgeScreenState();
// }

// class _AgeScreenState extends State<AgeScreen> {
//   final List<String> _months = [
//     'January',
//     'February',
//     'March',
//     'April',
//     'May',
//     'June',
//     'July',
//     'August',
//     'September',
//     'October',
//     'November',
//     'December',
//   ];

//   final List<String> _years = List.generate(
//     100,
//     (index) => (DateTime.now().year - index).toString(),
//   );

//   String? _selectedMonth;
//   String? _selectedYear;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.black, // Dark background
//       body: SafeArea(
//         child: Padding(
//           padding: const EdgeInsets.all(20),
//           child: Column(
//             spacing: 20,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const SizedBox(height: 40),
//               Text(
//                 "When’s Your Birthday",
//                 style: Theme.of(context).textTheme.headlineMedium?.copyWith(
//                   color: Colors.white,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),

//               // Month dropdown
//               DropdownButtonFormField<String>(
//                 decoration: InputDecoration(
//                   labelText: "Month",
//                   labelStyle: const TextStyle(color: Colors.white70),
//                   enabledBorder: OutlineInputBorder(
//                     borderSide: const BorderSide(color: Colors.white24),
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   focusedBorder: OutlineInputBorder(
//                     borderSide: const BorderSide(color: Colors.blueAccent),
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   filled: true,
//                   fillColor: Colors.white.withAlpha(22),
//                 ),
//                 dropdownColor: Colors.grey[900],
//                 style: const TextStyle(color: Colors.white),
//                 items: _months
//                     .map(
//                       (month) =>
//                           DropdownMenuItem(value: month, child: Text(month)),
//                     )
//                     .toList(),
//                 onChanged: (value) => setState(() => _selectedMonth = value),
//               ),

//               // Year dropdown
//               DropdownButtonFormField<String>(
//                 decoration: InputDecoration(
//                   labelText: "Year",
//                   labelStyle: const TextStyle(color: Colors.white70),
//                   enabledBorder: OutlineInputBorder(
//                     borderSide: const BorderSide(color: Colors.white24),
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   focusedBorder: OutlineInputBorder(
//                     borderSide: const BorderSide(color: Colors.blueAccent),
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   filled: true,
//                   fillColor: Colors.white.withAlpha(22),
//                 ),
//                 dropdownColor: Colors.grey[900],
//                 style: const TextStyle(color: Colors.white),
//                 items: _years
//                     .map(
//                       (year) =>
//                           DropdownMenuItem(value: year, child: Text(year)),
//                     )
//                     .toList(),
//                 onChanged: (value) => setState(() => _selectedYear = value),
//               ),

//               // Continue button
//               LowRoundedButton(
//                 label: "Continue",
//                 maxsize: Size(double.infinity, 50),
//                 onPressed: () {
//                   if (_selectedMonth == null && _selectedYear == null) {
//                     showSnack(
//                       title: "Select Birthday",
//                       description: "Please Select BirthDay",
//                       type: SnackType.warning,
//                     );
//                     return;
//                   }
//                   Get.find<ProfileController>().setAget(
//                     DateTime(
//                       int.parse(_selectedYear!),
//                       _months.indexOf(_selectedMonth!)+1,
//                     ),
//                   );
//                   Get.backM();
//                 },
//                 background: Get.theme.colorScheme.primary.withAlpha(
//                   (_selectedMonth != null && _selectedYear != null) ? 255 : 220,
//                 ),
//                 foreground: Colors.white,
//               ),

//               // Privacy note
//               Text(
//                 "We collect this data only to provide smoother advertising in the free version. If you upgrade to Premium, this data will be deleted.",
//                 textAlign: TextAlign.center,
//                 style: TextStyle(
//                   color: Colors.white54,
//                   fontSize: 13,
//                   height: 1.4,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
