import 'package:coding_tip/app_importer.dart';

class ProfileController extends GetxController{
  static ProfileController get instance => Get.find<ProfileController>();

  final List<String> posts = const [myImage,userImage,myImage,userImage,myImage,userImage];


}



//
//
//
// //
// // import 'dart:io';
// // import 'package:get/get.dart';
// // import 'package:image_picker/image_picker.dart';
// // import 'package:image_cropper/image_cropper.dart';
// // import 'package:flutter/material.dart';
// //
// // import '../../../data/strings.dart';
// //
// // class ProfileController extends GetxController {
// //   static ProfileController get instance => Get.find<ProfileController>();
// //
// //   final Rx<File?> profileImage = Rx<File?>(null);
// //
// //   final List<String> posts = const [
// //     myImage,
// //     userImage,
// //     myImage,
// //     userImage,
// //     myImage,
// //     userImage
// //   ];
// //
// //   // Pick Image (Gallery or Camera)
// //   Future<void> pickProfileImage(ImageSource source) async {
// //     final ImagePicker picker = ImagePicker();
// //
// //     final XFile? pickedFile = await picker.pickImage(source: source);
// //
// //     if (pickedFile != null) {
// //       // crop the image
// //       final croppedFile = await ImageCropper().cropImage(
// //         sourcePath: pickedFile.path,
// //         aspectRatioPresets: [CropAspectRatioPreset.square],
// //         uiSettings: [
// //           AndroidUiSettings(
// //             toolbarTitle: 'Crop Image',
// //             toolbarColor: Colors.black,
// //             toolbarWidgetColor: Colors.white,
// //             lockAspectRatio: true,
// //           ),
// //           IOSUiSettings(
// //             title: 'Crop Image',
// //             aspectRatioLockEnabled: true,
// //           ),
// //         ],
// //       );
// //
// //       if (croppedFile != null) {
// //         profileImage.value = File(croppedFile.path);
// //       }
// //     }
// //   }
// //
// //   // Show Bottom Sheet for Options
// //   void showImagePickerOptions() {
// //     Get.bottomSheet(
// //       Container(
// //         padding: const EdgeInsets.all(16),
// //         decoration: const BoxDecoration(
// //           color: Colors.white,
// //           borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
// //         ),
// //         child: Wrap(
// //           children: [
// //             ListTile(
// //               leading: const Icon(Icons.photo_camera),
// //               title: const Text("Take Photo"),
// //               onTap: () {
// //                 Get.back();
// //                 pickProfileImage(ImageSource.camera);
// //               },
// //             ),
// //             ListTile(
// //               leading: const Icon(Icons.photo_library),
// //               title: const Text("Choose from Gallery"),
// //               onTap: () {
// //                 Get.back();
// //                 pickProfileImage(ImageSource.gallery);
// //               },
// //             ),
// //             ListTile(
// //               leading: const Icon(Icons.close),
// //               title: const Text("Cancel"),
// //               onTap: () => Get.back(),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }
//
//
//
// import 'dart:io';
// import 'package:flutter/foundation.dart'; // for kIsWeb
// import 'package:get/get.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:image_cropper/image_cropper.dart';
// import 'package:flutter/material.dart';
//
// class ProfileController extends GetxController {
//   static ProfileController get instance => Get.find<ProfileController>();
//
//   final Rx<File?> profileImage = Rx<File?>(null);
//
//   Future<void> pickProfileImage(ImageSource source) async {
//     final ImagePicker picker = ImagePicker();
//     final XFile? pickedFile = await picker.pickImage(source: source);
//
//     if (pickedFile != null) {
//       if (kIsWeb) {
//         // Web me cropper kaam nahi karta, directly file path use karo
//         profileImage.value = File(pickedFile.path);
//       } else {
//         // Mobile me cropper chalega
//         final croppedFile = await ImageCropper().cropImage(
//           sourcePath: pickedFile.path,
//           aspectRatioPresets: [CropAspectRatioPreset.square],
//           uiSettings: [
//             AndroidUiSettings(
//               toolbarTitle: 'Crop Image',
//               toolbarColor: Colors.black,
//               toolbarWidgetColor: Colors.white,
//               lockAspectRatio: true,
//             ),
//             IOSUiSettings(
//               title: 'Crop Image',
//               aspectRatioLockEnabled: true,
//             ),
//           ],
//         );
//
//         if (croppedFile != null) {
//           profileImage.value = File(croppedFile.path);
//         }
//       }
//     }
//   }
// }
