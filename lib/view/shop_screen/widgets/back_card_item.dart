import 'package:chicknguess/app_core/desing/assets.dart';
import 'package:chicknguess/app_core/desing/colors.dart';
import 'package:chicknguess/app_core/desing/styles.dart';
import 'package:chicknguess/view/global_widgets/balance_holder.dart';
import 'package:flutter/material.dart';

class BackCardItem extends StatelessWidget {
  const BackCardItem({
    super.key,
    required this.height,
    required this.width,
    required this.cardBack,
    required this.price,
  });
  final double height;
  final double width;
  final String cardBack;
  final double price;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(cardBack), fit: BoxFit.fill),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          BalanceHolder(
            height: 40,
            width: 90,
            child: Padding(
              padding: const EdgeInsets.all(2.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Text(
                    price.toStringAsFixed(0),
                    style: AppTextStyles.tinyBody(
                      context,
                    ).s.apply(color: AppColors.accent.secondary),
                  ),
                  Image.asset(Assets.coin, height: 20),
                ],
              ),
            ),
          ),
          SizedBox(height: 3),
        ],
      ),
    );
  }
}
