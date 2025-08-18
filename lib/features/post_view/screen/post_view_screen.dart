
import 'package:coding_tip/features/post_view/controller/post_view_controller.dart';
import 'package:coding_tip/features/post_view/widgets/bottom_right_buttons.dart';
import 'package:flutter/material.dart';
import 'package:coding_tip/app_importer.dart';
import 'package:tiktoklikescroller/tiktoklikescroller.dart';


class PostViewScreen extends StatelessWidget {
  const PostViewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final PostViewController controller = PostViewController.instance;

    return Scaffold(
      body: SafeArea(
        child: TikTokStyleFullPageScroller(
          contentSize: 20,
          swipePositionThreshold: 0.2,
          swipeVelocityThreshold: 2000,
          animationDuration: const Duration(milliseconds: 200),
          controller: controller.tikTokScrollController,
          builder: (BuildContext context, int index) {
            return Stack(
              children: [
                Container(
                  color: Colors.white,
                  alignment: Alignment.center,
                  child: Text(
                    'Page: $index',style: xLargeBoldText.copyWith(color: darkRed),
                  ),
                ),
                BottomRightButtons(),
              ],
            );
          },
        ),
      ),
    );
  }
}
