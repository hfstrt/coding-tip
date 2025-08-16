
import 'package:coding_tip/common/styles/gradient_style.dart';
import 'package:flutter/material.dart';

class FullScreenImage extends StatelessWidget {
  final String imageUrl;
  const FullScreenImage({super.key, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 500,
      width: double.infinity,
      alignment: Alignment.center,
      decoration: const BoxDecoration(gradient: appGradient),
      child: Hero(
        tag: imageUrl, // optional hero animation
        child: InteractiveViewer(
          panEnabled: true,
          minScale: 0.8,
          maxScale: 4,
          child: Image.network(imageUrl),
        ),
      ),
    );
  }
}
