import 'package:flutter/material.dart';
import 'package:islamic_app/core/assets/app_assets.dart';
import 'package:animate_do/animate_do.dart';
import 'package:islamic_app/ui/home_screen/home_screen.dart';


class SplashScreen extends StatefulWidget {
  static const String routeName = "SplashScreen";
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 3)).then((_){
      Navigator.pushReplacementNamed(context, HomeScreen.routeName);
    });
  }
  @override
  Widget build(BuildContext context) {
    var mediaQuery = MediaQuery.of(context).size;
    return Scaffold(
      body: Stack(
        children: [
          Image.asset(
            AppAssets.splashBackground,
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
          ),
          Positioned(
            right: 0,
              left: 0,
              top: mediaQuery.height*0.06,
              child: ZoomIn(child: Image.asset(AppAssets.mosque01))
          ),
          Positioned(
              right: mediaQuery.width*0.03,
              top: 0,
              child: ZoomIn(child: Image.asset(AppAssets.glow))
          ),
          Positioned(
            left: 0,
            top: mediaQuery.height * 0.25,
            child: ZoomIn(child: Image.asset(AppAssets.shape07)),
          ),
          Positioned(
            right: 0,
            bottom: mediaQuery.height * 0.15,
            child: ZoomIn(child: Image.asset(AppAssets.shape04)),
          ),
          Center(child: ZoomIn(child: Image.asset(AppAssets.group36))),
          Positioned(
            right: 0,
            left: 0,
            bottom: mediaQuery.height * 0.04,
            child: ZoomIn(child:  Image.asset(AppAssets.routeLogo)),
          ),
        ],
      ),
    );
  }
}
