import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'views/data/constants.dart';
import 'views/data/notifiers.dart';
import 'views/pages/welcome_page.dart';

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
  void initState() {
    initThemeMode();
    super.initState();
  }

  void initThemeMode() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final bool? repeat = prefs.getBool(Kconstants.themeModeKey);
    isDarkModeNotifier.value = repeat ?? false;
  }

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
          home: WelcomePage(),
        );
      },
    );
  }
}
