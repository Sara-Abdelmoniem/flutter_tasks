import 'package:material_ui/material_ui.dart';
import 'package:styled/tokens.dart';

import 'splash_screen.dart';

class StyledApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        fontFamily: "ArchivoBlack",
        scaffoldBackgroundColor: AppColors.surface,
      ),
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}