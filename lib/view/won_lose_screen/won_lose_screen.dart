import 'package:chicknguess/app_core/desing/styles.dart';
import 'package:chicknguess/app_core/desing/texts.dart';
import 'package:chicknguess/navigator/app_navigator.dart';
import 'package:chicknguess/view/menu_screen/menu_screen.dart';
import 'package:flutter/cupertino.dart' show CupertinoButton;
import 'package:flutter/material.dart';

import '../../app_core/desing/assets.dart' show Assets;
import '../global_widgets/app_button.dart' show AppButton;
import '../global_widgets/background.dart' show Background;
import '../global_widgets/top_bar_group.dart' show TopBarGroup;

class WonLoseScreen extends StatefulWidget {
  const WonLoseScreen({super.key, required this.won});
  final bool won;
  static const route = '/won-lose';

  @override
  State<WonLoseScreen> createState() => _WonLoseScreenState();
}

class _WonLoseScreenState extends State<WonLoseScreen> {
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
                  titlePath: '',
                  leftIconPath: Assets.backIcon,
                  widget: SizedBox(height: 60),
                  leftIconCallback: () =>
                      context.pushNamedAndRemoveUntil(MenuScreen.route),
                  rightIconPath: '',
                  rightIconCallback: () {},
                ),
                Spacer(),
                Container(
                  height: constraints.maxHeight * 0.4,
                  width: constraints.maxWidth,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(Assets.menuHolder),
                      fit: BoxFit.fill,
                    ),
                  ),
                  child: Container(
                    height: constraints.maxHeight * 0.4,
                    width: constraints.maxWidth,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      image: DecorationImage(
                        opacity: 0.4,
                        image: AssetImage(
                          widget.won ? Assets.wonSplash : Assets.loseSplash,
                        ),
                        fit: BoxFit.fill,
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          textAlign: TextAlign.center,
                          widget.won ? AppTexts.greate : AppTexts.tryAgain,
                          style: AppTextStyles.buttonBody(context).m,
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 50),
                Center(
                  child: AppButton(
                    height: 74,
                    width: 200,
                    imageBtn: Assets.btnRectBtn,
                    widget: CupertinoButton(
                      onPressed: () {
                        context.pushNamedAndRemoveUntil(MenuScreen.route);
                      },
                      child: Text(
                        widget.won ? AppTexts.nextLevel : AppTexts.restart,
                        style: AppTextStyles.buttonBody(context).xs,
                      ),
                    ),
                  ),
                ),
                Spacer(),
              ],
            );
          },
        ),
      ),
    );
  }
}
