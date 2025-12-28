import 'package:flutter/material.dart';
import 'planet_info.dart';
import 'planet_title_widget.dart';
import '../modle/planet.dart';
import '../ui/styles.dart';

class PlanetDetails extends StatelessWidget {
  Planet? planet;
  PlanetDetails({super.key});

  @override
  Widget build(BuildContext context) {
    planet=ModalRoute.of(context)!.settings.arguments as Planet;
    return Scaffold(
      appBar: PlanetTitleWidget(name: planet!.name,title: planet!.title,),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            Image.asset(planet!.image),
            Text("About",style: AppStyles.white24bold,),
            SizedBox(height: 8,),
            Text(planet!.about,style: AppStyles.white16light,),
            PlanetInfo(title: "Distance From Sun", value: planet!.distanceFromSun),
            PlanetInfo(title: "Length of Day", value: planet!.lengthOfDay),
            PlanetInfo(title: "Orbital Pariod", value: planet!.orbitalPariod),
            PlanetInfo(title: "Radius", value: planet!.radius),
            PlanetInfo(title: "Mass", value: planet!.mass),
            PlanetInfo(title: "Gravity", value: planet!.gravity),
            PlanetInfo(title: "Surface Area", value: planet!.surfaceArea),


          ],
        ),
      ),

    );
  }
}
