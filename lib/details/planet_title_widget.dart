import 'package:flutter/material.dart';
import '../ui/app_asset.dart';
import '../ui/app_string.dart';
import '../ui/colors.dart';
import '../ui/styles.dart';

class PlanetTitleWidget extends StatelessWidget implements PreferredSizeWidget {
  String name;
  String title;

  PlanetTitleWidget({super.key, required this.name, required this.title});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Image.asset(AppAsset.frame2, width: double.infinity, fit: BoxFit.cover),
        Positioned.fill(
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  AppColors.black.withValues(alpha: 0.6),
                  AppColors.black,
                ],
              ),
            ),
            child: SafeArea(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Stack(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(name, style: AppStyles.white24bold,textAlign: TextAlign.center,),
                        ],
                      ),
                      Positioned(child:  ElevatedButton(
                        style: ElevatedButton.styleFrom(shape: CircleBorder()),
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: Icon(Icons.arrow_back),
                      ),)
                    ],
                  ),

                  Row(children: [Text(title, style: AppStyles.white24bold)]),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Size get preferredSize => Size(double.infinity, 144);
}
