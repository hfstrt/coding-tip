import 'dart:io';
import 'package:flutter/services.dart';
import 'package:coding_tip/features/home/controller/home_controller.dart';
import 'package:flutter/material.dart';
import 'package:coding_tip/app_importer.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetX<HomeController>(
      builder: (c) {
        DateTime? lastPressed;

        return PopScope(
          canPop: false, // Prevent default back navigation
          onPopInvokedWithResult: (didPop, result) async {
            if (didPop) return; // Already handled by Navigator

            if (c.selectedIndex.value != 0) {
              c.selectedIndex.value = 0;
            } else {
              // Double press to exit
              final now = DateTime.now();
              if (lastPressed == null ||
                  now.difference(lastPressed!) > const Duration(seconds: 2)) {
                lastPressed = now;
                SnackBarHelper.showMessage("Exit App", "Press back again to exit");
              } else {
                // ✅ Proper app exit
                if (Platform.isAndroid) {
                  SystemNavigator.pop(); // Close the app (recommended)
                } else if (Platform.isIOS) {
                  exit(0); // Force quit (Apple discourages this, but works)
                }
              }
            }
          },
          child: Scaffold(
            appBar: c.selectedIndex.value != 0
                ? null
                : AppBar(
              title: Row(
                children: [
                  InkWell(
                    onTap: () => Get.toNamed(AppRoutes.myProfile),
                    child: Container(
                      height: 44,
                      width: 44,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white,
                        image: c.controller.currentProfile.value?.profilePic == null
                            ? null
                            : DecorationImage(
                          image: NetworkImage(c.controller.currentProfile.value!.profilePic!),
                          fit: BoxFit.cover,
                        ),
                      ),
                      child: c.controller.currentProfile.value?.profilePic == null
                          ? const Icon(Icons.person, size: 33, color: Colors.grey)
                          : null,
                    ),
                  ),
                  gapSmW,
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(text: "Hi, ", style: xLargeBoldText),
                        TextSpan(
                          text: (c.controller.currentProfile.value?.name.split(" ").first ?? ""),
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
            body: c.pages.value[c.selectedIndex.value],
            bottomNavigationBar: BottomNavigationBar(
              elevation: 2,
              currentIndex: c.selectedIndex.value,
              showUnselectedLabels: true,
              onTap: (i) =>
              i == 2 ? Get.toNamed(AppRoutes.makePost) : c.selectedIndex.value = i,
              items: const [
                BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
                BottomNavigationBarItem(
                  icon: Icon(Icons.video_collection),
                  label: "Reel",
                ),
                BottomNavigationBarItem(icon: Icon(Icons.pages), label: "Post"),
                BottomNavigationBarItem(
                  icon: Icon(Icons.notifications),
                  label: "Notification",
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.settings),
                  label: "Settings",
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
