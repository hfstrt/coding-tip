// import 'dart:io';
// import 'package:flutter/services.dart';
// import 'package:coding_tip/features/home/controller/home_controller.dart';
// import 'package:flutter/material.dart';
// import 'package:coding_tip/app_importer.dart';
//
// class HomeScreen extends StatelessWidget {
//   const HomeScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return GetX<HomeController>(
//       builder: (c) {
//         DateTime? lastPressed;
//
//         return PopScope(
//           canPop: false, // Prevent default back navigation
//           onPopInvokedWithResult: (didPop, result) async {
//             if (didPop) return; // Already handled by Navigator
//
//             if (c.selectedIndex.value != 0) {
//               c.selectedIndex.value = 0;
//             } else {
//               // Double press to exit
//               final now = DateTime.now();
//               if (lastPressed == null ||
//                   now.difference(lastPressed!) > const Duration(seconds: 2)) {
//                 lastPressed = now;
//                 SnackBarHelper.showMessage("Exit App", "Press back again to exit");
//                 // SnackBarHelper.showMessage(
//                 //   "Exit App",
//                 //   "Press back again to exit",
//                 //   snackPosition: SnackPosition.BOTTOM,
//                 //   backgroundColor: darkRed,
//                 //   colorText: Colors.white,
//                 //   margin: const EdgeInsets.all(mediumMargin),
//                 //   borderRadius: smallBorderRadius,
//                 //   duration: const Duration(seconds: 2), // auto dismiss
//                 // );
//               } else {
//                 // ✅ Proper app exit
//                 if (Platform.isAndroid) {
//                   SystemNavigator.pop(); // Close the app (recommended)
//                 } else if (Platform.isIOS) {
//                   exit(0); // Force quit (Apple discourages this, but works)
//                 }
//               }
//             }
//           },
//           child: Scaffold(
//             appBar: c.selectedIndex.value != 0
//                 ? null
//                 : AppBar(
//               title: Row(
//                 children: [
//                   InkWell(
//                     onTap: () => Get.toNamed(AppRoutes.myProfile),
//                     child: const CircleAvatar(
//                       radius: 22,
//                       backgroundImage: NetworkImage(myImage),
//                     ),
//                   ),
//                   gapSmW,
//                   RichText(
//                     text: TextSpan(
//                       children: [
//                         TextSpan(text: "Hi, ", style: xLargeBoldText),
//                         TextSpan(text: "User", style: xLargeText),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//               actions: [
//                 IconButton(
//                   icon: const Icon(
//                     Icons.search,
//                     color: Colors.white,
//                     size: mediumIconSize,
//                   ),
//                   onPressed: () {
//                     Get.toNamed(AppRoutes.search);
//                   },
//                 ),
//                 gapXsW,
//                 IconButton(
//                   icon: const Icon(
//                     Icons.message,
//                     color: Colors.white,
//                     size: mediumIconSize,
//                   ),
//                   onPressed: () {
//                     Get.toNamed(AppRoutes.message);
//                   },
//                 ),
//                 gapW,
//               ],
//             ),
//             body: c.pages.value[c.selectedIndex.value],
//             bottomNavigationBar: BottomNavigationBar(
//               elevation: 2,
//               currentIndex: c.selectedIndex.value,
//               showUnselectedLabels: true,
//               onTap: (i) =>
//               i == 2 ? Get.toNamed(AppRoutes.makePost) : c.selectedIndex.value = i,
//               items: const [
//                 BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
//                 BottomNavigationBarItem(
//                   icon: Icon(Icons.video_collection),
//                   label: "Reel",
//                 ),
//                 BottomNavigationBarItem(icon: Icon(Icons.pages), label: "Post"),
//                 BottomNavigationBarItem(
//                   icon: Icon(Icons.notifications),
//                   label: "Notification",
//                 ),
//                 BottomNavigationBarItem(
//                   icon: Icon(Icons.settings),
//                   label: "Settings",
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }
// }




import 'dart:io';
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:coding_tip/app_importer.dart';
import 'package:coding_tip/features/home/controller/home_controller.dart';
import 'package:coding_tip/features/auth/controller/auth_controller.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  DateTime? lastPressed; // 👈 state me rakha (rebuild me reset nahi hoga)

  final authController = Get.find<AuthController>();
  final homeController = Get.put(HomeController());

  Future<bool> _onWillPop() async {
    if (homeController.selectedIndex.value != 0) {
      homeController.selectedIndex.value = 0;
      return false;
    } else {
      final now = DateTime.now();
      if (lastPressed == null ||
          now.difference(lastPressed!) > const Duration(seconds: 2)) {
        lastPressed = now;
        SnackBarHelper.showMessage("Exit App", "Press back again to exit");
        return false;
      } else {
        if (Platform.isAndroid) {
          SystemNavigator.pop();
        } else if (Platform.isIOS) {
          exit(0);
        }
        return true;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return WillPopScope(
        onWillPop: _onWillPop,
        child: Scaffold(
          appBar: homeController.selectedIndex.value != 0
              ? null
              : AppBar(
            title: Row(
              children: [
                InkWell(
                  onTap: () => Get.toNamed(AppRoutes.myProfile),
                  child: const CircleAvatar(
                    radius: 22,
                    backgroundImage: NetworkImage(myImage),
                  ),
                ),
                gapSmW,
                RichText(
                  text: TextSpan(
                    children: [
                      const TextSpan(text: "Hi, ", style: xLargeBoldText),
                      TextSpan(
                        text: authController.currentUser.value?.name ??
                            "User", // 👈 null safe user name
                        style: xLargeText,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            actions: [
              IconButton(
                icon: const Icon(
                  Icons.search,
                  color: Colors.white,
                  size: mediumIconSize,
                ),
                onPressed: () {
                  Get.toNamed(AppRoutes.search);
                },
              ),
              gapXsW,
              IconButton(
                icon: const Icon(
                  Icons.message,
                  color: Colors.white,
                  size: mediumIconSize,
                ),
                onPressed: () {
                  Get.toNamed(AppRoutes.message);
                },
              ),
              gapW,
            ],
          ),
          body: homeController.pages.isNotEmpty
              ? homeController.pages[homeController.selectedIndex.value]
              : const Center(child: CircularProgressIndicator()),
          bottomNavigationBar: BottomNavigationBar(
            elevation: 2,
            currentIndex: homeController.selectedIndex.value,
            showUnselectedLabels: true,
            onTap: (i) => i == 2
                ? Get.toNamed(AppRoutes.makePost)
                : homeController.selectedIndex.value = i,
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
              BottomNavigationBarItem(
                  icon: Icon(Icons.video_collection), label: "Reel"),
              BottomNavigationBarItem(icon: Icon(Icons.pages), label: "Post"),
              BottomNavigationBarItem(
                  icon: Icon(Icons.notifications), label: "Notification"),
              BottomNavigationBarItem(
                  icon: Icon(Icons.settings), label: "Settings"),
            ],
          ),
        ),
      );
    });
  }
}

