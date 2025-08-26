import 'package:flutter/material.dart';
import '../widgets/navbar_widget.dart';

class ContactoPage extends StatelessWidget {
  const ContactoPage({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        automaticallyImplyLeading: false,
        leading: BackButton(
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [Center(child: Text('Contacto page'))],
      ),
      bottomNavigationBar: NavbarWidget(),
    );
  }
}
