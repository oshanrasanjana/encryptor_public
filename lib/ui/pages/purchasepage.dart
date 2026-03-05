// import 'dart:io';
// import 'package:encrypter/packagemng.dart';

// class PaymentPage extends StatefulWidget {
//   const PaymentPage({super.key});

//   @override
//   State<PaymentPage> createState() => _PaymentPageState();
// }

// class _PaymentPageState extends State<PaymentPage> {
//   final _controller = Get.find<PurchaseController>();

//   @override
//   initState() {
//     super.initState();
//     _controller.loadPacks();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           "Encryptor Incognito Pro",
//           style: TextStyle(
//             fontSize: 24,
//             fontWeight: FontWeight.w700,
//             color: Color.fromARGB(255, 240, 246, 254),
//           ),
//         ),
//         leading: IconButton(
//           onPressed: () => Get.backM(),
//           icon: Icon(Icons.arrow_back_ios_new, size: 30),
//         ),
//       ),
//       body: ExitProtectedPage(
//         isInternal: true,
//         child: Padding(
//           padding: const EdgeInsets.all(8),
//           child: SingleChildScrollView(
//             child: Obx(() {
//               final val = _controller.package.value;
//               return Column(
//                 spacing: 20,
//                 children: [
//                   SizedBox(height: 8),

//                   // =======================================================
//                   // == START: NEW "WHY PREMIUM" WIDGET
//                   // =======================================================
//                   Container(
//                     width: Get.width * 0.95,
//                     padding: EdgeInsets.all(16),
//                     decoration: BoxDecoration(
//                       gradient: LinearGradient(
//                         colors: [
//                           Color.fromARGB(255, 20, 60, 120), // Deeper blue
//                           Color.fromARGB(255, 30, 90, 150), // Lighter blue
//                         ],
//                         begin: Alignment.topLeft,
//                         end: Alignment.bottomRight,
//                       ),
//                       borderRadius: BorderRadius.circular(16),
//                       boxShadow: [
//                         BoxShadow(
//                           color: Color.fromARGB(
//                             255,
//                             20,
//                             60,
//                             120,
//                           ).withAlpha(125),
//                           blurRadius: 10,
//                           offset: Offset(0, 5),
//                         ),
//                       ],
//                     ),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           "Unlock Your Full Potential ✨",
//                           style: TextStyle(
//                             fontSize: 24,
//                             fontWeight: FontWeight.bold,
//                             color: Colors.white,
//                           ),
//                         ),
//                         SizedBox(height: 16),
//                         _buildFeatureRow(
//                           Icons.highlight_off, // Using a clearer 'off' icon
//                           "Go Completely Ad-Free",
//                           "Remove all banner and interruption ads.",
//                         ),
//                         _buildFeatureRow(
//                           Icons.all_inclusive, // Icon for 'unlimited'
//                           "Unlimited File Encryptions",
//                           "Remove the 5-file a Year limit.",
//                         ),
//                         _buildFeatureRow(
//                           Icons.sync_lock, // Icon for background sync/lock
//                           "Enable Background Operations",
//                           "Encrypt & decrypt large files without keeping the app open.",
//                         ),
//                         _buildFeatureRow(
//                           Icons.bolt, // Icon for 'power' or 'advanced'
//                           "All Advanced & Future Features",
//                           "Get immediate access to all pro features we add later.",
//                         ),
//                       ],
//                     ),
//                   ),
//                   // =======================================================
//                   // == END: NEW "WHY PREMIUM" WIDGET
//                   // =======================================================

