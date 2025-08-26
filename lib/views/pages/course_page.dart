import 'package:airsoft/views/data/classes/activity_class.dart';
import 'package:flutter/material.dart';
import '../widgets/hero_widget.dart';
import 'dart:convert' as convert;
import 'package:http/http.dart' as http;

class CoursePage extends StatefulWidget {
  const CoursePage({super.key});

  @override
  State<CoursePage> createState() => _CoursePageState();
}

class _CoursePageState extends State<CoursePage> {
  @override
  void initState() {
    getData();
    super.initState();
  }

  // cambiamos el void por Future ya que lo utilizamos en FutureBuilder
  Future getData() async {
    var url = Uri.https('bored-api.appbrewery.com', '/random');
    var response = await http.get(url);
    if (response.statusCode == 200) {
      // utilizamos el return directo para que flutter reconozca la data
      return Activity.fromJson(
        convert.jsonDecode(response.body) as Map<String, dynamic>,
      );
    } else {
      throw Exception('Failed to load album');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: FutureBuilder(
        // llamamos a la funcion que trae la data
        future: getData(),
        // tipamos el snapshot
        builder: (context, AsyncSnapshot snapshot) {
          // definimos la variable widget para evitar multiples return
          Widget widget;
          // si la conexion esta en waiting mostramos un progress
          if (snapshot.connectionState == ConnectionState.waiting) {
            // remplazo de return por widget
            widget = CircularProgressIndicator();
          }
          // si snapshot tiene data la renderizamos
          if (snapshot.hasData) {
            // definimos la variable activity para poder renderizar data
            Activity activity = snapshot.data;
            // remplazo de return por widget
            widget = SizedBox(
              width: double.infinity,
              child: Center(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Column(
                      // utilizamos info dinamica
                      children: [HeroWidget(title: activity.activity)],
                    ),
                  ),
                ),
              ),
            );
          } else {
            // remplazo de return por widget
            widget = Center(child: Text("no data available error"));
          }
          // return unico
          return widget;
        },
      ),
    );
  }
}
