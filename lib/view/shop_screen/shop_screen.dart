import 'dart:async' show Timer;

import 'package:chicknguess/navigator/app_navigator.dart';
import 'package:chicknguess/view/game_screen/bloc/game_bloc.dart';
import 'package:chicknguess/view/global_widgets/balance_holder.dart';
import 'package:chicknguess/view/global_widgets/mystery_holder_container.dart';
import 'package:chicknguess/view/shop_screen/widgets/back_card_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart' show BlocBuilder, ReadContext;
import 'package:toast/toast.dart' show Toast, ToastContext;

import '../../app_core/desing/assets.dart' show Assets;
import '../../app_core/desing/colors.dart' show AppColors;
import '../../app_core/desing/styles.dart' show AppTextStyles;
import '../../app_core/desing/texts.dart' show AppTexts;
import '../global_widgets/background.dart' show Background;
import '../global_widgets/top_bar_group.dart' show TopBarGroup;

class ShopScreen extends StatefulWidget {
  const ShopScreen({super.key});
  static const route = '/shop';

  @override
  State<ShopScreen> createState() => _ShopScreenState();
}

class _ShopScreenState extends State<ShopScreen> {
  final textStyle = TextStyle(
    fontFamily: 'Franklin',
    fontWeight: FontWeight.w200,
    fontSize: 17,
    letterSpacing: 1,
    color: AppColors.main.brown,
  );
  int seconds = 1;
  late List cardBacks;
  late double _balance;

  @override
  void initState() {
    ToastContext().init(context);
    cardBacks = [
      Assets.backCardOne,
      Assets.backCardTwo,
      Assets.backCardThree,
      Assets.backCardFour,
      Assets.backCardFive,
      Assets.backCardSix,
    ];
    _startTimer();
    super.initState();
  }

  _startTimer() {
    Timer.periodic(const Duration(milliseconds: 200), (timer) {
      if (seconds == 0) {
        showTapLongPressToBuy();
        timer.cancel();
      } else {
        seconds--;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GameBloc, GameState>(
      builder: (context, state) {
        _balance = state.balance;
        return Scaffold(
          resizeToAvoidBottomInset: false,
          body: Background(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final xsIphone = constraints.maxWidth < 400;
                return Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    TopBarGroup(
                      titlePath: Assets.shopTitle,
                      leftIconPath: Assets.backIcon,
                      widget: SizedBox(height: 60),
                      leftIconCallback: context.pop,
                      rightIconPath: '',
                      rightIconCallback: () {},
                    ),
                    SizedBox(height: 4),
                    BalanceHolder(
                      width: 140,
                      height: 55,
                      child: Padding(
                        padding: EdgeInsets.all(9),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Text(
                              _balance.toStringAsFixed(0),
                              style: AppTextStyles.tinyBody(context).s.apply(
                                color: AppColors.accent.secondary,
                                fontSizeDelta: 4,
                              ),
                            ),
                            Image.asset(Assets.coin, height: 30),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 4),
                    MysteryHolderContainer(
                      width: constraints.maxWidth,
                      height: xsIphone? constraints.maxHeight * 0.67 : constraints.maxHeight * 0.7,
                      child: SingleChildScrollView(
                        child: Padding(
                          padding: xsIphone
                              ? const EdgeInsets.only(left: 60.0, right: 60)
                              : const EdgeInsets.only(left: 48.0, right: 48),
                          child: GridView.builder(
                            //  physics: NeverScrollableScrollPhysics(),
                            itemCount: cardBacks.length,
                            shrinkWrap: true,
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                ),
                            itemBuilder: (ctx, index) {
                              return Padding(
                                padding: EdgeInsets.only(
                                  left: 22,
                                  right: 22,
                                  bottom: 10,
                                ),
                                child: GestureDetector(
                                  onLongPress: () {
                                    if (_balance < 100) {
                                      showToastNotEnough();
                                    } else {
                                      context.read<GameBloc>().add(
                                        BalanceUpdateEvent(
                                          value: 100,
                                          plus: false,
                                        ),
                                      );
                                      context.read<GameBloc>().add(
                                        CardBgEvent(bgValue: cardBacks[index]),
                                      );
                                      showToastGreate();
                                    }
                                  },
                                  child: BackCardItem(
                                    height: 190,
                                    width: 90,
                                    cardBack: cardBacks[index],
                                    price: 100,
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

  showTapLongPressToBuy() {
    if (mounted) {
      Toast.show(
        backgroundColor: AppColors.accent.primary,
        backgroundRadius: 10,
        AppTexts.tapLongPress,
        gravity: 0,
        duration: 1,
        textStyle: textStyle,
      );
    }
  }

  showToastGreate() {
    if (mounted) {
      Toast.show(
        backgroundColor: AppColors.accent.primary,
        backgroundRadius: 10,
        AppTexts.greate,
        gravity: 0,
        duration: 2,
        textStyle: textStyle,
      );
    }
  }

  showToastNotEnough() {
    if (mounted) {
      Toast.show(
        backgroundColor: AppColors.accent.primary,
        backgroundRadius: 10,
        AppTexts.notEnoughCoins,
        gravity: 0,
        duration: 2,
        textStyle: textStyle,
      );
    }
  }
}
