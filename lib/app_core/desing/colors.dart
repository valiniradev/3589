// ignore_for_file: library_private_types_in_public_api

import 'package:flutter/material.dart';

sealed class AppColors {
  static const _Main _main = _Main();
  static const _AccentColors _accent = _AccentColors();
  static const _Text _text = _Text();

  static _Main get main => _main;
  static _AccentColors get accent => _accent;
  static _Text get text => _text;
}

class _Main {
  const _Main();
  final Color background = const Color.fromARGB(255, 0, 152, 182);
  final Color black = const Color.fromARGB(255, 0, 0, 0);
  final Color white = const Color.fromARGB(255, 255, 255, 255);
  final Color whiteTransperent = const Color.fromARGB(145, 255, 255, 255);
  final Color grey = const Color.fromARGB(255, 150, 150, 150);
  final Color darkGrey = const Color.fromARGB(255, 59, 59, 59);
  final Color brown = const Color.fromARGB(255, 78, 44, 14);
}

class _AccentColors {
  const _AccentColors();
  final Color green = const Color.fromARGB(255, 41, 232, 121);
  final Color primary = const Color.fromARGB(255, 255, 213, 2);
  final Color secondary = const Color.fromARGB(255, 0, 122, 98);
}

class _Text {
  const _Text();
  final Color primary = const Color.fromARGB(255, 255, 255, 255);
  final Color secondary = const Color.fromARGB(255, 235, 174, 5);
  final Color shadows = const Color.fromARGB(221, 64, 61, 65);
}
