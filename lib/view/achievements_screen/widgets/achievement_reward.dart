import 'package:chicknguess/app_core/desing/colors.dart';
import 'package:flutter/material.dart';

import '../../../app_core/desing/assets.dart' show Assets;
import '../../../app_core/desing/styles.dart' show AppTextStyles;

class AchievementReward extends StatelessWidget {
  const AchievementReward({super.key, required this.reward});
  final int reward;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      width: 80,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(Assets.imageHolder),
          fit: BoxFit.fill,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 4.0),
            child: Text(
              '$reward',
              style: AppTextStyles.tinyBody(context).m.apply(color: AppColors.accent.secondary),
            ),
          ),
          Image.asset(Assets.coin, height: 28),
        ],
      ),
    );
  }
}
