import 'package:flutter/material.dart';
import '../data/notifiers.dart';
import 'welcome_page.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          CircleAvatar(
            radius: 50.0,
            backgroundImage: AssetImage('assets/images/applogo.png'),
          ),
          ListTile(
            title: Text("Logout"),
            onTap: () {
              // lo seteamos a 0 para que nos envie a profile directamente
              selectedPageNotifier.value = 0;
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return WelcomePage();
                  },
                ),
              );
            },
          ),
          Center(child: Text(title)),
        ],
      ),
    );
  }
}
