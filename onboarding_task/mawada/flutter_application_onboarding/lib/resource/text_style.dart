import 'package:material_ui/material_ui.dart';


class AppTextStyles{
AppTextStyles._();
static const String inter="Inter";
static const String archivo = 'Archivo Black';
static const TextStyle black_arcivo_regular= TextStyle(
  fontFamily: 'Archivo Black',
  fontWeight: FontWeight.w400,
  fontSize: 30,
  color: Color(0xFF000000)
);

static const TextStyle black_inter_regular= TextStyle(
  fontFamily: inter,
  fontWeight: FontWeight.w400,   
  fontSize: 14,
  color: Color(0xFF4A4A4A)  
);

static const TextStyle number_inter_white = TextStyle(
    fontFamily: inter,
    fontSize: 13,                  
    fontWeight: FontWeight.w700,
    color: Color(0xFFFFFFFF)
  );

  static const TextStyle button_extrabold = TextStyle(
  fontFamily: inter,
  fontSize: 13,               
  fontWeight: FontWeight.w800,
  color: Color(0xFFFFFFFF),
  letterSpacing: 1.5,           
);
static const TextStyle section_title = TextStyle(
  fontFamily: inter,
  fontSize: 11,                 
  fontWeight: FontWeight.w700,
  color: Color(0xFF000000),
  letterSpacing: 1.8,           
);
  
}