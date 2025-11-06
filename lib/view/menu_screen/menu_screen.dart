

import 'package:chicknguess/app_core/desing/assets.dart';
import 'package:chicknguess/navigator/app_navigator.dart';
import 'package:chicknguess/view/choose_level_screen/choose_level_screen.dart';
import 'package:chicknguess/view/global_widgets/app_button.dart';
import 'package:chicknguess/view/menu_screen/widgets/top_bar_menu_group.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../app_core/desing/styles.dart' show AppTextStyles;
import '../../app_core/desing/texts.dart' show AppTexts;
import '../global_widgets/background.dart' show Background;
import 'widgets/bottom_nav_bar.dart' show BottomNavBar;

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});
  static const route = '/start-guess';

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  @override
  void initState() {
    super.initState();
  }

  _showToast() {}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Background(
        child: LayoutBuilder(
          builder: (context, constraints) {
            // log(' ${constraints.maxHeight}');
            constraints.maxHeight < 760 ? _showToast : null;
            return Stack(
              children: [
                TopBarMenuGroup(),
                Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    BottomNavBar(),
                    AppButton(
                      widget: CupertinoButton(
                        onPressed: () {
                          context.push(ChooseLevelScreen.route);
                        },
                        child: Text(
                          AppTexts.start,
                          style: AppTextStyles.buttonBody(context).l,
                        ),
                      ),
                      height: 90,
                      width: 200,
                      imageBtn: Assets.btnSlopBtn,
                    ),

                    SizedBox(height: 40),
                  ],
                ),

                Center(
                  child: Image.asset(
                    height: constraints.maxHeight * 0.5,
                    Assets.madChicken,
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
