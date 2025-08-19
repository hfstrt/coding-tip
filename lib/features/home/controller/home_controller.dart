import 'package:coding_tip/features/post/screen/make_post_screen.dart';
import 'package:coding_tip/features/post_view/screen/home_page_post_view.dart';
import 'package:coding_tip/features/post_view/screen/post_view_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../post_view/screen/settings/settings_screen.dart';

// import '../../post_view/screen/settings/settings_screen.dart';
//
// class HomeController extends GetxController {
//   static HomeController get instance => Get.find<HomeController>();
//   RxInt selectedIndex = 1.obs;
//
//   Rx<List<Widget>> pages = Rx<List<Widget>>([
//     HomePagePostView(),
//     PostViewScreen(),
//     Container(color: Colors.white),
//     SettingsScreen(),
//     // Container(color: Colors.white),
//   ]);
// }


class HomeController extends GetxController {
  static HomeController get instance => Get.find<HomeController>();
  RxInt selectedIndex = 1.obs;

  Rx<List<Widget>> pages = Rx<List<Widget>>([
    HomePagePostView(),
    PostViewScreen(),
    MakePostScreen(),
    SettingsScreen(),
  ]);

  @override
  void onInit() {
    super.onInit();
    // register controller lazily
    if (!Get.isRegistered<SettingsController>()) {
      Get.lazyPut(() => SettingsController());
    }
  }
}
