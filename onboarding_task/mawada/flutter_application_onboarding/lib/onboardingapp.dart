
import 'package:flutter_application_onboarding/resource/colors.dart';
import 'package:flutter_application_onboarding/resource/text_style.dart';
import 'package:material_ui/material_ui.dart';

import 'splash_screen.dart';

class onboardingapp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
    debugShowCheckedModeBanner: false,
     home:SplashScreen(),
     theme: ThemeData(
      fontFamily: AppTextStyles.inter,
    scaffoldBackgroundColor: AppColors.cwhite
     )
    );
  }
}