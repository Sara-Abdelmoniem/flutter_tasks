import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter1/OnboardingScreen.dart';
import 'package:flutter_svg/flutter_svg.dart';


class Splashscreen extends StatefulWidget {
  const new({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {
  void initState()
  {
    super.initState();
    navigateto(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SvgPicture.asset('assets/images/splash.svg'),
      ),
    );
  }
}

void navigateto(BuildContext context)
{
  Timer(Duration(seconds: 3),()=> Navigator.pushReplacement(context,MaterialPageRoute(builder:(context)=>Onboardingscreen() )));
}
