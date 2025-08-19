import 'package:coding_tip/app_importer.dart';
import 'package:coding_tip/features/post/controller/make_post_controller.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart' show GoogleFonts;

class TextStyleDropdown extends StatelessWidget {
  const TextStyleDropdown({super.key});


  @override
  Widget build(BuildContext context) {
    final MakePostController controller = MakePostController.instance;

    return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          gapW,
          // Font Family
          Expanded(
            child: PopupMenuButton<String>(
              onSelected: (value) {
                if (value.startsWith("font:")) {
                  controller.setFontFamily(value.replaceFirst("font:", ""));
                } else if (value.startsWith("size:")) {
                  controller.setFontSize(
                    double.parse(value.replaceFirst("size:", "")),
                  );
                } else if (value.startsWith("align:")) {
                  switch (value.replaceFirst("align:", "")) {
                    case "left":
                      controller.setTextAlign(TextAlign.left);
                      break;
                    case "center":
                      controller.setTextAlign(TextAlign.center);
                      break;
                    case "right":
                      controller.setTextAlign(TextAlign.right);
                      break;
                  }
                } else if (value.startsWith("position:")) {
                  // For Alignment
                  switch (value.replaceFirst("position:", "")) {
                    case "topLeft":
                      controller.alignment.value = Alignment.topLeft;
                      break;
                    case "centerLeft":
                      controller.alignment.value = Alignment.centerLeft;
                      break;
                    case "bottomLeft":
                      controller.alignment.value = Alignment.bottomLeft;
                      break;
                    case "topCenter":
                      controller.alignment.value = Alignment.topCenter;
                      break;
                    case "center":
                      controller.alignment.value = Alignment.center;
                      break;
                    case "bottomCenter":
                      controller.alignment.value = Alignment.bottomCenter;
                      break;
                    case "topRight":
                      controller.alignment.value = Alignment.topRight;
                      break;
                    case "centerRight":
                      controller.alignment.value = Alignment.centerRight;
                      break;
                    case "bottomRight":
                      controller.alignment.value = Alignment.bottomRight;
                      break;
                  }
                }
              },
              itemBuilder:
                  (context) => [
                PopupMenuItem(
                  enabled: false,
                  child: Text(
                    "Font Family",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                ...controller.fontOptions.map(
                      (font) => PopupMenuItem(
                    value: "font:$font",
                    child: Text(font, style: GoogleFonts.getFont(font)),
                  ),
                ),
                PopupMenuDivider(),
                PopupMenuItem(
                  enabled: false,
                  child: Text(
                    "Font Size",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                ...[14, 16, 18, 20, 24, 28, 32, 48, 64].map(
                      (size) => PopupMenuItem(
                    value: "size:$size",
                    child: Text(size.toString()),
                  ),
                ),
                PopupMenuDivider(),
                PopupMenuItem(
                  enabled: false,
                  child: Text(
                    "Text Align",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                const PopupMenuItem(
                  value: "align:left",
                  child: Icon(Icons.format_align_left),
                ),
                const PopupMenuItem(
                  value: "align:center",
                  child: Icon(Icons.format_align_center),
                ),
                const PopupMenuItem(
                  value: "align:right",
                  child: Icon(Icons.format_align_right),
                ),
                PopupMenuDivider(),
                PopupMenuItem(
                  enabled: false,
                  child: Text(
                    "Position",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                const PopupMenuItem(
                  value: "position:topLeft",
                  child: Text("Top Left"),
                ),
                const PopupMenuItem(
                  value: "position:centerLeft",
                  child: Text("Center Left"),
                ),
                const PopupMenuItem(
                  value: "position:bottomLeft",
                  child: Text("Bottom Left"),
                ),
                const PopupMenuItem(
                  value: "position:topCenter",
                  child: Text("Top Center"),
                ),
                const PopupMenuItem(
                  value: "position:center",
                  child: Text("Center"),
                ),
                const PopupMenuItem(
                  value: "position:bottomCenter",
                  child: Text("Bottom Center"),
                ),
                const PopupMenuItem(
                  value: "position:topRight",
                  child: Text("Top Right"),
                ),
                const PopupMenuItem(
                  value: "position:centerRight",
                  child: Text("Center Right"),
                ),
                const PopupMenuItem(
                  value: "position:bottomRight",
                  child: Text("Bottom Right"),
                ),
              ],
              child: Obx(
                    () => Container(
                  padding: EdgeInsets.all(mediumPadding),
                  decoration: BoxDecoration(
                    color: controller.bgColor.value,
                    borderRadius: BorderRadius.circular(mediumBorderRadius),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.text_fields,
                        color: controller.textColor.value,
                      ),
                      SizedBox(width: 8),
                      Text(
                        "Text Controls",
                        style: mediumText.copyWith(
                          color: controller.textColor.value,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),


          // gap
          gapW,

          // color picker
          Expanded(
            child: PopupMenuButton<String>(
              onSelected: (value) {
                if (value.startsWith("bg:")) {
                  controller.setBgColor(
                    Color(int.parse(value.replaceFirst("bg:", ""))),
                  );
                } else if (value.startsWith("tx:")) {
                  controller.setTextColor(
                    Color(int.parse(value.replaceFirst("tx:", ""))),
                  );
                }
              },
              itemBuilder:
                  (context) => [
                PopupMenuItem(
                  enabled: false,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text(
                        "Background",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: darkRed,
                        ),
                      ),
                      gapXsW,
                      Text(
                        "Text Color",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: darkRed,
                        ),
                      ),
                    ],
                  ),
                ),
                ...List.generate(controller.colorOptions.length, (i) {
                  final bgColor = controller.colorOptions[i];
                  final txColor = controller.colorOptions[i];
                  return PopupMenuItem(
                    value: "bg:$bgColor,tx:$txColor",
                    // combined, but we’ll split on tap
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                          onTap: () => controller.setBgColor(bgColor),
                          child: Container(
                            height: 40,
                            width: 40,
                            decoration: BoxDecoration(
                              color: bgColor,
                              borderRadius: BorderRadius.circular(
                                xxLargeBorderRadius,
                              ),
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () => controller.setTextColor(txColor),
                          child: Container(
                            height: 40,
                            width: 40,
                            decoration: BoxDecoration(
                              color: txColor,
                              borderRadius: BorderRadius.circular(
                                xxLargeBorderRadius,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }),
              ],
              child: Obx(
                    () => Container(
                  padding: EdgeInsets.all(mediumPadding),
                  decoration: BoxDecoration(
                    color: controller.bgColor.value,
                    borderRadius: BorderRadius.circular(mediumBorderRadius),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.color_lens,
                        color: controller.textColor.value,
                      ),
                      Text(
                        "Colors",
                        style: mediumText.copyWith(
                          color: controller.textColor.value,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          gapW,

        ],
      );


  }
}
