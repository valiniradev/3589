import 'package:flutter/material.dart';


class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.widget,
    required this.height,
    required this.width, required this.imageBtn,
  });
  final String imageBtn;
  final Widget widget;
  final double height;
  final double width;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(imageBtn),
          fit: BoxFit.fill,
        ),
      ),
      child: widget,
    );
  }
}
