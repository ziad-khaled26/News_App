import 'package:flutter/material.dart';
import 'package:news_application/features/home/home.dart';
import 'package:news_application/features/splash/splash.dart';

abstract class RoutesManager{
  static const String splash="/splash";
  static const String home="/home";

  static  Map<String,WidgetBuilder> routes={
    splash:(conte)=>Splash(),
    home:(context)=>Home(),
  };
}