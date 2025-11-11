// ignore_for_file: public_member_api_docs, sort_constructors_first
// ignore_for_file: library_private_types_in_public_api

import '/app_core/desing/colors.dart' show AppColors;
import 'package:flutter/material.dart';

const String _fontFranklin = 'Franklin';

const EdgeInsets mainAppPadding = EdgeInsets.only(
  left: 8.0,
  right: 8.0,
  top: 40.0,
);
const EdgeInsets bottomMenuPadding = EdgeInsets.only(
  left: 8.0,
  right: 8.0,
  bottom: 8.0,
);

final textGreyShadows = [
  Shadow(offset: Offset(-1, -1), color: AppColors.main.grey),
  Shadow(offset: Offset(1, 1), color: AppColors.main.grey),
];
final textDarkGreyShadows = [
  Shadow(offset: Offset(1, 1), color: AppColors.main.darkGrey),
];

final textWhiteShadows = [
  Shadow(offset: Offset(1, 2), color: AppColors.main.white),
];

sealed class AppTextStyles {
  // static Titles titles(BuildContext context) => Titles(context);
  static Buttons buttonBody(BuildContext context) => Buttons(context);
  static TinyBody tinyBody(BuildContext context) => TinyBody(context);
}

sealed class AppSize {
  static double iconSize = 74;
  static double strtBtnSize = 90;
  // static double padding = 8;
}


class Buttons {
  late final TextStyle l;
  late final TextStyle m;
  late final TextStyle s;
  late final TextStyle xs;
  late final TextStyle sYellow;

  Buttons(BuildContext context) {
    l = _ButtonBody().l;
    m = _ButtonBody().m;
    s = _ButtonBody().s;
    xs = _ButtonBody().xs;
    sYellow = _ButtonBody().sYellow;
  }
}

class _ButtonBody {
  
  final TextStyle l = TextStyle(
    fontFamily: _fontFranklin,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.7,
    fontSize: 36,
    shadows: textDarkGreyShadows,
    color: AppColors.text.primary,
  );
  final TextStyle m = TextStyle(
    fontFamily: _fontFranklin,
    fontWeight: FontWeight.w700,
    fontSize: 32,
    letterSpacing: 0.7,
    shadows: textDarkGreyShadows,
    color: AppColors.text.primary,
  );
  final TextStyle s = TextStyle(
    fontFamily: _fontFranklin,
    fontWeight: FontWeight.w700,
    fontSize: 28,
    letterSpacing: 0.7,
    shadows: textDarkGreyShadows,
    color: AppColors.text.primary,
  );
 
  final TextStyle sYellow = TextStyle(
    fontFamily: _fontFranklin,
    fontWeight: FontWeight.w700,
    fontSize: 28,
    letterSpacing: 0.7,
    shadows: textWhiteShadows,
    color: AppColors.text.secondary,
  );
   final TextStyle xs = TextStyle(
    fontFamily: _fontFranklin,
    fontWeight: FontWeight.w700,
    fontSize: 22,
    letterSpacing: 0.7,
    shadows: textDarkGreyShadows,
    color: AppColors.text.primary,
  );
}

class TinyBody {
  late final TextStyle xs;
  late final TextStyle s;
  late final TextStyle m;
  late final TextStyle l;
  late final TextStyle xl;
  late final TextStyle info;
  late final TextStyle wisdom;

  TinyBody(BuildContext context) {
    xs = _TinyBody().xs;
    s = _TinyBody().s;
    m = _TinyBody().m;
    l = _TinyBody().l;
    xl = _TinyBody().xl;
    info = _TinyBody().info;
    wisdom = _TinyBody().wisdom;
  }
}

class _TinyBody {
  final TextStyle wisdom = TextStyle(
    fontFamily: _fontFranklin,
    fontWeight: FontWeight.w500,
    fontSize: 19,
    letterSpacing: 1,
    color: AppColors.main.brown,
  );
  final TextStyle xs = TextStyle(
    fontFamily: _fontFranklin,
    fontWeight: FontWeight.w500,
    fontSize: 11,
    letterSpacing: 1,
    color: AppColors.text.primary,
  );
  final TextStyle s = TextStyle(
    fontFamily: _fontFranklin,
    fontWeight: FontWeight.w500,
    fontSize: 16,
    letterSpacing: 1,
    color: AppColors.text.primary,
  );

  final TextStyle m = TextStyle(
    fontFamily: _fontFranklin,
    fontWeight: FontWeight.w500,
    fontSize: 17,
    letterSpacing: 0.4,
    shadows: textDarkGreyShadows,
    color: AppColors.text.primary,
  );
  final TextStyle l = TextStyle(
    fontFamily: _fontFranklin,
    fontWeight: FontWeight.w500,
    fontSize: 18,
    letterSpacing: 0.4,
    color: AppColors.text.primary,
    shadows: textDarkGreyShadows,
  );
  final TextStyle info = TextStyle(
    fontFamily: _fontFranklin,
    fontWeight: FontWeight.w300,
    fontSize: 18,
    letterSpacing: 0.4,
    color: AppColors.main.brown
    // shadows: textDarkGreyShadows,
  );
  final TextStyle xl = TextStyle(
    fontFamily: _fontFranklin,
    fontWeight: FontWeight.w500,
    fontSize: 22,
    letterSpacing: 0.4,
    color: AppColors.accent.secondary,
    shadows: textWhiteShadows,
  );
}
