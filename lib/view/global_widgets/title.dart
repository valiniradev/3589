import 'package:flutter/cupertino.dart';

class Title extends StatelessWidget {
  const Title({
    super.key,
    required this.image,
    required this.width,
    required this.height,
  });
  final String image;
  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(image), fit: BoxFit.fill),
      ),
    );
  }
}
