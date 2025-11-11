import 'package:chicknguess/navigator/app_navigator.dart';
import 'package:chicknguess/view/achievements_screen/bloc/achievements_bloc.dart';
import 'package:chicknguess/view/achievements_screen/bloc/model/achievement.dart'
    show Achievement;
import 'package:chicknguess/view/achievements_screen/widgets/achievement_widget.dart';
import 'package:chicknguess/view/game_screen/bloc/game_bloc.dart';
import 'package:chicknguess/view/global_widgets/mystery_holder_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart' show BlocBuilder, ReadContext;
import 'package:toast/toast.dart' show ToastContext, Toast;

import '../../app_core/constants.dart' show achievements, blackAndWhiteFilter;
import '../../app_core/desing/assets.dart' show Assets;
import '../../app_core/desing/colors.dart' show AppColors;
import '../../app_core/desing/texts.dart' show AppTexts;
import '../global_widgets/background.dart' show Background;
import '../global_widgets/top_bar_group.dart' show TopBarGroup;

class AchievementsScreen extends StatefulWidget {
  const AchievementsScreen({super.key});
  static const route = '/achievements';

  @override
  State<AchievementsScreen> createState() => _AchievementsScreenState();
}

class _AchievementsScreenState extends State<AchievementsScreen> {
  late List<AchievementWidget> achievementsList;
  late List<Achievement> achievementData;

  final textStyle = TextStyle(
    fontFamily: 'Franklin',
    fontWeight: FontWeight.w200,
    fontSize: 17,
    letterSpacing: 1,
    color: AppColors.main.brown,
  );
  @override
  void initState() {
    ToastContext().init(context);

    achievementData = achievements
        .map(
          (achievement) => Achievement(
            name: achievement['name'],
            description: achievement['description'],
            reward: achievement['reward'] ,
          ),
        )
        .toList();

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AchievementsBloc, AchievementsState>(
      builder: (context, state) {
        achievementsList = [
          AchievementWidget(
            description: achievementData[0].description,
            rewards: achievementData[0].reward,
            available: state.eggCracker,
          ),
          AchievementWidget(
            description: achievementData[1].description,
            rewards: achievementData[1].reward,
            available: state.beginnerLuck,
          ),
          AchievementWidget(
            description: achievementData[2].description,
            rewards: achievementData[2].reward,
            available: state.dailyDigger,
          ),
          AchievementWidget(
            description: achievementData[3].description,
            rewards: achievementData[3].reward,
            available: false,
          ),
          AchievementWidget(
            description: achievementData[4].description,
            rewards: achievementData[4].reward,
            available: false,
          ),
          AchievementWidget(
            description: achievementData[5].description,
            rewards: achievementData[5].reward,
            available: false,
          ),
          AchievementWidget(
            description: achievementData[6].description,
            rewards: achievementData[6].reward,
            available: false,
          ),
          AchievementWidget(
            description: achievementData[7].description,
            rewards: achievementData[7].reward,
            available: false,
          ),
          AchievementWidget(
            description: achievementData[8].description,
            rewards: achievementData[8].reward,
            available: false,
          ),
          AchievementWidget(
            description: achievementData[9].description,
            rewards: achievementData[9].reward,
            available: false,
          ),
        ];
        return Scaffold(
          resizeToAvoidBottomInset: false,
          body: Background(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    TopBarGroup(
                      titlePath: Assets.achievementTitle,
                      leftIconPath: Assets.backIcon,
                      widget: SizedBox(height: 60),
                      leftIconCallback: context.pop,
                      rightIconPath: '',
                      rightIconCallback: () {},
                    ),
                    Align(
                      alignment: Alignment.center,
                      child: MysteryHolderContainer(
                        height: constraints.maxHeight * 0.74,
                        width: constraints.maxWidth,
                        child: Padding(
                          padding: const EdgeInsets.only(top: 60, bottom: 50),
                          child: ListView.builder(
                            itemCount: achievementsList.length,
                            padding: EdgeInsets.only(left: 50, right: 50),
                            itemBuilder: (ctx, index) {
                              return GestureDetector(
                                onTap: () {
                                  if (!achievementsList[index].available) {
                                    showNotAvailableYet();
                                  }
                                  if (achievementsList[index].available) {
                                    final newVal =  achievementsList[index].rewards.toDouble();
                                    context.read<GameBloc>().add(BalanceUpdateEvent(value: newVal, plus: true));
                                    showNotGotCoins();
                                  }
                                },
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                    top: 4.0,
                                    bottom: 4.0,
                                    left: 8,
                                    right: 8,
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Expanded(
                                        child: ColorFiltered(
                                          colorFilter:
                                              achievementsList[index].available
                                              ? ColorFilter.mode(
                                                  Colors.transparent,
                                                  BlendMode.multiply,
                                                )
                                              : blackAndWhiteFilter,
                                          child: achievementsList[index],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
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
      },
    );
  }

  showNotAvailableYet() {
    if (mounted) {
      Toast.show(
        backgroundColor: AppColors.accent.primary,
        backgroundRadius: 10,
        AppTexts.notAvailableYet,
        gravity: 0,
        duration: 2,
        textStyle: textStyle,
      );
    }
  }
  showNotGotCoins() {
    if (mounted) {
      Toast.show(
        backgroundColor: AppColors.accent.primary,
        backgroundRadius: 10,
        AppTexts.gotCoins,
        gravity: 0,
        duration: 1,
        textStyle: textStyle,
      );
    }
  }
}
