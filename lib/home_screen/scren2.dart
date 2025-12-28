import 'package:flutter/material.dart';
import 'package:space1/home_screen/title_widget.dart';
import '../modle/planet.dart';
import '../ui/app_routes.dart';
import '../ui/app_string.dart';
import '../ui/styles.dart';

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  PageController pageController = PageController(initialPage: 0);

  int index = 0;

  @override
  void initState() {
    super.initState();
    pageController.addListener(_listenOnPageChange);
  }

  void _listenOnPageChange() {
    if (pageController.page! % 1 == 0) {
      index = pageController.page!.toInt() % 9;
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          TitleWidget(),
          Expanded(
            child: PageView.builder(
              controller: pageController,
              itemBuilder: (context, index) => Padding(
                padding: const EdgeInsets.all(16.0),
                child: Image.asset(Planet.planets[index % 9].image),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ElevatedButton(
                  onPressed: () {
                    if (pageController.page!.toInt() == 0) {
                      return;
                    }
                    pageController.animateToPage(
                      pageController.page!.toInt() - 1,
                      duration: Duration(milliseconds: 300),
                      curve: Curves.easeInSine,
                    );
                  },
                  style: ElevatedButton.styleFrom(shape: CircleBorder()),
                  child: Icon(Icons.arrow_back),
                ),
                Text(Planet.planets[index].name, style: AppStyles.white24bold),
                ElevatedButton(
                  onPressed: () {
                    pageController.animateToPage(
                      pageController.page!.toInt() + 1,
                      duration: Duration(milliseconds: 300),
                      curve: Curves.easeInSine,
                    );
                  },
                  style: ElevatedButton.styleFrom(shape: CircleBorder()),
                  child: Icon(Icons.arrow_forward),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, AppRoutes.planetDetailsRoute,arguments:Planet.planets[index]);
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "${AppString.explore}${Planet.planets[index].name}",
                    style: AppStyles.white20semiBold,
                  ),
                  Icon(Icons.arrow_forward),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
