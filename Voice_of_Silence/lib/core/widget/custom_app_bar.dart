// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:get/get_core/src/get_main.dart';
// import '../../view/notifications_screen/notifications_screen.dart';
// import '../resources/assets_manager.dart';
// import '../resources/color_manager.dart';
//
// class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
//   CustomAppBar({
//     super.key,
//   });
//
//   // final notificationController = Get.find<NotificationController>();
//
//   @override
//   Widget build(BuildContext context) {
//     return AppBar(
//       backgroundColor: ColorManager.primary,
//       actions: [
//         // Obx(() {
//         //   //final itemCount = cartController.totalItems;
//         //   return Stack(
//         //     children: [
//         //       IconButton(
//         //         icon: Image.asset(IconsAssets.cart),
//         //         onPressed: () => Get.to(() => const CartScreen()),
//         //         tooltip: 'Cart',
//         //       ),
//         //       if (itemCount > 0)
//         //         Positioned(
//         //           right: 8,
//         //           top: 3,
//         //           child: Container(
//         //             padding: const EdgeInsets.all(4),
//         //             decoration: const BoxDecoration(
//         //               color: Colors.green,
//         //               shape: BoxShape.circle,
//         //             ),
//         //             constraints: const BoxConstraints(
//         //               minWidth: 16,
//         //               minHeight: 16,
//         //             ),
//         //             child: Text(
//         //               '$itemCount',
//         //               style: const TextStyle(
//         //                 color: Colors.white,
//         //                 fontSize: 10,
//         //                 fontWeight: FontWeight.bold,
//         //               ),
//         //               textAlign: TextAlign.center,
//         //             ),
//         //           ),
//         //         ),
//         //     ],
//         //   );
//         // }),
//       ],
//       title: Image.asset(IconsAssets.brandName),
//       centerTitle: true,
//       elevation: 0,
//       leading: Obx(() {
//         //final unreadCount = notificationController.unreadCount.value;
//         return Stack(
//           children: [
//             IconButton(
//               onPressed: () {
//                 Get.to(() => const NotificationsScreen());
//               },
//               tooltip: 'Notifications',
//               icon: Image.asset(IconsAssets.notification),
//             ),
//             // if (unreadCount > 0)
//             //   Positioned(
//             //     right: 8,
//             //     top: 8,
//             //     child: Container(
//             //       padding: const EdgeInsets.all(4),
//             //       decoration: const BoxDecoration(
//             //         color: Colors.red,
//             //         shape: BoxShape.circle,
//             //       ),
//             //       constraints: const BoxConstraints(
//             //         minWidth: 16,
//             //         minHeight: 16,
//             //       ),
//             //       child: Text(
//             //         '$unreadCount',
//             //         style: const TextStyle(
//             //           color: Colors.white,
//             //           fontSize: 10,
//             //           fontWeight: FontWeight.bold,
//             //         ),
//             //         textAlign: TextAlign.center,
//             //       ),
//             //     ),
//             //   ),
//           ],
//         );
//       }),
//     );
//   }
//
//   @override
//   Size get preferredSize => const Size.fromHeight(kToolbarHeight);
// }
