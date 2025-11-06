import 'package:flutter/material.dart';

import '../../app_core/desing/styles.dart' show AppSize, mainAppPadding;

class TopBarGroup extends StatelessWidget {
  const TopBarGroup({
    super.key,
    required this.leftIconPath,
    required this.leftIconCallback,
    required this.rightIconPath,
    required this.rightIconCallback,
    required this.titlePath,
     required this.widget,
  });
  final String leftIconPath;
  final VoidCallback leftIconCallback;

  final String rightIconPath;
  final VoidCallback rightIconCallback;

  final String titlePath;
   final Widget widget;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: mainAppPadding,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            height: AppSize.iconSize,
            width: AppSize.iconSize,
            child: IconButton(
              onPressed: leftIconCallback,
              icon: Image.asset(leftIconPath),
            ),
          ),
          titlePath.isNotEmpty
              ? Image.asset(height: 60, width: 168, titlePath, fit: BoxFit.fill)
              : widget,
          rightIconPath.isNotEmpty
              ? SizedBox(
                  height: 90,
                  width: 80,
                  child: IconButton(
                    onPressed: rightIconCallback,
                    icon: Image.asset(rightIconPath, fit: BoxFit.contain),
                  ),
                )
              : SizedBox(height: 90, width: 80),
        ],
      ),
    );
  }
}
