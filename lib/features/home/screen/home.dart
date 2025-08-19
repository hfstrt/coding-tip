import 'package:coding_tip/features/home/controller/home_controller.dart';
import 'package:flutter/material.dart';
import 'package:coding_tip/app_importer.dart';
import 'package:get/get.dart';


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetX<HomeController>(
      builder: (c) {
        return Scaffold(
          appBar: c.selectedIndex.value != 0 ? null : AppBar(
          backgroundColor: darkRed,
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
                Icons.notifications,
                color: Colors.white,
                size: largeIconSize,
              ),
              onPressed: () {
                debugPrint("Notification clicked");
              },
            ),
            gapW,
          ],
        ),
          body: c.pages.value[c.selectedIndex.value],
          bottomNavigationBar: BottomNavigationBar(
            selectedItemColor: darkRed,
            elevation: 2,
            unselectedItemColor: Colors.grey,
            currentIndex: c.selectedIndex.value,
            showUnselectedLabels: true,
            onTap: (i) => i == 2?Get.toNamed(AppRoutes.makePost) : c.selectedIndex.value = i,
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
              BottomNavigationBarItem(icon: Icon(Icons.video_collection), label: "Reel"),
              BottomNavigationBarItem(icon: Icon(Icons.pages), label: "Post"),
              BottomNavigationBarItem(icon: Icon(Icons.settings), label: "Settings"),
            ],
          ),
        );
      },
    );
  }
}