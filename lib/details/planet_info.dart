import 'package:flutter/material.dart';
import '../ui/styles.dart';

class PlanetInfo extends StatelessWidget {
  String title;
  String value;
   PlanetInfo({super.key,required this.title,required this.value });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical:8),
      child: Text("$title:$value",style: AppStyles.white16bold,),
    );
  }
}
