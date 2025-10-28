
import 'package:flutter/material.dart';
import 'package:islamic_app/core/assets/app_assets.dart';
import 'package:islamic_app/ui/widget/base_tab_body.dart';

class SebhaTab extends StatefulWidget {
  const SebhaTab({super.key});

  @override
  State<SebhaTab> createState() => _SebhaTabState();
}

class _SebhaTabState extends State<SebhaTab> {
  double angle = 0;
  int count = 33;
  int numberOfZekr = 0;
  List<String> Azkar = [
    "سُبْحـانَ اللهِ",
    "الحَمدُ لله",
    "لَا إلَه إلّا اللهُ",
    "اللَّهُ أَكْبَرُ",
    "سُبْحـانَ اللهِ وَبِحَمْـدِهِ",
    "سُبْحَانَ اللَّهِ الْعَظِيمِ",
    "أسْتَغْفِرُ اللهَ وَأتُوبُ إلَيْهِ"
  ];
  double setAngle() {
    setState(() {
      angle += 40;
      count--;
      for(int i = 0 ; i < Azkar.length ; i++){
        if(count != 0){
          Azkar[numberOfZekr];
        }else{
          angle =0;
          count =33;
          numberOfZekr++;
          Azkar[numberOfZekr];
        }
      }
    });
    return angle;
  }



  @override
  Widget build(BuildContext context) {
    return BaseTabBody(
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "سَبِّحِ ٱسۡمَ رَبِّكَ ٱلۡأَعۡلَى",
                style: TextStyle(fontSize: 30, color: Colors.white),
              ),
            ],
          ),
          Stack(
            alignment: Alignment.topCenter,
            children: [
              Column(
                children: [
                  Transform.translate(
                    offset: const Offset(-3, 10),
                    child: Image.asset(AppAssets.sebhaStart),
                  ),
                  InkWell(
                    splashColor: Colors.transparent,
                    highlightColor: Colors.transparent,
                    onTap: setAngle,
                    child: Transform.rotate(
                      angle: angle,
                      child: Image.asset(AppAssets.sebhaBody),
                    ),
                  ),
                ],
              ),


              Positioned(
                top: MediaQuery.of(context).size.width * .5,
                child: Center(
                  child: Text(
                    "${Azkar[numberOfZekr]}",
                    style: const TextStyle(fontSize: 30, color: Colors.white),
                  ),
                ),
              ),
              Positioned(
                left: MediaQuery.of(context).size.width * .4,
                top: MediaQuery.of(context).size.width * .7,
                child: Text(
                  "$count",
                  style: const TextStyle(fontSize: 30, color: Colors.white),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
