import 'package:coding_tip/features/home/controller/home_controller.dart';
import 'package:flutter/material.dart';
import 'package:coding_tip/app_importer.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetX<HomeController>(
      builder: (c) {
        return Scaffold(
          appBar:
              c.selectedIndex.value != 0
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
                              TextSpan(text: "Hi, ", style: xLargeBoldText),
                              TextSpan(text: "User", style: xLargeText),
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
                          debugPrint("Search clicked");
                        },
                      ),gapXsW,
                      IconButton(
                        icon: const Icon(
                          Icons.message,
                          color: Colors.white,
                          size: mediumIconSize,
                        ),
                        onPressed: () {
                          Get.toNamed(AppRoutes.message);
                          debugPrint("Message clicked");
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
            onTap:
                (i) =>
                    i == 2
                        ? Get.toNamed(AppRoutes.makePost)
                        : c.selectedIndex.value = i,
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
        );
      },
    );
  }
}
