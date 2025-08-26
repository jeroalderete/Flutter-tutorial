import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'data/constants.dart';
import 'data/notifiers.dart';
import 'pages/about_page.dart';
import 'pages/contacto_page.dart';
import 'pages/home_page.dart';
import 'pages/profile_page.dart';
import 'pages/settings_page.dart';
import 'widgets/navbar_widget.dart';

List<Widget> pages = [
  HomePage(),
  ProfilePage(title: "Title desd widget"),
  ContactoPage(title: "contactoahorasi"),
];

class WidgetTree extends StatelessWidget {
  const WidgetTree({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('App bar'),
        actions: [
          // IconButton(
          //   onPressed: () {
          //     Navigator.pushReplacement(
          //       context,
          //       MaterialPageRoute(
          //         builder: (context) {
          //           return SettingsPage();
          //         },
          //       ),
          //     );
          //   },
          //   icon: Icon(Icons.settings),
          // ),
          IconButton(
            onPressed: () async {
              final SharedPreferences prefs =
                  await SharedPreferences.getInstance();
              await prefs.setBool(
                Kconstants.themeModeKey,
                isDarkModeNotifier.value = !isDarkModeNotifier.value,
              );

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return SettingsPage(title: "Setting desde widget");
                  },
                ),
              );
            },
            icon: Icon(Icons.settings),
          ),
          IconButton(
            onPressed: () {
              isDarkModeNotifier.value = !isDarkModeNotifier.value;
            },
            icon: ValueListenableBuilder(
              valueListenable: isDarkModeNotifier,
              builder: (context, isDarkModeNotifier, child) {
                return Icon(
                  isDarkModeNotifier ? Icons.dark_mode : Icons.light_mode,
                );
              },
            ),
          ),
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return ContactoPage(title: "contacto desde tree");
                  },
                ),
              );
            },
            icon: Icon(Icons.phone),
          ),
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return AboutPage();
                  },
                ),
              );
            },
            icon: Icon(Icons.person),
          ),
        ],
      ),
      body: ValueListenableBuilder(
        // establecemos el selectedPageNotifier
        valueListenable: selectedPageNotifier,
        builder: (context, value, child) {
          // utilizamos el value del argumento del builder para dinamismo
          //retornamos el pages.elementat
          return pages.elementAt(value);
        },
      ),
      bottomNavigationBar: NavbarWidget(),
    );
  }
}
