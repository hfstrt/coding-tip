import 'package:coding_tip/features/post_view/screen/post_view_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  static HomeController get instance => Get.find<HomeController>();
  RxInt selectedIndex = 1.obs;

  Rx<List<Widget>> pages = Rx<List<Widget>>([Container(color: Colors.white,), PostViewScreen(), Container(color: Colors.white,)]);


}
