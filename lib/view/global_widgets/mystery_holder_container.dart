import 'package:flutter/material.dart';

import '../../app_core/desing/assets.dart' show Assets;

class MysteryHolderContainer extends StatelessWidget {
  const MysteryHolderContainer({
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
          image: AssetImage(Assets.mysteryHolder),
          fit: BoxFit.fill,
        ),
      ),
      child: Center(child: child),
    );
  }
}
