import 'package:chicknguess/app_core/desing/texts.dart';
import 'package:chicknguess/navigator/app_navigator.dart';
import 'package:chicknguess/view/game_screen/bloc/game_bloc.dart';
import 'package:chicknguess/view/account_screen/bloc/account_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart'
    show BlocProvider, MultiBlocProvider, RepositoryProvider;
import 'package:shared_preferences/shared_preferences.dart'
    show SharedPreferences;

import 'app_core/desing/colors.dart';
import 'app_core/desing/theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  SystemChrome.setSystemUIOverlayStyle(
    SystemUiOverlayStyle(
      statusBarIconBrightness: Brightness.light,
      statusBarColor: AppColors.main.black,
      systemNavigationBarColor: AppColors.main.black,
    ),
  );
  SharedPreferences preferences = await SharedPreferences.getInstance();

  runApp(ChickGuessApp(prefs: preferences));
}

class ChickGuessApp extends StatelessWidget {
  const ChickGuessApp({super.key, required this.prefs});
  final SharedPreferences prefs;

  @override
  Widget build(BuildContext context) {
    
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context)=> AccountBloc(prefs: prefs)),
        BlocProvider(create: (context)=> GameBloc(prefs: prefs)),
   ],
      child: RepositoryProvider(
        create: (context) => prefs,
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: AppTheme.mainTheme,
          title: AppTexts.appTitle,
          onGenerateRoute: AppNavigator.generateRoutes,
        ),
      ),
    );
  }
}
