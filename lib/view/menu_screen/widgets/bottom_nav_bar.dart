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
                  SizedBox(
                    height: AppSize.strtBtnSize,
                    // child: IconButton(
                    //   onPressed: (){},

                    //   icon: Image.asset(
                    //    Assets.btnAchives
                    //   ),
                    // ),
                  ),
                  SizedBox(
                    height: AppSize.strtBtnSize,
                    child: IconButton(
                      onPressed: () {},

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
                      onPressed: (){},

                      icon: Image.asset(
                       Assets.btnDailyBonus
                      ),
                    ),
                  ),
                  SizedBox(
                    height: AppSize.strtBtnSize,
                    child: IconButton(
                      onPressed: () {},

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
