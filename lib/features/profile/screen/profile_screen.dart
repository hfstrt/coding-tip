import 'dart:ui';
import 'package:coding_tip/features/profile/controller/profile_controller.dart';
import 'package:coding_tip/features/profile/widgets/full_screen_image.dart';
import 'package:flutter/material.dart';
import 'package:coding_tip/app_importer.dart';

class ProfileScreen extends StatelessWidget {
  final bool isMyProfile;

  const ProfileScreen({super.key, required this.isMyProfile});

  @override
  Widget build(BuildContext context) {
    ProfileController controller = ProfileController.instance;
    final double statusBarHeight = MediaQuery.of(context).padding.top;

    return Scaffold(
      floatingActionButton:
          !isMyProfile
              ? null
              : FloatingActionButton(
                onPressed: () {
                  Get.toNamed(AppRoutes.makePost);
                },
                backgroundColor: darkRed,
                elevation: 0,
                child: const Icon(Icons.add, size: 28, color: Colors.white),
              ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      body: Column(
        children: [
          // ---------------- Profile Header ----------------
          Container(
            height: 170 + statusBarHeight,
            decoration: const BoxDecoration(gradient: appGradient),
            padding: EdgeInsets.only(
              top: statusBarHeight + largePadding,
              right: largePadding,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Profile image + edit
                Container(
                  height: 120,
                  width: 120,
                  margin: const EdgeInsets.symmetric(horizontal: largeMargin),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      GestureDetector(
                        onTap: () {
                          Get.dialog(
                            Center(
                              child: SizedBox(
                                height: 500,
                                child: FullScreenImage(imageUrl: userImage),
                              ),
                            ),
                          );
                        },
                        child: Container(
                          height: 120,
                          width: 120,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white,
                            image: DecorationImage(
                              image: NetworkImage(userImage),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),

                      // Glassy Edit Button at Bottom
                      Visibility(
                        visible: isMyProfile,
                        child: Positioned(
                          bottom: 0,
                          child: ClipRRect(
                            borderRadius: const BorderRadius.vertical(
                              bottom: Radius.circular(60),
                            ),
                            child: BackdropFilter(
                              filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                              child: Container(
                                height: 40,
                                width: 115,
                                decoration: BoxDecoration(
                                  color: Colors.black.withValues(alpha: 0.3),
                                  borderRadius: const BorderRadius.vertical(
                                    bottom: Radius.circular(60),
                                  ),
                                ),
                                child: TextButton.icon(
                                  icon: const Icon(
                                    Icons.edit,
                                    color: Colors.white,
                                    size: 18,
                                  ),
                                  label: Text(
                                    "Edit",
                                    style: mediumText.copyWith(
                                      color: Colors.white,
                                    ),
                                  ),
                                  style: TextButton.styleFrom(
                                    padding: EdgeInsets.zero,
                                  ),
                                  onPressed: () {SelectFile.pickImages();},
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Right side info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (isMyProfile) gapH,
                      Text(
                        "Coding Tip",
                        style: xLargeBoldText.copyWith(color: Colors.white),
                      ),
                      Text(
                        "flutterDevelper@codingtip",
                        style: mediumText.copyWith(color: Colors.white),
                      ),
                      isMyProfile
                          ? gapH
                          : Container(
                            margin: const EdgeInsets.only(
                              top: mediumMargin,
                              bottom: mediumMargin,
                            ),
                            padding: const EdgeInsets.symmetric(
                              horizontal: largePadding,
                              vertical: mediumPadding,
                            ),
                            constraints: const BoxConstraints(minWidth: 200),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(
                                smallBorderRadius,
                              ),
                            ),
                            alignment: Alignment.center,
                            child: Text("Follow", style: mediumText),
                          ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _buildStat(
                            controller.posts.length.toString(),
                            "Posts",
                          ),
                          _buildStat("0", "Followers"),
                          _buildStat("0", "Following"),
                        ],
                      ),
                      gapXsH,
                    ],
                  ),
                ),
              ],
            ),
          ),

          // ---------------- Posts Section ----------------
          Expanded(
            child:
                controller.posts.isEmpty
                    ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.photo_library_outlined,
                            size: 80,
                            color: Colors.grey,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            "No posts yet",
                            style: largeText.copyWith(color: Colors.grey),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "Create a new post to get started",
                            style: mediumText.copyWith(color: Colors.grey),
                          ),
                        ],
                      ),
                    )
                    : GridView.builder(
                      padding: const EdgeInsets.all(mediumPadding),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 3,
                            mainAxisSpacing: mediumPadding,
                            crossAxisSpacing: mediumPadding,
                            childAspectRatio: 0.6,
                          ),
                      itemCount: controller.posts.length,
                      itemBuilder: (context, index) {
                        return Stack(
                          children: [
                            Container(
                              constraints: const BoxConstraints(minHeight: 150),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(
                                  smallBorderRadius,
                                ),
                                image: DecorationImage(
                                  image: NetworkImage(controller.posts[index]),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            Positioned(
                              bottom: 2,
                              left: 0,
                              right: 0,
                              child: Container(
                                height: 30,
                                decoration: BoxDecoration(
                                  color: Colors.black.withValues(alpha: 0.3),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    gapSmW,
                                    Icon(
                                      Icons.remove_red_eye,
                                      color: Colors.white70,
                                      size: smallIconSize,
                                    ),

                                    Text(
                                      "100k",
                                      style: smallBoldText.copyWith(
                                        color: Colors.white70,
                                      ),
                                    ),
                                    Spacer(),
                                    Icon(
                                      Icons.thumb_up_alt,
                                      color: Colors.white70,
                                      size: smallIconSize,
                                    ),

                                    Text(
                                      "100k",
                                      style: smallBoldText.copyWith(
                                        color: Colors.white70,
                                      ),
                                    ),
                                    gapSmW,
                                  ],
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
          ),
        ],
      ),
    );
  }

  Widget _buildStat(String count, String label) {
    return Column(
      children: [
        Text(count, style: xLargeBoldText.copyWith(color: Colors.white)),
        Text(label, style: mediumText.copyWith(color: Colors.white)),
      ],
    );
  }
}
