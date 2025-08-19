import 'package:coding_tip/app_importer.dart';
import 'package:flutter/material.dart';

class ImageView extends StatelessWidget {
  const ImageView({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Image.network(userImage),
        Positioned(right: 0,top: 0,child: IconButton(onPressed: (){}, icon: Icon(Icons.close,color: darkRed,),))
      ],
    );
  }
}
