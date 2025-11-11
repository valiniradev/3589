import 'package:chicknguess/app_core/desing/styles.dart';
import 'package:chicknguess/navigator/app_navigator.dart';
import 'package:flutter/material.dart';

import '../../app_core/desing/assets.dart' show Assets;
import '../global_widgets/background.dart' show Background;
import '../global_widgets/mystery_holder_container.dart'
    show MysteryHolderContainer;
import '../global_widgets/top_bar_group.dart' show TopBarGroup;

class InfoScreen extends StatelessWidget {
  const InfoScreen({super.key});
  static const route = '/info';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Background(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                TopBarGroup(
                  titlePath: Assets.infoTitle,
                  leftIconPath: Assets.backIcon,
                  leftIconCallback: context.pop,
                  rightIconPath: '',
                  rightIconCallback: () {},
                  widget: SizedBox(height: 60),
                ),
                Align(
                  alignment: Alignment.center,
                  child: MysteryHolderContainer(
                    height: constraints.maxHeight * 0.74,
                    width: constraints.maxWidth,
                    child: Padding(
                      padding: const EdgeInsets.only(
                        top: 70,
                        bottom: 70.0,
                        left: 64,
                        right: 64,
                      ),
                      child: Column(
                        children: [
                          Text(
                            textAlign: TextAlign.center,
                            "The Aim of the Game:",
                            style: AppTextStyles.tinyBody(context).info,
                          ),
                          Text(
                            textAlign: TextAlign.center,
                            "To collect as many cards as you can. \n",
                            style: AppTextStyles.tinyBody(context).info,
                          ),

                          Expanded(
                            flex: 1,
                            child: SingleChildScrollView(
                              child: Text(
                                textAlign: TextAlign.left,
                                "1. One card with a riddle will be chosen at random. \n"
                                "2. You have a few seconds to guess where the corresponding card is. \n"
                                "3. The higher the level of the game the fewer seconds you are given to think and the more cards you have to guess. \n"
                                "4. Earn coins for each level you complete!\n\n",
                                style: AppTextStyles.tinyBody(context).info,
                              ),
                            ),
                          ),
                          SizedBox(height: 15,),
                          Text(
                            textAlign: TextAlign.center,
                            "Have fun!\n\n",
                            style: AppTextStyles.tinyBody(context).info,
                          ),
                        ],
                      ),
                    ),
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
