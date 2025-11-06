import 'dart:developer';

import 'package:chicknguess/navigator/app_navigator.dart';
import 'package:chicknguess/view/game_screen/bloc/game_bloc.dart';
import 'package:chicknguess/view/game_screen/playing_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart' show BlocSelector;

import '../../app_core/desing/assets.dart' show Assets;
import '../../app_core/desing/styles.dart' show AppTextStyles;
import '../../app_core/desing/texts.dart' show AppTexts;
import '../global_widgets/background.dart' show Background;
import '../global_widgets/top_bar_group.dart' show TopBarGroup;

class ChooseLevelScreen extends StatefulWidget {
  const ChooseLevelScreen({super.key});
  static const route = '/levels';

  @override
  State<ChooseLevelScreen> createState() => _ChooseLevelScreenState();
}

class _ChooseLevelScreenState extends State<ChooseLevelScreen> {
  late int levelAvailable;

  final levels = [
    AppTexts.beginner,
    AppTexts.easy,
    AppTexts.intermediate,
    AppTexts.advanced,
    AppTexts.expert,
    AppTexts.master,
  ];

  @override
  Widget build(BuildContext context) {
    return BlocSelector<GameBloc, GameState, int>(
      selector: (state) => state.level,
      builder: (context, level) {
        levelAvailable = level;
        log('nnn levelAvailable $levelAvailable');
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
                      leftIconCallback: context.pop,
                      rightIconPath: '',
                      rightIconCallback: () {},
                      widget: SizedBox(height: 60),
                    ),
                    Align(
                      alignment: Alignment.center,
                      child: Container(
                        height: constraints.maxHeight * 0.74,
                        width: constraints.maxWidth * 0.94,
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage(Assets.mysteryHolder),
                            fit: BoxFit.fill,
                          ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.only(top: 64, bottom: 70.0),
                          child: SingleChildScrollView(
                            scrollDirection: Axis.vertical,
                            child: ListView.builder(
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              scrollDirection: Axis.vertical,
                              padding: EdgeInsets.only(left: 80, right: 80),
                              itemCount: levels.length,
                              itemBuilder: (ctx, index) {
                                return Padding(
                                  padding: const EdgeInsets.only(top: 8.0),
                                  child: ColorFiltered(
                                    colorFilter: levelAvailable >= index
                                        ? ColorFilter.mode(
                                            Colors.transparent,
                                            BlendMode.multiply,
                                          )
                                        : blackAndWhiteFilter,

                                    child: Container(
                                      height: 80,
                                      width: 290,
                                      decoration: BoxDecoration(
                                        image: DecorationImage(
                                          image: AssetImage(Assets.btnRectBtn),
                                          fit: BoxFit.fill,
                                        ),
                                      ),
                                      child: CupertinoButton(
                                        onPressed:  () {
                                                log('nnn ${levels[index]}');
                                                Navigator.of(context).push(
                                                  PageRouteBuilder(
                                                    pageBuilder: (_, __, ___) =>
                                                        PlayingScreen(
                                                          choosedLevel: index,
                                                        ),

                                                    transitionDuration:
                                                        const Duration(
                                                          milliseconds: 250,
                                                        ),
                                                    transitionsBuilder:
                                                        (
                                                          _,
                                                          opacity,
                                                          __,
                                                          child,
                                                        ) => FadeTransition(
                                                          opacity: opacity,
                                                          child: child,
                                                        ),
                                                  ),
                                                );
                                              }
                                            ,
                                        // onPressed: levelAvailable >= index
                                        //     ? () {
                                        //         log('nnn ${levels[index]}');
                                        //         Navigator.of(context).push(
                                        //           PageRouteBuilder(
                                        //             pageBuilder: (_, __, ___) =>
                                        //                 PlayingScreen(
                                        //                   choosedLevel: index,
                                        //                 ),

                                        //             transitionDuration:
                                        //                 const Duration(
                                        //                   milliseconds: 250,
                                        //                 ),
                                        //             transitionsBuilder:
                                        //                 (
                                        //                   _,
                                        //                   opacity,
                                        //                   __,
                                        //                   child,
                                        //                 ) => FadeTransition(
                                        //                   opacity: opacity,
                                        //                   child: child,
                                        //                 ),
                                        //           ),
                                        //         );
                                        //       }
                                        //     : null,
                                        child: Text(
                                          levels[index],
                                          style: AppTextStyles.buttonBody(
                                            context,
                                          ).xs,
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

  final blackAndWhiteFilter = ColorFilter.matrix(<double>[
    0.2126,
    0.7152,
    0.0722,
    0,
    0,
    0.2126,
    0.7152,
    0.0722,
    0,
    0,
    0.2126,
    0.7152,
    0.0722,
    0,
    0,
    0,
    0,
    0,
    1,
    0,
  ]);
}
