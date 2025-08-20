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
      // Scaffold = skeleton of entire app
      home: Scaffold(
        appBar: AppBar(
          // titulo del navbar
          title: Text('Flutter Mapp'),
          // propiedad que centra el titulo
          centerTitle: true,
        ),
        bottomNavigationBar: NavigationBar(
          destinations: [
            NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
            NavigationDestination(icon: Icon(Icons.person), label: 'Profile'),
          ],
          selectedIndex: 1,
          onDestinationSelected: (int value) {
            // ignore: avoid_print
            print(value);
            // ignore: avoid_print
          },
        ),
        floatingActionButton: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            FloatingActionButton(
              onPressed: () {
                // ignore: avoid_print
                print('presionado');
              },
              child: Icon(Icons.add),
            ),
            SizedBox(height: 10),
            FloatingActionButton(
              onPressed: () {
                // ignore: avoid_print
                print('presionado');
              },
              child: Icon(Icons.add),
            ),
          ],
        ),
        drawer: Drawer(
          child: Column(
            children: [
              DrawerHeader(child: Text('My comas')),
              ListTile(title: Text('logout')),
            ],
          ),
        ),
      ),
    );
  }
}
