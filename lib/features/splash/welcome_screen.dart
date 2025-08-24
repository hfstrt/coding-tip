// import 'package:coding_tip/app_importer.dart';
// import 'package:flutter/material.dart';
//
// class WelcomeScreen extends StatelessWidget {
//   const WelcomeScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final size = MediaQuery.of(context).size;
//
//     return Scaffold(
//       body: Container(
//         width: double.infinity,
//         decoration: const BoxDecoration(gradient: appGradient),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Image.asset("assets/images/logo.png", width: size.width * 0.4),
//             Text(appName, style: xxLargeBoldText.copyWith(color: Colors.white)),
//             gapSmH,
//             Text(tagline, style: mediumText.copyWith(color: Colors.white70)),
//             gapHH,
//             _buildButton(
//               text: login,
//               onTap: () => Get.toNamed(AppRoutes.signin),
//               background: Colors.white,
//               foreground: darkRed,
//             ),
//             gapH,
//
//             _buildButton(
//               text: signup,
//               onTap: () => Get.toNamed(AppRoutes.signup),
//               background: lightRed,
//               foreground: Colors.white,
//             ),
//             gapHH,
//             Text(socialLogin, style: mediumText.copyWith(color: Colors.white70),),
//             gapSmH,
//             _buildButton(
//               text: googleLogin,
//               onTap: () {},
//               background: lightRed,
//               foreground: Colors.white,
//               icon: "assets/images/google.png",
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildButton({
//     required String text,
//     required VoidCallback onTap,
//     required Color background,
//     required Color foreground,
//     String? icon,
//   }) {
//     return SizedBox(
//       width: 300,
//       child: ElevatedButton(
//         onPressed: onTap,
//         style: ElevatedButton.styleFrom(
//           backgroundColor: background,
//           foregroundColor: foreground,
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(xxLargeBorderRadius),
//           ),
//           padding: const EdgeInsets.symmetric(vertical: xLargePadding),
//         ),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             if (icon != null) Image.asset(icon, height: 22, width: 22),
//             if (icon != null) gapW,
//             Text(text),
//           ],
//         ),
//       ),
//     );
//   }
// }




import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:coding_tip/app_importer.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(gradient: appGradient),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("assets/images/logo.png", width: size.width * 0.4),
            Text(appName, style: xxLargeBoldText.copyWith(color: Colors.white)),
            gapSmH,
            Text(tagline, style: mediumText.copyWith(color: Colors.white70)),
            gapHH,
            _buildButton(
              text: login,
              onTap: () => Get.toNamed(AppRoutes.signin),
              background: Colors.white,
              foreground: darkRed,
            ),
            gapH,
            _buildButton(
              text: signup,
              onTap: () => Get.toNamed(AppRoutes.signup),
              background: lightRed,
              foreground: Colors.white,
            ),
            gapHH,
            Text(socialLogin, style: mediumText.copyWith(color: Colors.white70)),
            gapSmH,
            _buildButton(
              text: googleLogin,
              onTap: () {},
              background: lightRed,
              foreground: Colors.white,
              icon: "assets/images/google.png",
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildButton({
    required String text,
    required VoidCallback onTap,
    required Color background,
    required Color foreground,
    String? icon,
  }) {
    return SizedBox(
      width: 300,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: background,
          foregroundColor: foreground,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(xxLargeBorderRadius),
          ),
          padding: const EdgeInsets.symmetric(vertical: xLargePadding),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) Image.asset(icon, height: 22, width: 22),
            if (icon != null) gapW,
            Text(text),
          ],
        ),
      ),
    );
  }
}
