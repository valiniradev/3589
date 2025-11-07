import 'dart:developer';

import 'package:chicknguess/navigator/app_navigator.dart';
import 'package:flutter/material.dart';

import '../../app_core/desing/assets.dart' show Assets;
import '../global_widgets/background.dart' show Background;
import '../global_widgets/mystery_holder_container.dart'
    show MysteryHolderContainer;
import '../global_widgets/top_bar_group.dart' show TopBarGroup;

class DailyDetailsScreen extends StatefulWidget {
  const DailyDetailsScreen({super.key, required this.dayNum});
  final int dayNum;
  static const route = '/daily-details';

  @override
  State<DailyDetailsScreen> createState() => _DailyDetailsScreenState();
}

class _DailyDetailsScreenState extends State<DailyDetailsScreen> {
  @override
  void initState() {
    log('nnn ${widget.dayNum}');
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
                  leftIconCallback: context.pop,
                  rightIconPath: '',
                  rightIconCallback: () {},
                ),
                Align(
                  alignment: Alignment.center,
                  child: MysteryHolderContainer(
                    height: constraints.maxHeight * 0.74,
                    width: constraints.maxWidth * 0.94,
                    child: Padding(
                      padding: const EdgeInsets.only(top: 64, bottom: 70.0),
                      child: Padding(
                        padding: EdgeInsets.only(
                          top: 0,
                          left: 60,
                          right: 60,
                          bottom: 40,
                        ),
                        child: SingleChildScrollView(child: Center()),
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
