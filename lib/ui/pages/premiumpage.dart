// import 'package:encrypter/packagemng.dart';

// class PremiumPage extends StatefulWidget {
//   const PremiumPage({super.key});

//   @override
//   State<PremiumPage> createState() => _PremiumPageState();
// }

// class _PremiumPageState extends State<PremiumPage>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _controller;
//   late Animation<double> _fadeAnimation;

//   @override
//   void initState() {
//     super.initState();

//     _controller = AnimationController(
//       vsync: this,
//       duration: const Duration(seconds: 2),
//     );

//     _fadeAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeIn);

//     _controller.forward();
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final primaryColor = Get.theme.colorScheme.primary;
//     const bluishWhite = Color.fromARGB(255, 240, 246, 255); // slightly bluish

//     return Scaffold(
//      // backgroundColor: primaryColor,
//       body: Stack(
//         children: [
//           Positioned(
//             bottom: 10,
//             left: 0,
//             right: 0,
//             child: Text(
//               "Encryptor Incognito Pro",
//               textAlign: TextAlign.center,
//               style: Theme.of(
//                 context,
//               ).textTheme.bodySmall?.copyWith(color: Colors.white),
//             ),
//           ),
//           Center(
//             child: FadeTransition(
//               opacity: _fadeAnimation,
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   // Premium icon or logo

//                   // Welcome text
//                   Text(
//                     "Welcome!",
//                     style: TextStyle(
//                       fontSize: 40,
//                       fontWeight: FontWeight.bold,
//                       color: bluishWhite,
//                     ),
//                   ),

//                   Text(
//                     "${Get.find<ProfileController>().profile?.username}",
//                     style: TextStyle(
//                       fontSize: 28,
//                       fontWeight: FontWeight.w500,
//                       color: primaryColor,
//                     ),
//                   ),
//                   const SizedBox(height: 8),

//                   // App premium title
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