//                   //Sectio 2/body
//                   Text(
//                     "Packages",
//                     style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
//                   ),
//                   if (_controller.isLoading.value == UserStatus.signedout)
//                     ListView.builder(
//                       padding: EdgeInsets.zero,
//                       shrinkWrap: true,
//                       itemCount: 3,
//                       physics: NeverScrollableScrollPhysics(),
//                       itemBuilder: (_, _) {
//                         return Shimmer.fromColors(
//                           baseColor: const Color.fromARGB(255, 70, 70, 70),
//                           highlightColor: const Color.fromARGB(
//                             255,
//                             180,
//                             180,
//                             180,
//                           ),
//                           child: Container(
//                             margin: const EdgeInsets.all(12),
//                             padding: const EdgeInsets.all(2),
//                             decoration: BoxDecoration(
//                               border: Border.all(
//                                 color: Get.theme.colorScheme.onSurface
//                                     .withAlpha(200),
//                                 width: 2,
//                               ),
//                             ),
//                             child: ListTile(
//                               title: _dummy(),
//                               subtitle: _dummy(),
//                             ),
//                           ),
//                         );
//                       },
//                     ),
//                   if (_controller.isLoading.value == UserStatus.failed)
//                     Center(
//                       child: Container(
//                         padding: EdgeInsets.all(12),
//                         width: Get.width * 0.95,
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(12),
//                           border: Border.all(color: Colors.red),
//                         ),
//                         child: Column(
//                           mainAxisSize: MainAxisSize.min,
//                           spacing: 8,
//                           children: [
//                             Text(
//                               "Oops!",
//                               style: Get.textTheme.bodyMedium?.copyWith(
//                                 color: Colors.red,
//                                 fontSize: 30,
//                                 fontWeight: FontWeight.w700,
//                               ),
//                             ),
//                             Text(
//                               _controller.error.value ?? "No Packages Found",
//                               textAlign: TextAlign.center,
//                               style: Get.textTheme.bodyMedium?.copyWith(
//                                 color: Colors.white,
//                                 fontSize: 24,
//                               ),
//                             ),
//                             LowRoundedButton(
//                               label: "Retry",
//                               maxsize: Size(Get.width * 0.7, 50),
//                               onPressed: _controller.loadPacks,
//                               foreground: Colors.white,
//                               background: Get.theme.colorScheme.primary,
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                   if (_controller.isLoading.value == UserStatus.signed)
//                     Column(
//                       spacing: 20,
//                       children: [
//                         _buildGlassCard(
//                           isSelect: val == Packages.forever,
//                           d: Packages.forever.data,
//                           onChange: () =>
//                               _controller.package.value = Packages.forever,
//                           lPrice: _controller.getLPFor(
//                             Packages.forever.data.id,
//                           ),
//                         ),
//                         _buildGlassCard(
//                           isSelect: val == Packages.monthly,
//                           d: Packages.monthly.data,
//                           onChange: () =>
//                               _controller.package.value = Packages.monthly,
//                           lPrice:
//                               '${_controller.getLPFor(Packages.monthly.data.id)} / month',
//                         ),
//                       ],
//                     ),

