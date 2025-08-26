import 'package:flutter/material.dart';
import '../widgets/navbar_widget.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: BackButton(
          onPressed: () {
            return Navigator.pop(context);
          },
        ),
      ),
      body: Center(child: Text("About us")),
      bottomNavigationBar: NavbarWidget(),
    );
  }
}
