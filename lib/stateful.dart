import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// stateless
// material app

// Screen wont change
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // MaterialApp = theme de toda la app
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
          brightness: Brightness.dark,
        ),
      ),
      home: MyHomePage(),
      // Scaffold = skeleton of entire app
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePage();
}

class _MyHomePage extends State<MyHomePage> {
  // variables
  int currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    // variables
    return Scaffold(
      appBar: AppBar(
        // titulo del navbar
        title: Text('Flutter Mappasa'),
        // propiedad que centra el titulo
        centerTitle: true,
      ),
      body: currentIndex == 0
          ? Center(child: Text('1'))
          : Center(child: Text('2')),
      bottomNavigationBar: NavigationBar(
        destinations: [
          NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.person), label: 'Profile'),
        ],
        // utilizamos la variable currentindex aca
        selectedIndex: currentIndex,
        onDestinationSelected: (int value) {
          // redefinimos currentindex con el value mediante el setState
          setState(() {
            currentIndex = value;
          });
        },
      ),
    );
  }
}
