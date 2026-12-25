import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:styled/onboarding_screen.dart';
import 'package:styled/tokens.dart';

class SplashScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(
      Duration(seconds: 3),
      () => Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => OnboardingScreen()),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsetsGeometry.symmetric(
            vertical: 48,
            horizontal: 24,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 16,
            children: [
              Text(
                "STYLED",
                style: TextStyle(fontSize: 56, letterSpacing: -1.4),
              ),
              Container(
                width: 192,
                height: 20,
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.primary, width: 2),
                  color: AppColors.secondary,
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  "CONTEMPORARY ARCHIVE & BOUTIQUE",
                  style: TextStyle(
                    fontFamily: "Inter",
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
