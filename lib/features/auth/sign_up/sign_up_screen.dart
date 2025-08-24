// // // import 'package:coding_tip/app_importer.dart';
// // // import 'package:flutter/material.dart';
// // //
// // // class SignupScreen extends StatelessWidget with CustomWidget {
// // //   const SignupScreen({super.key});
// // //
// // //   @override
// // //   Widget build(BuildContext context) {
// // //     final size = MediaQuery.of(context).size;
// // //
// // //     return Scaffold(
// // //       body: Container(
// // //         decoration: const BoxDecoration(gradient: appGradient),
// // //         child: Center(
// // //           child: SingleChildScrollView(
// // //             padding: const EdgeInsets.all(xLargePadding),
// // //             child: Container(
// // //               padding: const EdgeInsets.all(xLargePadding),
// // //               width: size.width * 0.85,
// // //               height: size.height * 0.60,
// // //               alignment: Alignment.center,
// // //               decoration: BoxDecoration(
// // //                 color: Colors.white,
// // //                 borderRadius: BorderRadius.circular(xxLargeBorderRadius),
// // //                 boxShadow: const [
// // //                   BoxShadow(
// // //                     color: Colors.black12,
// // //                     blurRadius: 10,
// // //                     spreadRadius: 5,
// // //                   ),
// // //                 ],
// // //               ),
// // //               child: Column(
// // //                 crossAxisAlignment: CrossAxisAlignment.start,
// // //                 mainAxisAlignment: MainAxisAlignment.center,
// // //                 children: [
// // //                   Text(create, style: headingBold),
// // //                   Text(account, style: headingBold),
// // //                   gapHH,
// // //                   appTextField(label: name),
// // //                   gapH,
// // //                   appTextField(label: email),
// // //                   gapH,
// // //                   appTextField(label: password, isPassword: true),
// // //                   gapH,
// // //                   appTextField(label: confirmPassword, isPassword: true),
// // //                   gapHH,
// // //                   appButton(text: signup.toUpperCase(), onPressed: () {}),
// // //                   gapH,
// // //                   Center(
// // //                     child: GestureDetector(
// // //                       onTap: () => Get.toNamed(AppRoutes.signin),
// // //                       child: Row(
// // //                         mainAxisAlignment: MainAxisAlignment.center,
// // //                         children: [
// // //                           Text(haveAccount, style: secondaryLinkText),
// // //                           Text(login, style: linkText),
// // //                         ],
// // //                       ),
// // //                     ),
// // //                   ),
// // //                 ],
// // //               ),
// // //             ),
// // //           ),
// // //         ),
// // //       ),
// // //     );
// // //   }
// // // }
// // //
// // //
// // //
// //
// //
// //
// //
// //
// // import 'package:flutter/material.dart';
// // import 'package:coding_tip/features/auth/controller/auth_controller.dart';
// // import 'package:coding_tip/app_importer.dart';
// // import 'package:flutter/services.dart';
// //
// // class SignUpScreen extends StatelessWidget {
// //   SignUpScreen({super.key});
// //   final _formKey = GlobalKey<FormState>();
// //   final emailController = TextEditingController();
// //   final passwordController = TextEditingController();
// //   final authController = Get.find<AuthController>();
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(title: const Text("Sign Up")),
// //       body: Padding(
// //         padding: const EdgeInsets.all(16),
// //         child: Form(
// //           key: _formKey,
// //           child: Column(
// //             children: [
// //               CustomTextFormField(
// //                 hintText: "Enter Email",
// //                 icon: Icons.email,
// //                 controller: emailController,
// //                 validator: (v) =>
// //                 v!.isEmpty ? "Please enter email" : null,
// //               ),
// //               CustomTextFormField(
// //                 hintText: "Enter Password",
// //                 icon: Icons.lock,
// //                 isPassword: true,
// //                 controller: passwordController,
// //                 validator: (v) =>
// //                 v!.isEmpty ? "Please enter password" : null,
// //               ),
// //               gapH,
// //               ElevatedButton(
// //                 onPressed: () {
// //                   if (_formKey.currentState!.validate()) {
// //                     authController.signup(
// //                       emailController.text.trim(),
// //                       passwordController.text.trim(),
// //                     );
// //                   }
// //                 },
// //                 child: const Text("Sign Up"),
// //               ),
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }
// //
// //
// import 'package:flutter/material.dart';
// import 'package:coding_tip/app_importer.dart';
// import '../../../data/strings.dart';
// import '../controller/auth_controller.dart';
//
//
// mixin CustomWidget {
//   /// Custom TextField with hide/show for password
//   Widget appTextField({
//     required String label,
//     bool isPassword = false,
//     TextEditingController? controller,
//   }) {
//     return _PasswordTextField(
//       label: label,
//       isPassword: isPassword,
//       controller: controller,
//     );
//   }
//
//   /// Custom Button
//   Widget appButton({
//     required String text,
//     required VoidCallback onPressed,
//     Color background = lightRed,
//     Color foreground = Colors.white,
//     double borderRadius = 30,
//     double verticalPadding = 14,
//   }) {
//     return SizedBox(
//       width: double.infinity,
//       child: ElevatedButton(
//         onPressed: onPressed,
//         style: ElevatedButton.styleFrom(
//           backgroundColor: background,
//           foregroundColor: foreground,
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(borderRadius),
//           ),
//           padding: EdgeInsets.symmetric(vertical: verticalPadding),
//         ),
//         child: Text(text),
//       ),
//     );
//   }
// }
//
// /// Stateful widget for password toggle
// class _PasswordTextField extends StatefulWidget {
//   final String label;
//   final bool isPassword;
//   final TextEditingController? controller;
//
//   const _PasswordTextField({
//     required this.label,
//     required this.isPassword,
//     this.controller,
//   });
//
//   @override
//   __PasswordTextFieldState createState() => __PasswordTextFieldState();
// }
//
// class __PasswordTextFieldState extends State<_PasswordTextField> {
//   bool _obscureText = true;
//
//   @override
//   Widget build(BuildContext context) {
//     return TextField(
//       controller: widget.controller,
//       obscureText: widget.isPassword ? _obscureText : false,
//       decoration: InputDecoration(
//         labelText: widget.label,
//         border: const OutlineInputBorder(
//           borderRadius: BorderRadius.all(Radius.circular(14)),
//         ),
//         enabledBorder: const OutlineInputBorder(
//           borderRadius: BorderRadius.all(Radius.circular(14)),
//           borderSide: BorderSide(color: borderRed),
//         ),
//         suffixIcon: widget.isPassword
//             ? IconButton(
//           icon: Icon(
//             _obscureText ? Icons.visibility_off : Icons.visibility,
//             color: Colors.grey,
//           ),
//           onPressed: () {
//             setState(() {
//               _obscureText = !_obscureText;
//             });
//           },
//         )
//             : null,
//       ),
//     );
//   }
// }
//
//
//
//
//
// class SignUpScreen extends StatelessWidget with CustomWidget {
//   SignUpScreen({super.key});
//   final authController = Get.find<AuthController>();
//
//   final TextEditingController emailController = TextEditingController();
//   final TextEditingController passwordController = TextEditingController();
//   final TextEditingController confirmPasswordController =
//   TextEditingController();
//   final TextEditingController nameController = TextEditingController();
//
//   final _formKey = GlobalKey<FormState>();
//
//   @override
//   Widget build(BuildContext context) {
//     final size = MediaQuery.of(context).size;
//
//     return Scaffold(
//       body: Container(
//         decoration: const BoxDecoration(gradient: appGradient),
//         child: Center(
//           child: SingleChildScrollView(
//             padding: const EdgeInsets.all(xLargePadding),
//             child: Container(
//               padding: const EdgeInsets.all(xLargePadding),
//               width: size.width * 0.85,
//               height: size.height * 0.60,
//               alignment: Alignment.center,
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(xxLargeBorderRadius),
//                 boxShadow: const [
//                   BoxShadow(
//                     color: Colors.black12,
//                     blurRadius: 10,
//                     spreadRadius: 5,
//                   ),
//                 ],
//               ),
//               child: Form(
//                 key: _formKey,
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Text(create, style: headingBold),
//                     Text(account, style: headingBold),
//                     gapHH,
//                     appTextField(label: name, controller: nameController),
//                     gapH,
//                     appTextField(label: email, controller: emailController),
//                     gapH,
//                     appTextField(
//                         label: password,
//                         isPassword: true,
//                         controller: passwordController),
//                     gapH,
//                     appTextField(
//                         label: confirmPassword,
//                         isPassword: true,
//                         controller: confirmPasswordController),
//                     gapHH,
//                     appButton(
//                       text: signup.toUpperCase(),
//                       onPressed: () {
//                         if (_formKey.currentState!.validate()) {
//                           if (passwordController.text !=
//                               confirmPasswordController.text) {
//                             Get.snackbar(
//                                 "Error", "Password and Confirm Password must match");
//                             return;
//                           }
//                           authController.signup(
//                             emailController.text.trim(),
//                             passwordController.text.trim(),
//                           );
//                         }
//                       },
//                     ),
//                     gapH,
//                     Center(
//                       child: GestureDetector(
//                         onTap: () => Get.toNamed(AppRoutes.signin),
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             Text(haveAccount, style: secondaryLinkText),
//                             Text(login, style: linkText),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'package:coding_tip/app_importer.dart';
import '../controller/auth_controller.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  _SignUpScreenState createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> with CustomWidget {
  final authController = Get.find<AuthController>();
  final _formKey = GlobalKey<FormState>();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
  TextEditingController();

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: appGradient),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(xLargePadding),
            child: Container(
              padding: const EdgeInsets.all(xLargePadding),
              width: size.width * 0.85,
              height: size.height * 0.65,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(xxLargeBorderRadius),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 10,
                    spreadRadius: 5,
                  ),
                ],
              ),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(create, style: headingBold),
                    Text(account, style: headingBold),
                    gapHH,

                    // Name
                    appTextField(
                      label: name,
                      controller: nameController,
                    ),
                    gapH,

                    // Email
                    appTextField(
                      label: email,
                      controller: emailController,
                    ),
                    gapH,

                    // Password
                    TextField(
                      controller: passwordController,
                      obscureText: _obscurePassword,
                      decoration: InputDecoration(
                        labelText: password,
                        border: const OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(14)),
                        ),
                        enabledBorder: const OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(14)),
                          borderSide: BorderSide(color: borderRed),
                        ),
                        suffixIcon: IconButton(
                          icon: Icon(
                            _obscurePassword
                                ? Icons.visibility_off
                                : Icons.visibility,
                          ),
                          onPressed: () {
                            setState(() {
                              _obscurePassword = !_obscurePassword;
                            });
                          },
                        ),
                      ),
                    ),
                    gapH,

                    // Confirm Password
                    TextField(
                      controller: confirmPasswordController,
                      obscureText: _obscureConfirmPassword,
                      decoration: InputDecoration(
                        labelText: confirmPassword,
                        border: const OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(14)),
                        ),
                        enabledBorder: const OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(14)),
                          borderSide: BorderSide(color: borderRed),
                        ),
                        suffixIcon: IconButton(
                          icon: Icon(
                            _obscureConfirmPassword
                                ? Icons.visibility_off
                                : Icons.visibility,
                          ),
                          onPressed: () {
                            setState(() {
                              _obscureConfirmPassword =
                              !_obscureConfirmPassword;
                            });
                          },
                        ),
                      ),
                    ),
                    gapHH,

                    appButton(
                      text: signup.toUpperCase(),
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          if (passwordController.text !=
                              confirmPasswordController.text) {
                            Get.snackbar(
                                "Error", "Password and Confirm Password must match");
                            return;
                          }

                          authController.signup(
                            name: nameController.text.trim(),
                            email: emailController.text.trim(),
                            password: passwordController.text.trim(),
                          );
                        }
                      },
                    ),
                    gapH,

                    Center(
                      child: GestureDetector(
                        onTap: () => Get.toNamed(AppRoutes.signin),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(haveAccount, style: secondaryLinkText),
                            Text(login, style: linkText),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

