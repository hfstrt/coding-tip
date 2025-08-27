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







//
//
//
// import 'dart:io';
// import 'dart:ui';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:image_cropper/image_cropper.dart';
//
// // -------------------- CONTROLLER --------------------
// class ProfileController extends GetxController {
//   static ProfileController get instance => Get.find<ProfileController>();
//
//   var profileImage = Rx<File?>(null);
//
//   // Dummy posts
//   final List<String> posts = [
//     "https://picsum.photos/300/400",
//     "https://picsum.photos/300/401",
//     "https://picsum.photos/300/402",
//   ];
//
//   /// Pick and Crop Image
//   Future<void> showImagePickerOptions() async {
//     final ImagePicker picker = ImagePicker();
//
//     final XFile? pickedFile =
//     await picker.pickImage(source: ImageSource.gallery);
//
//     if (pickedFile != null) {
//       final CroppedFile? croppedFile = await ImageCropper().cropImage(
//         sourcePath: pickedFile.path,
//         aspectRatio: const CropAspectRatio(ratioX: 1, ratioY: 1), // Square Crop
//         uiSettings: [
//           AndroidUiSettings(
//             toolbarTitle: "Crop Image",
//             toolbarColor: Colors.red,
//             toolbarWidgetColor: Colors.white,
//             lockAspectRatio: true,
//           ),
//           IOSUiSettings(title: "Crop Image"),
//         ],
//       );
//
//       if (croppedFile != null) {
//         profileImage.value = File(croppedFile.path);
//       }
//     }
//   }
//
// }
//
// // -------------------- FULL SCREEN IMAGE --------------------
// class FullScreenImage extends StatelessWidget {
//   final String imageUrl;
//   final bool isFile;
//
//   const FullScreenImage({super.key, required this.imageUrl, this.isFile = false});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.black,
//       body: GestureDetector(
//         onTap: () => Navigator.pop(context),
//         child: Center(
//           child: isFile ? Image.file(File(imageUrl)) : Image.network(imageUrl),
//         ),
//       ),
//     );
//   }
// }
//
// // -------------------- PROFILE SCREEN --------------------
// class ProfileScreen extends StatelessWidget {
//   final bool isMyProfile;
//
//   const ProfileScreen({super.key, required this.isMyProfile});
//
//   @override
//   Widget build(BuildContext context) {
//     final ProfileController controller = ProfileController.instance;
//     final double statusBarHeight = MediaQuery.of(context).padding.top;
//
//     return Scaffold(
//       floatingActionButton: !isMyProfile
//           ? null
//           : FloatingActionButton(
//         onPressed: () {
//           // Post create route
//         },
//         backgroundColor: Colors.red,
//         elevation: 0,
//         child: const Icon(Icons.add, size: 28, color: Colors.white),
//       ),
//       floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
//       body: Column(
//         children: [
//           // ---------------- Profile Header ----------------
//           Container(
//             height: 170 + statusBarHeight,
//             decoration: const BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [Colors.red, Colors.deepOrange],
//                 begin: Alignment.topLeft,
//                 end: Alignment.bottomRight,
//               ),
//             ),
//             padding: EdgeInsets.only(
//               top: statusBarHeight + 16,
//               right: 16,
//             ),
//             child: Row(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 // Profile image + edit
//                 Container(
//                   height: 120,
//                   width: 120,
//                   margin: const EdgeInsets.symmetric(horizontal: 16),
//                   child: Stack(
//                     alignment: Alignment.center,
//                     children: [
//                       Obx(() {
//                         final imageFile = controller.profileImage.value;
//                         return GestureDetector(
//                           onTap: () {
//                             Get.dialog(
//                               Center(
//                                 child: SizedBox(
//                                   height: 500,
//                                   child: FullScreenImage(
//                                     imageUrl: imageFile?.path ??
//                                         "https://via.placeholder.com/150",
//                                     isFile: imageFile != null,
//                                   ),
//                                 ),
//                               ),
//                             );
//                           },
//                           child: Container(
//                             height: 120,
//                             width: 120,
//                             decoration: BoxDecoration(
//                               shape: BoxShape.circle,
//                               color: Colors.white,
//                               image: DecorationImage(
//                                 image: imageFile != null
//                                     ? FileImage(imageFile)
//                                     : const NetworkImage(
//                                     "https://via.placeholder.com/150")
//                                 as ImageProvider,
//                                 fit: BoxFit.cover,
//                               ),
//                             ),
//                           ),
//                         );
//                       }),
//
//                       // Edit button
//                       Visibility(
//                         visible: isMyProfile,
//                         child: Positioned(
//                           bottom: 0,
//                           child: ClipRRect(
//                             borderRadius: const BorderRadius.vertical(
//                               bottom: Radius.circular(60),
//                             ),
//                             child: BackdropFilter(
//                               filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
//                               child: Container(
//                                 height: 40,
//                                 width: 115,
//                                 color: Colors.black.withOpacity(0.3),
//                                 child: TextButton.icon(
//                                   icon: const Icon(Icons.edit,
//                                       color: Colors.white, size: 18),
//                                   label: const Text("Edit",
//                                       style: TextStyle(color: Colors.white)),
//                                   style: TextButton.styleFrom(
//                                     padding: EdgeInsets.zero,
//                                   ),
//                                   onPressed: () {
//                                     controller.showImagePickerOptions();
//                                   },
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//
//                 // Right side info
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       if (isMyProfile) const SizedBox(height: 8),
//                       const Text("Coding Tip",
//                           style: TextStyle(
//                               fontSize: 22,
//                               fontWeight: FontWeight.bold,
//                               color: Colors.white)),
//                       const Text("flutterDeveloper@codingtip",
//                           style: TextStyle(color: Colors.white70)),
//                       isMyProfile
//                           ? const SizedBox(height: 8)
//                           : Container(
//                         margin:
//                         const EdgeInsets.symmetric(vertical: 8),
//                         padding: const EdgeInsets.symmetric(
//                           horizontal: 16,
//                           vertical: 8,
//                         ),
//                         decoration: BoxDecoration(
//                           color: Colors.white,
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//                         child: const Text("Follow"),
//                       ),
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           _buildStat(
//                               controller.posts.length.toString(), "Posts"),
//                           _buildStat("0", "Followers"),
//                           _buildStat("0", "Following"),
//                         ],
//                       ),
//                       const SizedBox(height: 4),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//
//           // ---------------- Posts Section ----------------
//           Expanded(
//             child: controller.posts.isEmpty
//                 ? Center(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: const [
//                   Icon(Icons.photo_library_outlined,
//                       size: 80, color: Colors.grey),
//                   SizedBox(height: 12),
//                   Text("No posts yet",
//                       style: TextStyle(color: Colors.grey)),
//                   SizedBox(height: 8),
//                   Text("Create a new post to get started",
//                       style: TextStyle(color: Colors.grey)),
//                 ],
//               ),
//             )
//                 : GridView.builder(
//               padding: const EdgeInsets.all(12),
//               gridDelegate:
//               const SliverGridDelegateWithFixedCrossAxisCount(
//                 crossAxisCount: 3,
//                 mainAxisSpacing: 12,
//                 crossAxisSpacing: 12,
//                 childAspectRatio: 0.6,
//               ),
//               itemCount: controller.posts.length,
//               itemBuilder: (context, index) {
//                 return Container(
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(8),
//                     image: DecorationImage(
//                       image: NetworkImage(controller.posts[index]),
//                       fit: BoxFit.cover,
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildStat(String count, String label) {
//     return Column(
//       children: [
//         Text(count,
//             style: const TextStyle(
//                 fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
//         Text(label, style: const TextStyle(color: Colors.white)),
//       ],
//     );
//   }
// }
