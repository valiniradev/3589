import 'dart:async' show Timer;
import 'dart:developer';

import 'package:chicknguess/app_core/constants.dart';
import 'package:chicknguess/app_core/desing/styles.dart';
import 'package:chicknguess/app_core/desing/texts.dart';
import 'package:chicknguess/navigator/app_navigator.dart';
import 'package:chicknguess/view/game_screen/bloc/game_bloc.dart';
import 'package:chicknguess/view/game_screen/model/guess_card.dart';
import 'package:chicknguess/view/game_screen/widgets/playing_background.dart';
import 'package:chicknguess/view/global_widgets/image_holder.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart' show BlocSelector;
import 'package:flutter_flip_card/flutter_flip_card.dart';

import '../../app_core/desing/assets.dart' show Assets;
import 'widgets/card_widget.dart' show CardWidget;

class PlayingScreen extends StatefulWidget {
  const PlayingScreen({super.key, required this.choosedLevel});
  static const route = '/playing';
  final int choosedLevel;

  @override
  State<PlayingScreen> createState() => _PlayingScreenState();
}

class _PlayingScreenState extends State<PlayingScreen>
    with TickerProviderStateMixin {
  int _choosedLevel = 0;
  int _grid = 0;
  int _mysteryNumber = 0;
  late AnimationController _controller;
  late Animation<double> _animation;
  late int _durationInSeconds;
  int availableLevel = 0;
  int seconds = 0;
  late Timer _timer;
  bool timerInits = false;
  bool isTappedOnCard = false;
  late Duration _remainingDuration;
  bool canChangeMystery = false;

  List<GuessCard> startCards = [];
  List<GuessCard> quessCard = [];
  List<int> numBegginer = [4, 15, 8, 26, 33, 28];

  @override
  void initState() {
    _choosedLevel = widget.choosedLevel;
    log('_choosedLevel $_choosedLevel');
    startCards = cards
        .map((card) => GuessCard(card: card['card'], riddle: card['riddle']))
        .toList();

    // startCards.shuffle();
    initCards(_choosedLevel);
    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _animation = Tween<double>(
      begin: 1.0,
      end: 1.10,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
    // startCards.shuffle();

    super.initState();
  }

  // begginer - 3x3 = 5 правильних, 7 sec
  // easy - 4x4 = 6 правильних, 5 sec
  // interm - 4x4 = 6 правильних, 3 sec
  // advanced - 5x5 = 15 правильних, 5 sec
  // expert - 5x5 = 15 правильних, 3 sec
  // advanced - 5x6 = 15 правильних, 3 sec

  initCards(int level) {
    // startCards.shuffle();
    switch (level) {
      case 0:
        _grid = 3;
        _durationInSeconds = 7;
        for (int i = 0; i < 9; i++) {
          quessCard.add(startCards[i]);
          log('${quessCard[i].card}');
          log('${quessCard[i].riddle}');
        }
        _mysteryNumber = quessCard.length - 1;
        log('nnn _mysteryNumber $_mysteryNumber');
        log('nnn quessCard.length ${quessCard.length}');
        break;
      case 1:
        _grid = 4;
        _durationInSeconds = 5;
        for (int i = 0; i < 16; i++) {
          quessCard.add(startCards[i]);
          log('${quessCard[i].card}');
          log('${quessCard[i].riddle}');
        }
        _mysteryNumber = quessCard.length - 1;
        break;
      case 2:
        _grid = 4;
        _durationInSeconds = 3;

        break;
      case 3:
        _grid = 5;
        _durationInSeconds = 5;

        break;
      case 4:
        _grid = 5;
        _durationInSeconds = 3;

        break;
      case 5:
        _grid = 5;
        _durationInSeconds = 3;

        break;
      default:
    }
  }

  void _handleTap() {
    _controller.forward().then((_) {
      _controller.reverse();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    if (timerInits) {
      _timer.cancel();
    }
    super.dispose();
  }

  void _startTimer() {
    setState(() {
      _mysteryNumber -= 1;
      timerInits = true;
      // canFlip = false;
    });
    seconds = _remainingDuration.inSeconds;

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (seconds == 0) {
        timer.cancel();
        log("Countdown finished!");
        setState(() {
          timerInits = false;
        });
      } else {
        setState(() {
          seconds -= 1;
          _remainingDuration =
              (_remainingDuration - const Duration(seconds: 1));
          log('${_remainingDuration.inSeconds}');
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocSelector<GameBloc, GameState, int>(
      selector: (state) => state.level,
      builder: (context, level) {
        availableLevel = level;

        _remainingDuration = Duration(seconds: _durationInSeconds);
        return Scaffold(
          resizeToAvoidBottomInset: false,
          body: PlayingBackground(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Padding(
                      padding: mainAppPadding,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SizedBox(
                            height: AppSize.iconSize,
                            width: AppSize.iconSize,
                            child: IconButton(
                              onPressed: context.pop,
                              icon: Image.asset(Assets.backIcon),
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              ImageHolder(
                                height: 60,
                                width: 90,
                                child: Text(
                                  '$seconds',
                                  style: AppTextStyles.tinyBody(context).xl,
                                ),
                              ),
                              SizedBox(width: 4),
                              ImageHolder(
                                height: 60,
                                width: 90,
                                child: Text(
                                  '3/5',
                                  style: AppTextStyles.tinyBody(context).xl,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(width: AppSize.iconSize, height: 90),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 10,
                        ),
                        child: GridView.builder(
                          itemCount: quessCard.length,
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: _grid,
                              ),
                          itemBuilder: (ctx, index) {
                            return GestureDetector(
                              onTap: () {
                                if (quessCard[_mysteryNumber].card.toString() ==
                                    quessCard[index].card.toString()) {
                                  setState(() {
                                    quessCard[index].flipped = true;
                                    canChangeMystery = true;
                                    _startTimer();
                                  });
                                  log('nnn YOU GUESS');
                                  log(
                                    '${Assets.cardsPath}${quessCard[index].riddle.toString()}.webp',
                                  );
                                }
                                // if (canFlip) {
                                //   Future.delayed(Durations.medium4).then((_) {
                                //     setState(() {
                                //       canFlip = false;
                                //       _startTimer();
                                //     });
                                //   });
                                // }
                              },
                              child: Padding(
                                padding: const EdgeInsets.only(
                                  left: 2,
                                  right: 2,
                                  bottom: 2,
                                  top: 2,
                                ),
                                child: FlipCard(
                                  rotateSide: RotateSide.right,
                                  onTapFlipping: false,
                                  controller: FlipCardController(),
                                  axis: FlipAxis.horizontal,
                                  backWidget: quessCard[index].flipped
                                      ? SizedBox(
                                          child: Image.asset(
                                            Assets.backCardTwo,
                                            fit: BoxFit.contain,
                                          ),
                                        )
                                      : CardWidget(
                                          height: 100,
                                          width: 70,
                                          image:
                                              '${Assets.cardsPath}${quessCard[index].card.toString()}.webp',
                                        ),

                                  frontWidget: !quessCard[index].flipped
                                      ? CardWidget(
                                          height: 100,
                                          width: 70,
                                          image:
                                              '${Assets.cardsPath}${quessCard[index].card.toString()}.webp',
                                        )
                                      : SizedBox(
                                          child: Image.asset(
                                            Assets.backCardTwo,
                                            fit: BoxFit.contain,
                                          ),
                                        ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Column(
                          children: [
                            GestureDetector(
                              onTap: !timerInits
                                  ? () {
                                      _handleTap();
                                      _startTimer();
                                    }
                                  : null,

                              child: AnimatedBuilder(
                                animation: _animation,
                                builder: (context, child) {
                                  return Transform.scale(
                                    scale: _animation.value,
                                    child: CardWidget(
                                      height: 100,
                                      width: 90,
                                      image: Assets.backCardOne,
                                    ),
                                  );
                                },
                              ),
                            ),
                            Text(
                              AppTexts.tapToStart,
                              style: AppTextStyles.tinyBody(context).xs,
                            ),
                          ],
                        ),

                        Container(
                          height: constraints.maxHeight * 0.25,
                          width: constraints.maxWidth * 0.65,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage(Assets.menuHolder),
                              fit: BoxFit.fill,
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                    left: 28,
                                    right: 28,
                                  ),
                                  child: Text(
                                    quessCard[_mysteryNumber].riddle.toString(),
                                    style: AppTextStyles.tinyBody(context).l,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 30),
                      ],
                    ),
                    SizedBox(height: 40),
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
