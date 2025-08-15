import 'package:coding_tip/features/home/controller/home_controller.dart';
import 'package:get/get.dart';

class GeneralBindings extends Bindings {

  @override
  void dependencies() {
    Get.put(HomeController(), permanent: true);
  }
}

