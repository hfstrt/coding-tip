// screen
import 'package:coding_tip/app_importer.dart';
import 'package:coding_tip/features/post/controller/make_post_controller.dart';
import 'package:coding_tip/features/post/widgets/image_view.dart';
import 'package:coding_tip/features/post/widgets/text_style_dropdown.dart';
import 'package:coding_tip/themes/app_theme.dart';
import 'package:coding_tip/utils/select_file.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MakePostScreen extends StatelessWidget {
  MakePostScreen({super.key});

  final MakePostController controller = Get.put(MakePostController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          ThemeController.instance.isDarkMode ? Colors.black87 : Colors.white,
      appBar: AppBar(
        title: Text(
          "Create a Post",
          style: xLargeBoldText.copyWith(color: Colors.white),
        ),
        leading: IconButton(
          icon: const Icon(Icons.clear, color: Colors.white),
          onPressed: () => Get.back(),
        ),
        centerTitle: true,
        actions: [
          TextButton(
            onPressed: () {
              controller.isMediaSelected.toggle();
              debugPrint(
                "Posted: ${controller.textController.text}, "
                "Privacy: ${controller.selectedPrivacy.value}, "
                "Font: ${controller.fontFamily.value}, "
                "Size: ${controller.fontSize.value}, "
                "Align: ${controller.textAlign.value}",
              );
            },
            child: const Text(
              "Post",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(mediumPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile + Name + Dropdown
            Row(
              children: [
                const CircleAvatar(
                  radius: 25,
                  backgroundImage: NetworkImage(
                    "https://i.pravatar.cc/150?img=3",
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Ankit Kumar", style: mediumBoldText),
                      Obx(
                        () => DropdownButton<String>(
                          value: controller.selectedPrivacy.value,
                          isDense: true,
                          underline: const SizedBox(),
                          items:
                              controller.privacyOptions
                                  .map(
                                    (opt) => DropdownMenuItem(
                                      value: opt,
                                      child: Text(opt, style: smallText),
                                    ),
                                  )
                                  .toList(),
                          onChanged: (val) {
                            if (val != null) controller.setPrivacy(val);
                          },
                        ),
                      ),
                    ],
                  ),
                ),

                // Color selectors
              ],
            ),
            gapSmH,
            Obx(
              () => Visibility(
                visible: !controller.isMediaSelected.value,
                child: TextStyleDropdown(),
              ),
            ),
            Obx(
              () => Visibility(
                visible: !controller.isMediaSelected.value,
                child: gapH,
              ),
            ),

            // TextField with reactive bg + text color + font + align
            Expanded(
              flex: 2,
              child: Obx(
                () =>
                    controller.isMediaSelected.value
                        ? Padding(
                          padding: const EdgeInsets.all(mediumPadding),
                          child: TextField(
                            controller: controller.textController,
                            maxLines: null,
                            textAlign: controller.textAlign.value,
                            style: GoogleFonts.getFont(
                              controller.fontFamily.value,
                              fontSize: controller.fontSize.value,
                              color: controller.textColor.value,
                            ),
                            decoration: InputDecoration(
                              hintText: "What do you want to talk about?",
                              hintStyle: GoogleFonts.getFont(
                                controller.fontFamily.value,
                                fontSize: controller.fontSize.value,
                                color: controller.textColor.value.withValues(
                                  alpha: 0.6,
                                ),
                              ),
                              border: InputBorder.none,
                            ),
                          ),
                        )
                        : Container(
                          constraints: const BoxConstraints(
                            maxHeight: 500,
                            minHeight: 250,
                          ),
                          padding: const EdgeInsets.all(12),
                          alignment: controller.alignment.value,
                          decoration: BoxDecoration(
                            color: controller.bgColor.value,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: TextField(
                            controller: controller.textController,
                            maxLines: null,
                            textAlign: controller.textAlign.value,
                            style: GoogleFonts.getFont(
                              controller.fontFamily.value,
                              fontSize: controller.fontSize.value,
                              color: controller.textColor.value,
                            ),
                            decoration: InputDecoration(
                              hintText: "What do you want to talk about?",
                              hintStyle: GoogleFonts.getFont(
                                controller.fontFamily.value,
                                fontSize: controller.fontSize.value,
                                color: controller.textColor.value.withValues(
                                  alpha: 0.6,
                                ),
                              ),
                              border: InputBorder.none,
                            ),
                          ),
                        ),
              ),
            ),
            gapH,
            Obx(
              () => Visibility(
                visible: controller.isMediaSelected.value,
                child: Expanded(
                  flex: 4,
                  child: GridView.builder(
                    padding: const EdgeInsets.all(mediumPadding),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: mediumPadding,
                          crossAxisSpacing: mediumPadding,
                        ),
                    itemCount: 4,
                    itemBuilder: (context, index) {
                      return ImageView();
                    },
                  ),
                ),
              ),
            ),

            Obx(
              () => Visibility(
                visible: !controller.isMediaSelected.value,
                child: const Divider(),
              ),
            ),

            // Add Media Buttons
            Obx(
              () => Visibility(
                visible: !controller.isMediaSelected.value,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildPostOption(Icons.photo, "Photo", Colors.green, () {
                      SelectFile.pickImages();
                    }),
                    _buildPostOption(
                      Icons.videocam,
                      "Video",
                      Colors.purple,
                      () {
                        SelectFile.pickVideos();
                      },
                    ),
                    _buildPostOption(
                      Icons.picture_as_pdf,
                      "PDF",
                      Colors.red,
                      () {
                        SelectFile.pickPdfs();
                      },
                    ),
                  ],
                ),
              ),
            ),
            gapH,
          ],
        ),
      ),
    );
  }

  Widget _buildPostOption(
    IconData icon,
    String label,
    Color color,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      child: SizedBox(
        width: 70,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(icon, color: color),
            const SizedBox(height: 5),
            Text(label, style: smallText),
          ],
        ),
      ),
    );
  }
}
