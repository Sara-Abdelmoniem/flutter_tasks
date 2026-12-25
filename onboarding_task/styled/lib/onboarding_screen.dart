import 'package:material_ui/material_ui.dart';
import 'package:styled/home_screen.dart';
import 'package:styled/tokens.dart';

import 'onboarding_screens.dart';

class OnboardingScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  int onboardingIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(vertical: 32, horizontal: 24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 24,
          children: [
            Container(
              alignment: Alignment.center,
              width: 40,
              height: 40,
              color: AppColors.primary,
              child: Text(
                "0${onboardingIndex + 1}",
                style: TextStyle(
                  color: AppColors.onPrimary,
                  fontFamily: "Inter",
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.5,
                ),
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 20,
              children: [
                Text(
                  OnboardingScreens.screens[onboardingIndex].heading
                      .toUpperCase(),
                  style: TextStyle(fontSize: 30, letterSpacing: -0.5),
                ),
                Container(
                  height: MediaQuery.heightOf(context) * 0.45,
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.primary, width: 2),
                  ),
                  child: Image.asset(
                    OnboardingScreens.screens[onboardingIndex].imageSrc,
                  ),
                ),
                Text(
                  OnboardingScreens.screens[onboardingIndex].desc,
                  style: TextStyle(
                    fontFamily: "Inter",
                    fontSize: 14,
                    color: AppColors.onSurface,
                  ),
                ),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 24,
              children: [
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      if (onboardingIndex == 2) {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (context) => HomeScreen()),
                        );
                      } else {
                        onboardingIndex++;
                      }
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: AppColors.onPrimary,
                    shape: RoundedRectangleBorder(),
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 20, horizontal: 24),
                    child: Text(
                      onboardingIndex == 2 ? "START SHOPPING" : "NEXT",
                      style: TextStyle(
                        fontFamily: "Inter",
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: 8,
                  children: [
                    Container(
                      width: 14,
                      height: 14,
                      decoration: BoxDecoration(
                        color: onboardingIndex == 0
                            ? AppColors.secondary
                            : AppColors.primary,
                        border: Border.all(color: AppColors.primary, width: 2),
                      ),
                    ),
                    Container(
                      width: 14,
                      height: 14,
                      decoration: BoxDecoration(
                        color: onboardingIndex == 1
                            ? AppColors.secondary
                            : AppColors.primary,
                        border: Border.all(color: AppColors.primary, width: 2),
                      ),
                    ),
                    Container(
                      width: 14,
                      height: 14,
                      decoration: BoxDecoration(
                        color: onboardingIndex == 2
                            ? AppColors.secondary
                            : AppColors.primary,
                        border: Border.all(color: AppColors.primary, width: 2),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}