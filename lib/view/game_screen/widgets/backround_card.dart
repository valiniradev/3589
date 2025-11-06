import 'package:flutter/material.dart';

class BackroundCard extends StatelessWidget {
  const BackroundCard({super.key, required this.image});
  final String image;

  @override
  Widget build(BuildContext context) {
    return Image.asset(image);
  }
}
