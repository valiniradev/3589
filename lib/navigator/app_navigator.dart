import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';

import '../view/achievements_screen/achievements_screen.dart'
    show AchievementsScreen;
import '../view/choose_level_screen/choose_level_screen.dart'
    show ChooseLevelScreen;
import '../view/daily_bonus_screen/daily_bonus_screen.dart'
    show DailyBonusScreen;
import '../view/daily_bonus_screen/daily_details_screen.dart'
    show DailyDetailsScreen;
import '../view/game_screen/playing_screen.dart' show PlayingScreen;
import '../view/info_screen/info_screen.dart' show InfoScreen;
import '../view/loading_screen/loading_screen.dart';
import '../view/menu_screen/menu_screen.dart' show MenuScreen;
import '../view/account_screen/account_screen.dart' show AccountScreen;
import '../view/policy_screen/policy_screen.dart' show PolicyScreen;
import '../view/settings_screen/settings_screen.dart' show SettingsScreen;
import '../view/shop_screen/shop_screen.dart' show ShopScreen;
import '../view/terms_screen/terms_screen.dart' show TermsOfUseScreen;
import '../view/won_lose_screen/won_lose_screen.dart' show WonLoseScreen;

sealed class AppNavigator {
  const AppNavigator._();

  static Route<dynamic> generateRoutes(RouteSettings settings) {
    switch (settings.name) {
      case LoadingScreen.route:
        return PageTransition(
          child: LoadingScreen(
            onComplete: () {},
            isFirstOpen: false,
            isSecondOpen: false,
          ),
          isIos: false,
          duration: Durations.medium1,
          type: PageTransitionType.fade,
        );
      case MenuScreen.route:
        return PageTransition(
          child: MenuScreen(),
          isIos: false,
          duration: Durations.medium1,
          type: PageTransitionType.fade,
        );
      case AccountScreen.route:
        return PageTransition(
          child: AccountScreen(),
          isIos: false,
          duration: Durations.medium1,
          type: PageTransitionType.fade,
        );
      case SettingsScreen.route:
        return PageTransition(
          child: SettingsScreen(),
          isIos: false,
          duration: Durations.medium1,
          type: PageTransitionType.fade,
        );
      case ChooseLevelScreen.route:
        return PageTransition(
          child: ChooseLevelScreen(),
          isIos: false,
          duration: Durations.medium1,
          type: PageTransitionType.fade,
        );
      case PlayingScreen.route:
        return PageTransition(
          child: PlayingScreen(choosedLevel: 0, cardBack: '',),
          isIos: false,
          duration: Durations.medium1,
          type: PageTransitionType.fade,
        );
      case DailyBonusScreen.route:
        return PageTransition(
          child: DailyBonusScreen(),
          isIos: false,
          duration: Durations.medium1,
          type: PageTransitionType.fade,
        );
      case DailyDetailsScreen.route:
        return PageTransition(
          child: DailyDetailsScreen(dayNum: 0, showWisdomOnStart: false),
          isIos: false,
          duration: Durations.medium1,
          type: PageTransitionType.fade,
        );
      case TermsOfUseScreen.route:
        return PageTransition(
          child: TermsOfUseScreen(),
          isIos: false,
          duration: Durations.medium1,
          type: PageTransitionType.fade,
        );
      case PolicyScreen.route:
        return PageTransition(
          child: PolicyScreen(),
          isIos: false,
          duration: Durations.medium1,
          type: PageTransitionType.fade,
        );
      case ShopScreen.route:
        return PageTransition(
          child: ShopScreen(),
          isIos: false,
          duration: Durations.medium1,
          type: PageTransitionType.fade,
        );
      case AchievementsScreen.route:
        return PageTransition(
          child: AchievementsScreen(),
          isIos: false,
          duration: Durations.medium1,
          type: PageTransitionType.fade,
        );
      case WonLoseScreen.route:
        return PageTransition(
          child: WonLoseScreen(won: false),
          isIos: false,
          duration: Durations.medium1,
          type: PageTransitionType.fade,
        );
      case InfoScreen.route:
        return PageTransition(
          child: InfoScreen(),
          isIos: false,
          duration: Durations.medium1,
          type: PageTransitionType.fade,
        );

      default:
        throw Exception('Exeption route: ${settings.name}');
    }
  }
}

extension NavigationExtension on BuildContext {
  void pop<T extends Object?>([T? result]) {
    Navigator.of(this).pop(result);
  }

  Future<T?> push<T extends Object?>(String routeName, {Object? arguments}) {
    return Navigator.of(this).pushNamed<T>(routeName, arguments: arguments);
  }

  Future<T?> pushNamedAndRemoveUntil<T extends Object?>(
    String routeName, {
    Object? arguments,
    bool Function(Route<dynamic>)? predicate,
  }) {
    return Navigator.of(this).pushNamedAndRemoveUntil<T>(
      routeName,
      predicate ?? (route) => false,
      arguments: arguments,
    );
  }
}
