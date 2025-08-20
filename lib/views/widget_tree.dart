import 'package:flutter/material.dart';
import 'package:flutter_project/views/data/notifiers.dart';
import 'package:flutter_project/views/pages/contacto_page.dart';
import 'package:flutter_project/views/pages/home_page.dart';
import 'package:flutter_project/views/pages/profile_page.dart';
import 'package:flutter_project/views/widgets/navbar_widget.dart';

List<Widget> pages = [HomePage(), ProfilePage(), ContactoPage()];

class WidgetTree extends StatelessWidget {
  const WidgetTree({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('App bar'),
        actions: [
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
