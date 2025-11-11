import 'dart:async' show Timer;
import 'dart:developer';

import 'package:chicknguess/app_core/constants.dart';
import 'package:chicknguess/app_core/desing/colors.dart' show AppColors;
import 'package:chicknguess/app_core/desing/styles.dart';
import 'package:chicknguess/app_core/desing/texts.dart';
import 'package:chicknguess/navigator/app_navigator.dart';
import 'package:chicknguess/view/achievements_screen/bloc/achievements_bloc.dart';
import 'package:chicknguess/view/game_screen/bloc/game_bloc.dart';
import 'package:chicknguess/view/game_screen/model/guess_card.dart';
import 'package:chicknguess/view/game_screen/widgets/playing_background.dart';
import 'package:chicknguess/view/global_widgets/image_holder.dart';
import 'package:chicknguess/view/won_lose_screen/won_lose_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart' show BlocSelector, ReadContext;
import 'package:flutter_flip_card/flutter_flip_card.dart';
import 'package:toast/toast.dart' show ToastContext, Toast;

import '../../app_core/desing/assets.dart' show Assets;

import 'widgets/card_widget.dart' show CardWidget;

class PlayingScreen extends StatefulWidget {
  const PlayingScreen({
    super.key,
    required this.choosedLevel,
    required this.cardBack,
  });
  static const route = '/playing';
  final int choosedLevel;
  final String cardBack;

  @override
  State<PlayingScreen> createState() => _PlayingScreenState();
}

