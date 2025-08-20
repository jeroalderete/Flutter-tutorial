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
        leading: Icon(Icons.notification_add, color: Colors.amberAccent),
      ),

      body: Stack(
        children: [
          SizedBox(
            height: 300,
            width: double.infinity,
            child: Center(
              child: Text('asd', style: TextStyle(color: Colors.black)),
            ),
          ),
          ListTile(
            // lo que va al inicio (normalmente un ícono o avatar).
            leading: Icon(Icons.join_full),
            // tileColor → color de fondo de la tile.
            tileColor: Colors.amberAccent,
            title: Text('asdasdasda', style: TextStyle(color: Colors.black)),
            subtitle: Text('subitutlo', style: TextStyle(color: Colors.black)),
            // lo que va al final (ejemplo: otro texto, un icono).
            trailing: Text('at the end'),
            onTap: () {
              // ignore: avoid_print
              print('clicked on this section');
            }, // acción al tocar el tile.
          ),
        ],
      ),
    );
  }
}
