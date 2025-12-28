import 'package:flutter/material.dart';
import '../ui/app_asset.dart';
import '../ui/app_routes.dart';
import '../ui/app_string.dart';
import '../ui/colors.dart';
import '../ui/styles.dart';

class login extends StatelessWidget {

  const login({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        alignment: Alignment.centerLeft,
        children: [
          Image.asset(
            AppAsset.frame1,
            width: double.infinity,
            height: double.infinity,
            fit: BoxFit.cover,
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              AppString.exploreTheUniverse,
              style: AppStyles.white48black,
            ),
          ),
          Positioned(
            bottom: 0,
            right: 0,
            left: 0,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.red,
                  padding: EdgeInsets.all(16),
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(100),
                  )
                ),
                onPressed: () {
                  Navigator.pushReplacementNamed(context, AppRoutes.homeRoute);
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(AppString.explore, style: AppStyles.white20semiBold),
                    Icon(Icons.arrow_forward,size: 22,color: AppColors.white,),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }


}
