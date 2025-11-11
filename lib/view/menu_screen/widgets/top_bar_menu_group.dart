import 'package:chicknguess/app_core/desing/assets.dart';
import 'package:chicknguess/navigator/app_navigator.dart';
import 'package:chicknguess/view/account_screen/account_screen.dart';
import 'package:chicknguess/view/info_screen/info_screen.dart';
import 'package:flutter/material.dart';

import '../../../app_core/desing/styles.dart' show  AppSize;
import '../../settings_screen/settings_screen.dart' show SettingsScreen;

class TopBarMenuGroup extends StatelessWidget {
  const TopBarMenuGroup({
    super.key,
  });


  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 8, right: 8, top: 48),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    height: AppSize.iconSize,
                    width: AppSize.iconSize,
                    child: IconButton(
                      onPressed: () {
                        context.push(AccountScreen.route);
                      },
                      icon: Image.asset(Assets.accountIcon),
                    ),
                  ),
                  Image.asset(
                    height: 60,
                    width: 168,
                    Assets.menuTitle,
                    fit: BoxFit.fill,
                  ),

                  SizedBox(
                    height: AppSize.iconSize,
                    width: AppSize.iconSize,
                    child: IconButton(
                      onPressed: () {
                        context.push(SettingsScreen.route);
                      },
                      icon: Image.asset(Assets.settingsIcon),
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SizedBox(
                    height: AppSize.iconSize,
                    width: AppSize.iconSize,
                    child: IconButton(
                      onPressed: () {
                        context.push(InfoScreen.route);
                      },
                      icon: Image.asset(Assets.infoIcon, fit: BoxFit.contain),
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
