import 'package:chicknguess/navigator/app_navigator.dart';
import 'package:chicknguess/view/policy_screen/policy_screen.dart';
import 'package:chicknguess/view/terms_screen/terms_screen.dart';
import 'package:flutter/material.dart';

import '../../app_core/desing/assets.dart' show Assets;
import '../../app_core/desing/styles.dart' show AppTextStyles;
import '../../app_core/desing/texts.dart' show AppTexts;
import '../global_widgets/background.dart' show Background;
import '../global_widgets/top_bar_group.dart' show TopBarGroup;

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});
  static const route = '/settings';

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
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
                  titlePath: Assets.settingsTitle,
                  leftIconPath: Assets.backIcon,
                  widget: SizedBox(height: 60),
                  leftIconCallback: context.pop,
                  rightIconPath: '',
                  rightIconCallback: () {},
                ),
                Spacer(),

                Container(
                  height: constraints.maxHeight * 0.4,
                  width: constraints.maxWidth * 0.99,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(Assets.menuHolder),
                      fit: BoxFit.fill,
                    ),
                  ),
                  child: Align(
                    alignment: Alignment.center,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          height: 90,
                          width: 280,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage(Assets.balanceHolder),
                              fit: BoxFit.fill,
                            ),
                          ),
                          child: TextButton(
                            onPressed: () {
                              context.push(PolicyScreen.route);
                            },
                            child: Text(
                              AppTexts.privacyPolicy,
                              style: AppTextStyles.buttonBody(context).sYellow,
                            ),
                          ),
                        ),
                        SizedBox(height: 14),
                        Container(
                          height: 90,
                          width: 280,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage(Assets.balanceHolder),
                              fit: BoxFit.fill,
                            ),
                          ),
                          child: TextButton(
                            onPressed: () {
                              context.push(TermsOfUseScreen.route);
                            },
                            child: Text(
                              AppTexts.terms,
                              style: AppTextStyles.buttonBody(context).sYellow,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Spacer(flex: 2),
              ],
            );
          },
        ),
      ),
    );
  }
}
