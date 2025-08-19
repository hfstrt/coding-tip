// controller
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MakePostController extends GetxController {
  static MakePostController get instance => Get.find<MakePostController>();

  // is media selected
  RxBool isMediaSelected = false.obs;

  // Text Editing
  RxString postText = "".obs;
  final TextEditingController textController = TextEditingController();

  // Styling
  Rx<Color> textColor = Colors.black.obs;
  Rx<Color> bgColor = Colors.grey[200]!.obs;

  // Font size & family
  RxDouble fontSize = 18.0.obs;
  RxString fontFamily = "Roboto".obs;
  Rx<Alignment> alignment = Alignment.topLeft.obs;

  // Alignment
  Rx<TextAlign> textAlign = TextAlign.left.obs;

  // Privacy dropdown
  final List<String> privacyOptions = ["Public", "Followers Only", "Private"];
  RxString selectedPrivacy = "Public".obs;
  RxBool isImageSelected = false.obs;
  RxBool isVideoSelected = false.obs;
  RxBool isPdfSelected = false.obs;

  // Fixed 10 colors
  final List<Color> colorOptions = [
    Colors.black,
    Colors.white,
    Colors.red,
    Colors.blue,
    Colors.green,
    Colors.purple,
    Colors.orange,
    Colors.teal,
    Colors.brown,
    Colors.pink,
  ];

  // Fonts
  final List<String> fontOptions = [
    "Roboto",
    "Lobster",
    "Oswald",
    "Pacifico",
    "Amarante",
    "Combo",
    "Vast Shadow",
    "Margarine",
    "DM Serif Text",
    "Heebo",
    "Shantell Sans",
  ];

  // --- Setters ---
  void setBgColor(Color color) => bgColor.value = color;

  void setTextColor(Color color) => textColor.value = color;

  void setPrivacy(String value) => selectedPrivacy.value = value;

  void setFontSize(double size) => fontSize.value = size;

  void setFontFamily(String font) => fontFamily.value = font;

  void setTextAlign(TextAlign align) => textAlign.value = align;
}
