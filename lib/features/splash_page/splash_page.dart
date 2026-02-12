import 'package:find_chef/common/theme/text_style_theme.dart';
import 'package:find_chef/core/config/text_config.dart';
import 'package:flutter/material.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    Future.delayed(Duration(seconds: 3), () {
      if (!mounted) return;
      Navigator.pushReplacementNamed(context, "/bottomNavi");
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(TextConfig.appName, style: TextStyleTheme.boldHeadText),
            Text(TextConfig.appSlogan, style: TextStyleTheme.midText),
          ],
        ),
      ),
    );
  }
}