class _PlayingScreenState extends State<PlayingScreen>
    with TickerProviderStateMixin {
  int _choosedLevel = 0;
  String _backCard = '';
  int _grid = 0;
  int _mysteryNumber = 0;
  int _needToGuessCount = 0;
  double _userGuessedCount = 0;
  int _userNotGuessedCount = 0;
  late AnimationController _controller;
  late Animation<double> _animation;
  late int _durationInSeconds;
  int availableLevel = 0;
  int seconds = 0;
  late Timer _timer;
  bool timerInits = false;
  bool isTappedToStart = false;
  late Duration _remainingDuration;
  bool canChangeMystery = false;
  bool guessed = false;

  List<GuessCard> startCards = [];
  List<GuessCard> quessCard = [];
  // List<int> numBegginer = [4, 15, 8, 26, 33, 28];
  final textStyle = TextStyle(
    fontFamily: 'Franklin',
    fontWeight: FontWeight.w200,
    fontSize: 17,
    letterSpacing: 1,
    color: AppColors.main.brown,
  );
  final textStyleShowCoin = TextStyle(
    fontFamily: 'Franklin',
    fontWeight: FontWeight.w200,
    fontSize: 30,
    letterSpacing: 1,
    shadows: textDarkGreyShadows,
    color: AppColors.main.white,
  );

  @override
  void initState() {
    ToastContext().init(context);
    _choosedLevel = widget.choosedLevel;
    _backCard = widget.cardBack;
    log('_choosedLevel $_choosedLevel');
    startCards = cards
        .map((card) => GuessCard(card: card['card'], riddle: card['riddle']))
        .toList();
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
        for (int i = 0; i < firstLevel; i++) {
          quessCard.add(startCards[i]);
        }
        _needToGuessCount = 5;
        break;
      case 1:
        _grid = 4;
        _durationInSeconds = 5;
        for (int i = 0; i < secondLevel; i++) {
          quessCard.add(startCards[i]);
        }
        _needToGuessCount = 6;
        break;
      case 2:
        _grid = 4;
        _durationInSeconds = 3;
        for (int i = 0; i < thirdLevel; i++) {
          quessCard.add(startCards[i]);
        }

        _needToGuessCount = 6;
        break;
      case 3:
        _grid = 5;
        _durationInSeconds = 5;
        for (int i = 0; i < fourthFifthSixthLevel; i++) {
          quessCard.add(startCards[i]);
        }

        _needToGuessCount = 15;
        break;
      case 4:
        _grid = 5;
        _durationInSeconds = 3;
        for (int i = 0; i < fourthFifthSixthLevel; i++) {
          quessCard.add(startCards[i]);
        }

        _needToGuessCount = 15;
        break;
      case 5:
        _grid = 5;
        _durationInSeconds = 3;
        for (int i = 0; i < fourthFifthSixthLevel; i++) {
          quessCard.add(startCards[i]);
        }

        _needToGuessCount = 15;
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
      timerInits = true;
    });
    if (_mysteryNumber == quessCard.length) {
      Future.delayed(Durations.long1).then((_) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          Navigator.of(context).push(
            PageRouteBuilder(
              pageBuilder: (_, __, ___) => WonLoseScreen(won: false),
              transitionDuration: const Duration(milliseconds: 250),
              transitionsBuilder: (_, opacity, __, child) =>
                  FadeTransition(opacity: opacity, child: child),
            ),
          );
        });
      });
      return;
    }

    if (canChangeMystery && (_mysteryNumber < quessCard.length)) {
      setState(() {
        _mysteryNumber++;
        log('_mysteryNumber++ $_mysteryNumber');
      });
    }
    seconds = _remainingDuration.inSeconds;
    if (mounted) {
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
          });
        }
      });
    }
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
                log('nnn ${constraints.maxWidth}');
                final xsIphone = constraints.maxWidth < 400;
                log('nnn xsIphone $xsIphone');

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
                                width: 105,
                                child: Text(
                                  '$seconds',
                                  style: AppTextStyles.tinyBody(context).xl,
                                ),
                              ),
                              SizedBox(width: 4),
                              ImageHolder(
                                height: 60,
                                width: 105,
                                child: Text(
                                  '${_userGuessedCount.toStringAsFixed(0)}/$_needToGuessCount',
                                  style: AppTextStyles.tinyBody(context).xl,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            width: xsIphone ? 20 : AppSize.iconSize,
                            height: 90,
                          ),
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
                              onTap: timerInits
                                  ? () {
                                      if (quessCard[_mysteryNumber].card
                                              .toString() !=
                                          quessCard[index].card.toString()) {
                                        _showOopsToast();
                                        _userNotGuessedCount++;
                                        if (_userNotGuessedCount ==
                                            _needToGuessCount) {
                                          log('nnn YOU LOSE');
                                          Future.delayed(Durations.long1).then((
                                            _,
                                          ) {
                                            WidgetsBinding.instance
                                                .addPostFrameCallback((_) {
                                                  Navigator.of(context).push(
                                                    PageRouteBuilder(
                                                      pageBuilder:
                                                          (_, __, ___) =>
                                                              WonLoseScreen(
                                                                won: false,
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
                                                });
                                          });
                                          return;
                                        }
                                        setState(() {
                                          canChangeMystery = true;
                                          if (timerInits) {
                                            _remainingDuration = Duration(
                                              seconds: _durationInSeconds,
                                            );
                                            _timer.cancel();
                                            _startTimer();
                                          }
                                        });
                                        return;
                                      }

                                      if (quessCard[_mysteryNumber].card
                                              .toString() ==
                                          quessCard[index].card.toString()) {
                                        _showCoinsToast();
                                        setState(() {
                                          _userGuessedCount++;
                                          quessCard[index].flipped = true;
                                          canChangeMystery = true;
                                          if (timerInits) {
                                            _remainingDuration = Duration(
                                              seconds: _durationInSeconds,
                                            );
                                            _timer.cancel();
                                            _startTimer();
                                          }
                                        });
                                        if (_userGuessedCount ==
                                            _needToGuessCount) {
                                          context.read<GameBloc>().add(
                                            BalanceUpdateEvent(
                                              value: _userGuessedCount,
                                              plus: true,
                                            ),
                                          );
                                          switch (_choosedLevel) {
                                            case 0:
                                              context
                                                  .read<AchievementsBloc>()
                                                  .add(
                                                    BeginnerLuckEvent(
                                                      value: true,
                                                    ),
                                                  );
                                              break;
                                            case 1:
                                              context
                                                  .read<AchievementsBloc>()
                                                  .add(
                                                    DailyDiggerEvent(
                                                      value: true,
                                                    ),
                                                  );
                                              break;
                                            default:
                                          }
                                          _choosedLevel++;
                                          context.read<GameBloc>().add(
                                            LevelEvent(
                                              levelValue: _choosedLevel,
                                            ),
                                          );
                                          Future.delayed(Durations.long1).then((
                                            _,
                                          ) {
                                            WidgetsBinding.instance
                                                .addPostFrameCallback((_) {
                                                  Navigator.of(context).push(
                                                    PageRouteBuilder(
                                                      pageBuilder:
                                                          (_, __, ___) =>
                                                              WonLoseScreen(
                                                                won: true,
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
                                                });
                                          });
                                        }
                                        return;
                                      }
                                    }
                                  : null,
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
                                            _backCard,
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
                                      image: _backCard,
                                    ),
                                  );
                                },
                              ),
                            ),
                            Text(
                              AppTexts.tapOnCard,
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
                                    timerInits
                                        ? quessCard[_mysteryNumber].riddle
                                              .toString()
                                        : '',
                                    style: xsIphone
                                        ? AppTextStyles.tinyBody(context).m
                                        : AppTextStyles.tinyBody(context).l,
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

  _showCoinsToast() {
    if (mounted) {
      Toast.show(
        backgroundColor: Colors.transparent,
        backgroundRadius: 10,
        AppTexts.plusOneCoin,
        gravity: 1,
        duration: 1,
        textStyle: textStyleShowCoin,
      );
    }
  }

  _showOopsToast() {
    if (mounted) {
      Toast.show(
        backgroundColor: AppColors.accent.primary,
        backgroundRadius: 10,
        AppTexts.oopsNope,
        gravity: 1,
        duration: 1,
        textStyle: textStyle,
      );
    }
  }
}
