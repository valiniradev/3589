import 'dart:developer';

import 'package:chicknguess/app_core/desing/colors.dart';
import 'package:chicknguess/app_core/desing/styles.dart';
import 'package:chicknguess/app_core/desing/texts.dart';
import 'package:chicknguess/navigator/app_navigator.dart';
import 'package:chicknguess/view/daily_bonus_screen/bloc/bonus_bloc.dart';
import 'package:chicknguess/view/daily_bonus_screen/daily_details_screen.dart';
import 'package:chicknguess/view/global_widgets/image_holder.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart' show BlocBuilder;

import '../../app_core/constants.dart' show blackAndWhiteFilter;
import '../../app_core/desing/assets.dart' show Assets;
import '../global_widgets/background.dart' show Background;
import '../global_widgets/mystery_holder_container.dart'
    show MysteryHolderContainer;
import '../global_widgets/top_bar_group.dart' show TopBarGroup;

class DailyBonusScreen extends StatefulWidget {
  const DailyBonusScreen({super.key});
  static const route = '/daily';

  @override
  State<DailyBonusScreen> createState() => _DailyBonusScreenState();
}

class _DailyBonusScreenState extends State<DailyBonusScreen> {
  late int _availableCountDays;
  late int _countTaps;
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BonusBloc, BonusState>(
      builder: (context, state) {
        _availableCountDays = state.countDays;
        _countTaps = state.countTaps;
        log('nnn availableCountDays $_availableCountDays');
        log('nnn _countTaps $_countTaps');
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
                          padding: const EdgeInsets.only(
                            top: 60,
                            bottom: 80.0,
                            left: 60,
                            right: 60,
                          ),
                          child: SingleChildScrollView(
                            child: GridView.builder(
                              physics: NeverScrollableScrollPhysics(),
                              itemCount: 31,
                              shrinkWrap: true,
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 3,
                                  ),
                              itemBuilder: (ctx, index) {
                                return GestureDetector(
                                  onTap: index <= _availableCountDays
                                      ? () => Navigator.of(context).push(
                                          PageRouteBuilder(
                                            pageBuilder: (_, __, ___) =>
                                                DailyDetailsScreen(
                                                  dayNum: index,
                                                  showWisdomOnStart:
                                                      _countTaps == 2,
                                                ),
                                            transitionDuration: const Duration(
                                              milliseconds: 250,
                                            ),
                                            transitionsBuilder:
                                                (_, opacity, __, child) =>
                                                    FadeTransition(
                                                      opacity: opacity,
                                                      child: child,
                                                    ),
                                          ),
                                        )
                                      : null,
                                  child: Padding(
                                    padding: const EdgeInsets.all(4.0),
                                    child: ColorFiltered(
                                      colorFilter: index <= _availableCountDays
                                          ? ColorFilter.mode(
                                              Colors.transparent,
                                              BlendMode.multiply,
                                            )
                                          : blackAndWhiteFilter,

                                      child: ImageHolder(
                                        width: 90,
                                        height: 90,
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Text(
                                              AppTexts.day,
                                              style:
                                                  AppTextStyles.tinyBody(
                                                    context,
                                                  ).s.apply(
                                                    color: AppColors
                                                        .accent
                                                        .secondary,
                                                  ),
                                            ),
                                            Text(
                                              '${index + 1}',
                                              style:
                                                  AppTextStyles.tinyBody(
                                                    context,
                                                  ).s.apply(
                                                    color: AppColors
                                                        .accent
                                                        .secondary,
                                                  ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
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
}
