import 'package:flutter/material.dart';
import 'package:coding_tip/app_importer.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Profile",
          style: xLargeBoldText,
        ),
        centerTitle: true,
      ),
    );
  }
}
