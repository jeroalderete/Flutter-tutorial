import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.dark,
        ),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Container(
          color: Colors.blue,
          height: double.infinity,
          // width: double.infinity,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            // mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                // double.infinty le dice toma toda la altura possible que puedas
                // double.infinty le dice toma todo el ancho possible que pueda
                height: 100.0,
                width: 100.0,
                decoration: BoxDecoration(
                  // Decoration : como se va a ver por dentro el contenedor y BoxDecoration es la “decoración” visual de un contenedor (Container)
                  borderRadius: BorderRadius.circular(25.0),
                  color: Colors.red,
                ),
              ),
              Container(
                // double.infinty le dice toma toda la altura possible que puedas
                // double.infinty le dice toma todo el ancho possible que pueda
                height: 100.0,
                width: 100.0,
                // espacio afuera del widget, entre él y otros widgets.
                decoration: BoxDecoration(
                  // Decoration : como se va a ver por dentro el contenedor y BoxDecoration es la “decoración” visual de un contenedor (Container)
                  borderRadius: BorderRadius.circular(25.0),
                  color: Colors.red,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
