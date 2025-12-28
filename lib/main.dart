import 'package:flutter/material.dart';
import 'package:space1/details/scren3.dart';
import 'package:space1/home_screen/scren2.dart';
import 'package:space1/screen/scren1.dart';
import 'package:space1/ui/app_routes.dart';

import 'ui/colors.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.dark,
      darkTheme: ThemeData(scaffoldBackgroundColor: AppColors.black,
          elevatedButtonTheme: ElevatedButtonThemeData(
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.all(16),
                backgroundColor: AppColors.red,
                foregroundColor: AppColors.white,
                iconColor: AppColors.white,
                iconSize: 22,
              )
          )
      ),
      initialRoute: AppRoutes.loginRoute,
      routes: {
        AppRoutes.loginRoute: (context) => const login(),
        AppRoutes.homeRoute: (context) => HomeScreen(),
        AppRoutes.planetDetailsRoute :(context)=>PlanetDetails(),
      },

    );
  }
}
