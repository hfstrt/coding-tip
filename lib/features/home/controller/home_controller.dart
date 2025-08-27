import 'package:coding_tip/features/notification/screen/notification_screen.dart';
import 'package:coding_tip/features/post/screen/make_post_screen.dart';
import 'package:coding_tip/features/post_view/screen/home_page_post_view.dart';
import 'package:coding_tip/features/post_view/screen/post_view_screen.dart';
import 'package:coding_tip/features/profile/controller/profile_controller.dart';
import 'package:coding_tip/features/setting/screen/setting.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class HomeController extends GetxController {
  static HomeController get instance => Get.find<HomeController>();
  RxInt selectedIndex = 1.obs;
  ProfileController controller = ProfileController.instance;

  Rx<List<Widget>> pages = Rx<List<Widget>>([
    HomePagePostView(),
    PostViewScreen(),
    MakePostScreen(),
    NotificationScreen(),
    SettingsScreen(),
  ]);
}
