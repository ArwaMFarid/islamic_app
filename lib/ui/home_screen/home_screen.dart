import 'package:flutter/material.dart';
import 'package:islamic_app/core/assets/app_assets.dart';
import 'package:islamic_app/core/color/static_color.dart';
import 'package:islamic_app/ui/tabs/hadeth_tab/hadeth_tab.dart';
import 'package:islamic_app/ui/tabs/quran_tab/quran_tab.dart';
import 'package:islamic_app/ui/tabs/radio_tab/radio_tab.dart';
import 'package:islamic_app/ui/tabs/sebha_tab/sebha_tab.dart';
import 'package:islamic_app/ui/tabs/time_tab/time_tab.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName = "HomeScreen";
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;

  List<Widget> tabs = [
    QuranTab(),
    HadethTab(),
    SebhaTab(),
    RadioTab(),
    TimeTab()
  ];

  List<String> backGround =[
    AppAssets.quarnBG,
    AppAssets.hadethBG,
    AppAssets.sebhaBG,
    AppAssets.radioBG,
    AppAssets.moreBG
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image:  DecorationImage(image: AssetImage(backGround[selectedIndex]),
            fit:  BoxFit.cover
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: [
            StaticColor.black,
            StaticColor.black.withAlpha(70),
          ],
              begin: Alignment.bottomCenter,
              end: Alignment.topCenter
          ),
        ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: tabs[selectedIndex],
        bottomNavigationBar: SizedBox(
          height: 120,
          child: BottomNavigationBar(
            type: BottomNavigationBarType.fixed,
            backgroundColor: StaticColor.gold,
            unselectedItemColor: StaticColor.black,
            selectedItemColor: StaticColor.white,
            showSelectedLabels: true,
            showUnselectedLabels: false,
            currentIndex: selectedIndex,
            onTap: (newIndex) {
              selectedIndex = newIndex;
              setState(() {});
            },
            items: [
              BottomNavigationBarItem(
                icon: CustomBottomNavigationBarIcon(imagePath: AppAssets.icQuran, isSelected: selectedIndex==0),
                label: "Quran",
              ),
              BottomNavigationBarItem(
                icon: CustomBottomNavigationBarIcon(imagePath: AppAssets.icHadeth, isSelected: selectedIndex==1),
                label: "Hadeth",
              ),
              BottomNavigationBarItem(
                icon: CustomBottomNavigationBarIcon(imagePath: AppAssets.icSebha, isSelected: selectedIndex==2),
                label: "Sebha",
              ),
              BottomNavigationBarItem(
                icon: CustomBottomNavigationBarIcon(imagePath: AppAssets.icRadio, isSelected: selectedIndex==3),
                label: "Radio",
              ),
              BottomNavigationBarItem(
                icon: CustomBottomNavigationBarIcon(imagePath: AppAssets.icTime, isSelected: selectedIndex==4),
                label: "Time",
              ),
            ],
          ),
        ),
      ),
    ),
    );
  }
}

class CustomBottomNavigationBarIcon extends StatelessWidget{
  final String imagePath;
  final bool isSelected;
  const CustomBottomNavigationBarIcon({super.key, required this.imagePath, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
        duration:Duration(milliseconds: 300),
      transitionBuilder: (child, animation) => ScaleTransition(scale: animation,child: child,),
      child: isSelected?
      Container(
          padding: EdgeInsets.symmetric(vertical: 8,horizontal: 16),
          decoration: BoxDecoration(
            color: StaticColor.black.withAlpha(50),
            borderRadius: BorderRadius.circular(100),
          ),
          child: ImageIcon(AssetImage(imagePath))
      ): ImageIcon(AssetImage(imagePath)),
    ) ;
  }
  
}