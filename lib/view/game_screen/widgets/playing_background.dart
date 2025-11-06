import 'package:chicknguess/app_core/desing/assets.dart' show Assets;
import 'package:flutter/material.dart';

class PlayingBackground extends StatelessWidget {
  const PlayingBackground({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.sizeOf(context);
    return Container(
      width: size.width,
      height: size.height,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(Assets.playingBackground),
          fit: BoxFit.fill,
        ),
      ),
      child: child,
    );
  }
}
