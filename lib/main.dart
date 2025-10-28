import 'package:flutter/material.dart';
import 'package:islamic_app/ui/home_screen/home_screen.dart';
import 'package:islamic_app/ui/splash/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        SplashScreen.routeName:(context) => SplashScreen(),
        HomeScreen.routeName:(context) => HomeScreen(),
      } ,
      initialRoute: SplashScreen.routeName,
    );
  }
}