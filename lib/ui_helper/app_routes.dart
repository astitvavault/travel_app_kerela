import 'package:flutter/material.dart';
import 'package:travel_app_kerela/Screens/home_screen.dart';
import 'package:travel_app_kerela/Screens/login_screen.dart';
import 'package:travel_app_kerela/Screens/otp_entering.dart';
import 'package:travel_app_kerela/Screens/splash_screen.dart';

class AppRoutes {

  static const String splashPage = '/splash';
  static const String homePage = '/home';
  static const String introPage = '/intro';
  static const String otpPage = '/otpenter';


  static Map<String, Widget Function(BuildContext)> getRoutes() => {
    splashPage: (context) => const SplashScreen(),
    homePage: (context) => const HomeScreen(),
    introPage: (context) => const LoginScreen(),
    otpPage: (context) => const OtpEnteringScreen(),
  };
}