import 'package:chicknguess/navigator/app_navigator.dart';
import 'package:chicknguess/view/achievements_screen/achievements_screen.dart';
import 'package:chicknguess/view/daily_bonus_screen/daily_bonus_screen.dart';
import 'package:chicknguess/view/shop_screen/shop_screen.dart';
import 'package:flutter/material.dart';

import '../../../app_core/desing/assets.dart' show Assets;
import '../../../app_core/desing/styles.dart' show bottomMenuPadding, AppSize;

class BottomNavBar extends StatelessWidget {
  const BottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: bottomMenuPadding,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(height: AppSize.strtBtnSize),
                  SizedBox(
                    height: AppSize.strtBtnSize,
                    child: IconButton(
                      onPressed: () {
                        context.push(AchievementsScreen.route);
                      },
                      icon: Image.asset(Assets.btnAchives),
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    height: AppSize.strtBtnSize,
                    child: IconButton(
                      onPressed: () => context.push(DailyBonusScreen.route),
                      icon: Image.asset(Assets.btnDailyBonus),
                    ),
                  ),
                  SizedBox(
                    height: AppSize.strtBtnSize,
                    child: IconButton(
                      onPressed: () {
                        context.push(ShopScreen.route);
                      },
                      icon: Image.asset(Assets.btnShop),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
