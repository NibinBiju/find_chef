import 'package:find_chef/common/theme/custom_theme.dart';
import 'package:find_chef/features/dashboard/presentation/home_page.dart';
import 'package:find_chef/features/dashboard/widgets/bottom_navigation_widget.dart';
import 'package:find_chef/features/splash_page/splash_page.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Find Chef',
      theme: CustomTheme.theme,
      home: SplashPage(),
      routes: {
        "/home": (context) => HomePage(),
        "/bottomNavi": (context) => BottomNavigationWidget(),
      },
    );
  }
}
