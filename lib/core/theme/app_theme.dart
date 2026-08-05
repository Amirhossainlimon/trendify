import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';



class AppTheme {


  static ThemeData lightTheme = ThemeData(

    useMaterial3:true,

    scaffoldBackgroundColor:
    Colors.white,


    textTheme:
    GoogleFonts.poppinsTextTheme(),


    colorScheme:
    ColorScheme.fromSeed(

      seedColor:
      Colors.black,

    ),


  );



  static ThemeData darkTheme = ThemeData(


    useMaterial3:true,


    scaffoldBackgroundColor:
    Colors.black,


    brightness:
    Brightness.dark,


    textTheme:
    GoogleFonts.poppinsTextTheme(

      ThemeData.dark()
          .textTheme,

    ),


    colorScheme:
    ColorScheme.fromSeed(

      seedColor:
      Colors.white,

      brightness:
      Brightness.dark,

    ),


  );



}