//                   LowRoundedButton(
//                     label: val == null
//                         ? "Select An Package "
//                         : "${val.data.isSubscribe ? "Subscribe Now" : "Activate Now"} (${_controller.getLP})",
//                     maxsize: Size(Get.width * 0.95, 80),
//                     foreground: Colors.white.withAlpha(val != null ? 255 : 100),
//                     background: Get.theme.colorScheme.primary.withAlpha(
//                       val != null ? 220 : 100,
//                     ),
//                     onPressed: val != null
//                         ? () => Purchase().startPurchase(
//                             _controller.getSelectedPkg!,
//                             _controller.currentProduct,
//                           )
//                         : null,
//                   ),
//                   //section 3 /stats
//                   Column(
//                     spacing: 8,
//                     children: [
//                       Text(
//                         "Current Status",
//                         style: TextStyle(
//                           fontSize: 24,
//                           fontWeight: FontWeight.w700,
//                         ),
//                       ),
//                       Text(
//                         "The Following Status Data Represent Your Limit For Free Version and Usage",
//                         textAlign: TextAlign.center,
//                         style: TextStyle(
//                           fontSize: 16,
//                           fontWeight: FontWeight.w400,
//                         ),
//                       ),
//                       Obx(
//                         () => Row(
//                           children: [
//                             UsageStatusTile(
//                               feature: "Encryptions",
//                               dailyLimit: 5,
//                               used: _controller.usage.value.encryptions,
//                             ),
//                             UsageStatusTile(
//                               feature: "Decryptions",
//                               dailyLimit: 3,
//                               used: _controller.usage.value.decryptions,
//                             ),
//                           ],
//                         ),
//                       ),
//                       FutureBuilder(
//                         future: SharedPref.getUsageReset(),
//                         builder: (_, snap) {
//                           return Text(
//                             "Usage Will Reset On ${snap.data?.toString().substring(0, 16)}",
//                             style: TextStyle(
//                               fontSize: 14,
//                               fontWeight: FontWeight.w600,
//                             ),
//                           );
//                         },
//                       ),
//                       TextButton(
//                         onPressed: () async {
//                           final main = Get.find<MainController>();
//                           final img = await Get.bottomSheet(
//                             Container(
//                               width: Get.width,
//                               padding: EdgeInsets.all(12),
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.only(
//                                   topLeft: Radius.circular(12),
//                                   topRight: Radius.circular(12),
//                                 ),
//                               ),
//                               child: Column(
//                                 mainAxisSize: MainAxisSize.min,
//                                 spacing: 12,
//                                 children: [
//                                   GestureDetector(
//                                     onTap: () => Get.backM(),
//                                     child: Container(
//                                       width: Get.width * 0.35,
//                                       height: 5,
//                                       decoration: BoxDecoration(
//                                         borderRadius: BorderRadius.circular(20),
//                                         color: Get.theme.colorScheme.primary,
//                                       ),
//                                     ),
//                                   ),
//                                   Text(
//                                     "Reactivate Premium",
//                                     style: Theme.of(context)
//                                         .textTheme
//                                         .headlineSmall
//                                         ?.copyWith(
//                                           color: Colors.white,
//                                           fontWeight: FontWeight.bold,
//                                         ),
//                                   ),
//                                   Padding(
//                                     padding: EdgeInsets.only(left: 8.0),
//                                     child: Row(
//                                       children: [
//                                         Text(
//                                           "Seected Proof : ",
//                                           style: Theme.of(context)
//                                               .textTheme
//                                               .headlineSmall
//                                               ?.copyWith(color: Colors.white),
//                                         ),
//                                         ButtonAnimator(
//                                           callback: () async {
//                                             final p = await selectAPicture(
//                                               "Proof Of Purchase Picture",
//                                             );
//                                             if (p == null) return;
//                                             main.image.value = p;
//                                             showSnack(
//                                               title: "Success!",
//                                               description: "Image Updated",
//                                               type: SnackType.success,
//                                             );
//                                           },
//                                           noOverlay: true,
//                                           inside: true,
//                                           action: 'add_image_yearbook',
//                                           child: Obx(
//                                             () => Container(
//                                               decoration: BoxDecoration(
//                                                 color: Get
//                                                     .theme
//                                                     .colorScheme
//                                                     .primary,
//                                                 borderRadius:
//                                                     BorderRadius.circular(8),
//                                               ),
//                                               height: 60,
//                                               width: 60,
//                                               margin: EdgeInsets.symmetric(
//                                                 horizontal: 4,
//                                               ),
//                                               child: main.image.value == null
//                                                   ? Icon(
//                                                       Icons
//                                                           .add_a_photo_outlined,
//                                                       color: Colors.white,
//                                                     )
//                                                   : ClipRRect(
//                                                       borderRadius:
//                                                           BorderRadius.circular(
//                                                             8,
//                                                           ),
//                                                       child: Image.file(
//                                                         File(main.image.value!),
//                                                         fit: BoxFit.cover,
//                                                       ),
//                                                     ),
//                                             ),
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                   LowRoundedButton(
//                                     label: "Submit",
//                                     maxsize: Size(Get.width * 0.9, 55),
//                                     foreground: Colors.white,
//                                     background: Get.theme.colorScheme.primary,
//                                     onPressed: () {
//                                       if (main.image.value == null) {
//                                         showSnack(
//                                           title: "No File",
//                                           description:
//                                               "lease Select an Image File to Continue",
//                                           type: SnackType.warning,
//                                         );
//                                         return;
//                                       }
//                                       Get.backM(result: main.image.value);
//                                       main.image.value = null;
//                                     },
//                                   ),
//                                 ],
//                               ),
//                             ),
//                             backgroundColor: Get.theme.colorScheme.surface,
//                           );
//                           if (img != null) {
//                             final res = await FirebaseStr.uploadProofPic(img);
//                             if (res == null) {
//                               showSnack(
//                                 title: "Failed to Upload!",
//                                 description:
//                                     "Purchase Proof Uploading Operation Failed",
//                                 type: SnackType.failure,
//                               );
//                             } else {
//                               showSnack(
//                                 title: "Congratulations!",
//                                 description:
//                                     "Purchase Proof Uploaded Succesfully and We'll Nortify You When We Approve",
//                                 type: SnackType.success,
//                               );
//                             }
//                           }
//                         },
//                         style: TextButton.styleFrom(
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadiusGeometry.circular(8),
//                           ),
//                         ),
//                         child: Text(
//                           "Submit Old Purchase Recipt",
//                           style: TextStyle(
//                             fontSize: 14,
//                             fontWeight: FontWeight.w600,
//                           ),
//                         ),
//                       ),
//                       SizedBox(height: 8),
//                     ],
//                   ),
//                 ],
//               );
//             }),
//           ),
//         ),
//       ),
//     );
//   }

//   // =======================================================
//   // == START: NEW HELPER WIDGET FOR FEATURE ROW
//   // =======================================================
//   Widget _buildFeatureRow(IconData icon, String title, String subtitle) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 8.0),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Icon(icon, color: Colors.lightBlue[100], size: 28),
//           SizedBox(width: 16),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   title,
//                   style: TextStyle(
//                     fontSize: 18,
//                     fontWeight: FontWeight.w600,
//                     color: Colors.white,
//                   ),
//                 ),
//                 SizedBox(height: 4),
//                 Text(
//                   subtitle,
//                   style: TextStyle(
//                     fontSize: 15,
//                     fontWeight: FontWeight.w400,
//                     color: Colors.white.withAlpha(200),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//   // =======================================================
//   // == END: NEW HELPER WIDGET
//   // =======================================================

//   Widget _buildGlassCard({
//     required bool isSelect,
//     required String lPrice,
//     required SubscriptionData d,
//     required VoidCallback onChange,
//   }) {
//     final theme = Get.theme;
//     return GestureDetector(
//       onTap: onChange,
//       child: Stack(
//         children: [
//           Container(
//             width: double.infinity,
//             padding: const EdgeInsets.all(20),
//             decoration: BoxDecoration(
//               color: theme.colorScheme.surface.withValues(alpha: 0.8),
//               borderRadius: BorderRadius.circular(12),
//               border: Border.all(
//                 color: isSelect
//                     ? theme.colorScheme.primary.withAlpha(150)
//                     : Colors.white.withAlpha(150),
//               ),
//             ),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   d.label,
//                   style: theme.textTheme.headlineSmall?.copyWith(
//                     fontWeight: FontWeight.bold,
//                     color: theme.colorScheme.onSurface,
//                   ),
//                 ),
//                 const SizedBox(height: 6),
//                 RichText(
//                   text: TextSpan(
//                     text: lPrice,
//                     style: theme.textTheme.titleLarge?.copyWith(
//                       color: theme.colorScheme.primary,
//                       fontSize: 24,
//                       fontWeight: FontWeight.w600,
//                     ),
//                     children: [
//                       TextSpan(
//                         text: " (${d.price})",
//                         style: TextStyle(
//                           color: theme.colorScheme.onSurface.withAlpha(200),
//                           fontSize: 18,
//                           fontWeight: FontWeight.w400,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 const SizedBox(height: 12),
//                 Text(
//                   d.description,
//                   style: theme.textTheme.bodyMedium?.copyWith(
//                     color: theme.colorScheme.onSurface.withAlpha(200),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           Positioned(
//             top: 8,
//             right: 8,
//             child: Container(
//               padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
//               decoration: BoxDecoration(
//                 color: theme.colorScheme.secondary,
//                 borderRadius: BorderRadius.circular(8),
//               ),
//               child: Text(
//                 d.tag,
//                 style: theme.textTheme.labelSmall?.copyWith(
//                   color: theme.colorScheme.onPrimary,
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _dummy() {
//     return Padding(
//       padding: const EdgeInsets.all(4),
//       child: Column(
//         spacing: 4,
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Container(width: Get.width, height: 12, color: Colors.white),
//           Container(width: Get.width * 0.65, height: 9, color: Colors.white),
//         ],
//       ),
//     );
//   }
// }

// class UsageStatusTile extends StatelessWidget {
//   final String feature;
//   final int dailyLimit;
//   final int used;

//   const UsageStatusTile({
//     super.key,
//     required this.feature,
//     required this.dailyLimit,
//     required this.used,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final remaining = (dailyLimit - used).clamp(0, dailyLimit);
//     final usagePercent = dailyLimit == 0 ? 0.0 : used / dailyLimit;

//     return Expanded(
//       child: Container(
//         margin: const EdgeInsets.all(8),
//         padding: const EdgeInsets.all(16),
//         decoration: BoxDecoration(
//           color: Get.theme.colorScheme.surface,
//           borderRadius: BorderRadius.circular(12),
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           spacing: 8,
//           children: [
//             Text(
//               feature,
//               style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
//             ),
//             LinearProgressIndicator(
//               value: usagePercent.clamp(0.0, 1.0),
//               backgroundColor: Colors.grey.shade300,
//               color: usagePercent >= 1
//                   ? Colors.red
//                   : usagePercent >= 0.75
//                   ? Colors.orange
//                   : Colors.green,
//               minHeight: 6,
//               borderRadius: BorderRadius.circular(4),
//             ),
//             Text(
//               "Used: $used / $dailyLimit",
//               style: const TextStyle(
//                 fontSize: 14,
//                 fontWeight: FontWeight.w500,
//                 color: Colors.white70,
//               ),
//             ),
//             Text(
//               "Remaining: $remaining",
//               style: TextStyle(
//                 fontSize: 13,
//                 fontWeight: FontWeight.w400,
//                 color: remaining == 0 ? Colors.red : Colors.lightGreen,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }


// //TODO: updated with latest ui and made chan ges per new business model 