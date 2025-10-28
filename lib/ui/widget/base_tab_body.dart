import 'package:flutter/material.dart';
import 'package:islamic_app/core/assets/app_assets.dart';

class BaseTabBody extends StatelessWidget {
  final Widget child;
  const BaseTabBody({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(AppAssets.imageHeader),
            ],
          ),
          Expanded(child: child)
        ],
        
      ),
    );
  }
}
