import 'package:flutter/material.dart';
import 'package:flutter_project/views/data/notifiers.dart';
import 'package:flutter_project/views/widget_tree.dart';

void main() {
  runApp(const MyApp());
}

// material app (stateful)
// Scaffold
// App Title
// Bottom navigation bar setState

const isDarkMode = Brightness.dark;
const isLightMode = Brightness.light;

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: isDarkModeNotifier,
      builder: (context, isDarkModeNotifier, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: Colors.teal,
              brightness: isDarkModeNotifier == true ? isDarkMode : isLightMode,
            ),
          ),
          home: WidgetTree(),
        );
      },
    );
  }
}
