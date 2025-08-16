import 'package:coding_tip/app_importer.dart';
import 'package:coding_tip/features/post_view/controller/post_view_controller.dart';
import 'package:coding_tip/features/post_view/widgets/comment.dart';
import 'package:coding_tip/features/post_view/widgets/icon_button.dart';
import 'package:flutter/material.dart';


class BottomRightButtons extends StatelessWidget {
  const BottomRightButtons({super.key});

  @override
  Widget build(BuildContext context) {
    final PostViewController controller = PostViewController.instance;

    return Positioned(
      bottom: 0,
      right: 4,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          CustomIconButton(
            icon: Icons.bookmark_outline_outlined,
            text: save,
            onPressed: () {
              snackBarMessage("saved");
            },
          ),
          gapHH,
          CustomIconButton(
            icon: Icons.thumb_up_alt_outlined,
            text: like,
            onPressed: () {
              snackBarMessage("Like");
            },
          ),
          gapHH,
          CustomIconButton(
            icon: Icons.message,
            text: comment,
            onPressed: () {
              _openCommentsBottomSheet(context);
            },
          ),
          gapHH,
          CustomIconButton(
            icon: Icons.person_pin,
            text: profile,
            onPressed: () {
              Get.toNamed(AppRoutes.userProfile);
            },
          ),
          gapH,
        ],
      ),
    );
  }

  /// comment function
  void _openCommentsBottomSheet(BuildContext context) {
    showModalBottomSheet(
      isDismissible: true,
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (BuildContext context) {
        return commentBottomSheet(context);
      },
    );
  }
}
