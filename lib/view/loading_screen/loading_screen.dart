import 'dart:async';
import 'dart:math' show pi, sin, cos;

import 'package:chicknguess/app_core/desing/assets.dart';
import 'package:chicknguess/navigator/app_navigator.dart';
import 'package:chicknguess/view/global_widgets/background.dart';
import 'package:chicknguess/view/menu_screen/menu_screen.dart';
import 'package:flutter/material.dart';

import '../../app_core/desing/colors.dart' show AppColors;
import '../../app_core/desing/styles.dart' show AppTextStyles;
import '../../app_core/desing/texts.dart' show AppTexts;

class LoadingScreen extends StatefulWidget {
  const LoadingScreen({
    super.key,
    required this.onComplete,
    required this.isFirstOpen,
    required this.isSecondOpen,
  });
  static const route = '/';
  final VoidCallback onComplete;
  final bool isFirstOpen;
  final bool isSecondOpen;

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen>
    with TickerProviderStateMixin {
  final List<AnimationController> _cardControllers = [];
  final List<Animation<double>> _cardAnimations = [];

  late Timer _timer;
  double _value = 0;
  double _width = 0;

  @override
  void initState() {
    _timerLoadingStart();
    _initializeCardAnimations();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future.delayed(Duration(seconds: 1), () {
        if (mounted) {
          context.pushNamedAndRemoveUntil(MenuScreen.route);
        }
      });
    });
    super.initState();
  }

  @override
  void dispose() {
    _timer.cancel();
    for (final controller in _cardControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  void _initializeCardAnimations() {
    for (int i = 0; i < 2; i++) {
      final controller = AnimationController(
        duration: Duration(seconds: 10 + i),
        vsync: this,
      )..repeat();

      final animation = Tween<double>(
        begin: 0.2,
        end: 6 * pi,
      ).animate(controller);

      _cardControllers.add(controller);
      _cardAnimations.add(animation);
    }
  }

  _timerLoadingStart() {
    _timer = Timer.periodic(const Duration(milliseconds: 135), (time) {
      if (mounted) {
        if (time.tick < 14) {
          setState(() {
            _value += 2;
            _width += 6;
          });
        }
        if (time.tick == 21) {
          setState(() {
            _value = 63;
            _width = 190;
          });
        }

        if (time.tick == 25) {
          setState(() {
            _value = 98;
            _width = 230;
          });
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Background(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return Stack(
              children: [
                ...List.generate(
                  2,
                  (index) => _buildFloatingCard(index, constraints),
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.end,

                  children: [
                    Center(
                      child: Image.asset(
                        height: constraints.maxHeight * 0.5,
                        Assets.madChicken,
                      ),
                    ),

                    DefaultTextStyle(
                      style: AppTextStyles.buttonBody(context).m,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          SizedBox(height: 40),
                          Padding(
                            padding: const EdgeInsets.only(bottom: 18.0),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Center(
                                  child: Text(
                                    AppTexts.loading,
                                    style: AppTextStyles.buttonBody(
                                      context,
                                    ).l.apply(color: AppColors.text.primary),
                                  ),
                                ),
                                SizedBox(height: 20),
                                Stack(
                                  fit: StackFit.loose,
                                  children: [
                                    Center(
                                      child: Container(
                                        height: 38,
                                        width: 280,
                                        decoration: BoxDecoration(
                                          border: Border.all(
                                            color: AppColors.main.white,
                                            width: 3,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            40,
                                          ),
                                        ),
                                        child: Container(
                                          height: 30,
                                          width: 240,
                                          decoration: BoxDecoration(
                                            border: Border.all(
                                              color: AppColors.accent.primary,
                                              width: 3,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              40,
                                            ),
                                          ),
                                          child: AnimatedContainer(
                                            duration: Duration(seconds: 1),
                                            height: 20,
                                            width: _width,
                                            child: Container(
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(40),
                                                gradient: LinearGradient(
                                                  begin: Alignment.bottomLeft,
                                                  end: Alignment.topRight,
                                                  colors: [
                                                    AppColors.accent.primary,
                                                    AppColors.accent.secondary,
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    Center(
                                      child: Padding(
                                        padding: const EdgeInsets.only(
                                          top: 12.0,
                                        ),
                                        child: Container(
                                          height: 8,
                                          width: 230,
                                          decoration: BoxDecoration(
                                            color:
                                                AppColors.main.whiteTransperent,
                                            borderRadius: BorderRadius.circular(
                                              30,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    Center(
                                      child: Padding(
                                        padding: const EdgeInsets.only(
                                          top: 6.0,
                                        ),
                                        child: Text(
                                          '${_value.toStringAsFixed(0)}%',
                                          style: AppTextStyles.buttonBody(context).xs
                                              .apply(
                                                color: AppColors.text.primary,
                                              ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 60),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildFloatingCard(int index, BoxConstraints constraints) {
    // Different positions and cards for variety
    final positions = [
      Offset(constraints.maxWidth * 0.1, constraints.maxHeight * 0.2),
      Offset(constraints.maxWidth * 0.75, constraints.maxHeight * 0.2),
      // Offset(size.width * 0.85, size.height * 0.15),
      // Offset(size.width * 0.05, size.height * 0.6),
      // Offset(size.width * 0.9, size.height * 0.7),
      // Offset(size.width * 0.15, size.height * 0.8),
      // Offset(size.width * 0.8, size.height * 0.4),
      // Offset(size.width * 0.2, size.height * 0.3),
      // Offset(size.width * 0.75, size.height * 0.6),
    ];

    return AnimatedBuilder(
      animation: _cardAnimations[index],
      builder: (context, child) {
        return Positioned(
          left: positions[index].dx + sin(_cardAnimations[index].value) * 20,
          top: positions[index].dy + cos(_cardAnimations[index].value) * 20,
          child: Transform.rotate(
            angle: _cardAnimations[index].value * 0.01,
            child: Opacity(
              opacity: 0.9,
              child: Container(
                width: 60,
                height: 85,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.main.black.withValues(alpha: 0.2),
                      offset: const Offset(0, 4),
                      blurRadius: 8,
                    ),
                  ],
                ),
                child: Image.asset(Assets.backCardOne, fit: BoxFit.contain),
              ),
            ),
          ),
        );
      },
    );
  }
}
