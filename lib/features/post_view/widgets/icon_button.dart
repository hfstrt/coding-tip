
import 'package:coding_tip/app_importer.dart';
import 'package:flutter/material.dart';

class CustomIconButton extends StatelessWidget {
  const CustomIconButton({super.key, required this.text, required this.icon, required this.onPressed});
  final String text;
  final IconData icon;
  final void Function() onPressed;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      child: SizedBox(
        width: 70,
        child: Column(
          children: [
            Icon(icon,size: largeIconSize,color: darkRed,),
            Text(text, style: mediumText.copyWith(color: lightRed)),
          ],
        ),
      ),
    );
  }
}
