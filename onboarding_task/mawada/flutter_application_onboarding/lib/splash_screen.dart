import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'dart:async';

import 'onbording_sc.dart';

class SplashScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    navigate(context);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:Center(
        child:SvgPicture.asset('assets/images/Section.svg')
      )
    );
  }
}
  void navigate(BuildContext context){
    Timer(
      Duration(seconds: 4),
       ()=>Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>onbording_sc()))
    );
  } 
