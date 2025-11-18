import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:news_application/core/colors_manager.dart';

class ThemeManager{

  static ThemeData light=ThemeData(

  );
  static ThemeData dark=ThemeData(
    scaffoldBackgroundColor: ColorsManager.black,
    appBarTheme: AppBarTheme(
      backgroundColor: ColorsManager.black,
      foregroundColor: ColorsManager.white,
      centerTitle: true,
      titleTextStyle: GoogleFonts.inter(fontSize: 20.sp,fontWeight: FontWeight.w500),
    ),
    drawerTheme: DrawerThemeData(
      backgroundColor: ColorsManager.black,

    ),

    textTheme: TextTheme(
      //for text in home(categories view)
      titleMedium: GoogleFonts.inter(fontSize: 24.sp,fontWeight: FontWeight.w500,color: ColorsManager.white)
    )
  );
}