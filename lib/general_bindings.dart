import 'package:coding_tip/features/chat/controller/chat_controller.dart';
import 'package:coding_tip/features/home/controller/home_controller.dart';
import 'package:coding_tip/features/message/controller/message_controller.dart';
import 'package:coding_tip/features/notification/controller/notification_controller.dart';
import 'package:coding_tip/features/post/controller/make_post_controller.dart';
import 'package:coding_tip/features/post_view/controller/post_view_controller.dart';
import 'package:coding_tip/features/profile/controller/profile_controller.dart';
import 'package:coding_tip/features/search/controller/search_controller.dart';
import 'package:coding_tip/features/setting/controller/setting_controller.dart';
import 'package:coding_tip/themes/app_theme.dart';
import 'package:get/get.dart';

import 'features/profile/screen/profile_screen.dart';

class GeneralBindings extends Bindings {

  @override
  void dependencies() {
    Get.put(HomeController(), permanent: true);
    Get.put(ProfileController(), permanent: true);
    Get.put(PostViewController(), permanent: true);
    Get.put(MakePostController(), permanent: true);
    Get.put(ThemeController(), permanent: true);
    Get.lazyPut(() => SettingsController(),fenix: true);
    Get.lazyPut(() => NotificationController(),fenix: true);
    Get.lazyPut(() => MySearchController(),fenix: true);
    Get.lazyPut(() => MessageController(),fenix: true);
  }
}

