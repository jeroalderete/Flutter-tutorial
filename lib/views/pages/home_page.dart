import 'package:flutter/material.dart';
import '../data/constants.dart';
import '../widgets/container_widget.dart';
import '../widgets/hero_widget.dart';
import 'course_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    List<String> list = [
      Kvalue.basicLayout,
      Kvalue.cleanUi,
      Kvalue.fixBugs,
      Kvalue.basicLayout,
    ];

    return SizedBox(
      width: double.infinity,
      child: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Column(
              children: [
                SizedBox(height: 5.0),
                HeroWidget(title: "FlutterMap", nextPage: CoursePage()),
                SizedBox(height: 10.0),
                ...List.generate(4, (index) {
                  return ContainerWidget(
                    title: list.elementAt(index),
                    description: "description props",
                  );
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
