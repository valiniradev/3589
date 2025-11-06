import 'package:chicknguess/app_core/desing/assets.dart' show Assets;
import 'package:flutter/material.dart';

class ImageHolder extends StatelessWidget {
  const ImageHolder({
    super.key,
    required this.child,
    required this.width,
    required this.height,
  });
  final Widget child;
  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(Assets.imageHolder),
          fit: BoxFit.fill,
        ),
      ),
      child: Center(child: child),
    );
  }
}
