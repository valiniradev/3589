import 'package:chicknguess/app_core/desing/colors.dart';
import 'package:flutter/material.dart';

import '../../../app_core/desing/assets.dart' show Assets;
import '../../../app_core/desing/styles.dart' show AppTextStyles;

class AchievementWidget extends StatelessWidget {
  const AchievementWidget({
    super.key,
    required this.description,
    required this.rewards,
    required this.available,
  });
  final String description;
  final double rewards;
  final bool available;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      width: 260,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(Assets.balanceHolder),
          fit: BoxFit.fill,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.only(left: 38.0, right:38.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: Text(
                textAlign: TextAlign.center,
                description,
                maxLines: 2,
                style: AppTextStyles.tinyBody(
                  context,
                ).s.apply(color: AppColors.accent.secondary),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


