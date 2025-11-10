import 'package:chicknguess/app_core/desing/styles.dart';
import 'package:chicknguess/app_core/desing/texts.dart';
import 'package:chicknguess/navigator/app_navigator.dart';
import 'package:chicknguess/view/achievements_screen/bloc/achievements_bloc.dart';
import 'package:chicknguess/view/daily_bonus_screen/bloc/bonus_bloc.dart';
import 'package:chicknguess/view/global_widgets/app_button.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../app_core/constants.dart' show days;
import '../../app_core/desing/assets.dart' show Assets;
import '../global_widgets/background.dart' show Background;

import '../global_widgets/top_bar_group.dart' show TopBarGroup;
import '../menu_screen/menu_screen.dart' show MenuScreen;
import 'model/bonus.dart' show Bonus;

class DailyDetailsScreen extends StatefulWidget {
  const DailyDetailsScreen({
    super.key,
    required this.dayNum,
    required this.showWisdomOnStart,
  });
  final int dayNum;
  final bool showWisdomOnStart;
  static const route = '/daily-details';

  @override
  State<DailyDetailsScreen> createState() => _DailyDetailsScreenState();
}

class _DailyDetailsScreenState extends State<DailyDetailsScreen> {
  late List<Bonus> bonuses;
  late int whichBonusDay;
  late bool _showWisdomOnStart;
  int tapsCount = 0;

  @override
  void initState() {
    whichBonusDay = widget.dayNum;
    _showWisdomOnStart = widget.showWisdomOnStart;
    if (_showWisdomOnStart) tapsCount = 2;

    bonuses = days
        .map(
          (dayBonus) => Bonus(
            day: dayBonus['day'],
            wisdom: dayBonus['wisdom'],
            coins: dayBonus['coins'],
          ),
        )
        .toList();

    super.initState();
  }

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
                  titlePath: Assets.dailyBonusTitle,
                  leftIconPath: Assets.backIcon,
                  widget: SizedBox(height: 60),
                  leftIconCallback: tapsCount == 2
                      ? () => context.pushNamedAndRemoveUntil(MenuScreen.route)
                      : context.pop,
                  rightIconPath: '',
                  rightIconCallback: () {},
                ),
                Align(
                  alignment: Alignment.center,
                  child: SizedBox(
                    height: constraints.maxHeight * 0.74,
                    width: constraints.maxWidth * 0.94,
                    child: Padding(
                      padding: const EdgeInsets.only(top: 64, bottom: 64.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Spacer(),
                          _showWisdomOnStart
                              ? Container(
                                  height: constraints.maxHeight * 0.3,
                                  width: constraints.maxWidth * 0.9,
                                  decoration: BoxDecoration(
                                    image: DecorationImage(
                                      image: AssetImage(Assets.balanceHolder),
                                      fit: BoxFit.fill,
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Expanded(
                                        child: Padding(
                                          padding: const EdgeInsets.only(
                                            left: 60.0,
                                            right: 40.0,
                                          ),
                                          child: Text(
                                            bonuses[whichBonusDay].wisdom,
                                            style: AppTextStyles.tinyBody(
                                              context,
                                            ).wisdom,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              : tapsCount >= 2
                              ? Container(
                                  height: constraints.maxHeight * 0.3,
                                  width: constraints.maxWidth * 0.9,
                                  decoration: BoxDecoration(
                                    image: DecorationImage(
                                      image: AssetImage(Assets.balanceHolder),
                                      fit: BoxFit.fill,
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Expanded(
                                        child: Padding(
                                          padding: const EdgeInsets.only(
                                            left: 60.0,
                                            right: 40.0,
                                          ),
                                          child: Text(
                                            bonuses[whichBonusDay].wisdom,
                                            style: AppTextStyles.tinyBody(
                                              context,
                                            ).wisdom,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              : Image.asset(
                                  height: constraints.maxHeight * 0.3,
                                  tapsCount >= 1
                                      ? Assets.eggCracks
                                      : Assets.eggFull,

                                  fit: BoxFit.fill,
                                ),
                          Spacer(),

                          Center(
                            child: AppButton(
                              widget: CupertinoButton(
                                onPressed: tapsCount <= 1
                                    ? () {
                                        setState(() {
                                          tapsCount++;
                                        });
                                        if (tapsCount == 2) {
                                          context.read<BonusBloc>().add(
                                            TapEvent(),
                                          );
                                          context.read<AchievementsBloc>().add(
                                            EggCrackerEvent(value: true),
                                          );
                                        }
                                      }
                                    : () => context.pushNamedAndRemoveUntil(
                                        MenuScreen.route,
                                      ),
                                child: Text(
                                  tapsCount == 2 ? AppTexts.exit : AppTexts.tap,
                                  style: AppTextStyles.buttonBody(context).s,
                                ),
                              ),

                              height: 74,
                              width: 200,
                              imageBtn: Assets.btnRectBtn,
                            ),
                          ),
                          SizedBox(height: 20),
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
