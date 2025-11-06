import 'package:flutter/material.dart';
import 'package:travel_app_kerela/Screens/splash_screen.dart';
import 'package:travel_app_kerela/ui_helper/app_routes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.splashPage,
      routes: AppRoutes.getRoutes(),
    );
  }
}

