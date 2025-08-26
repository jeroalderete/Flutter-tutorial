import 'package:flutter/material.dart';

import '../widget_tree.dart';
import '../widgets/hero_widget.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key, required this.title});

  final String title;

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  TextEditingController controllerEmail = TextEditingController();
  TextEditingController controllerPassword = TextEditingController();

  // Esto sirve para confirmar si pusiste bien la informacion en el login page, si es correcto logea
  String confirmedEmail = "123";
  String confirmedPassword = "456";

  @override
  void initState() {
    print('init state');
    super.initState();
  }

  @override
  void dispose() {
    controllerEmail.dispose();
    controllerPassword.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double widthScreen = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: LayoutBuilder(
              builder: (context, BoxConstraints constraints) {
                return FractionallySizedBox(
                  // si la pantalla es mas grande que 500px que ocupe el 50% del contenedor padre sino el 100%
                  // widthFactor: constraints.maxWidth > 500 ? 0.5 : 1.0,
                  widthFactor: widthScreen > 500 ? 0.5 : 1.0,
                  child: Column(
                    children: [
                      HeroWidget(title: "Login"),
                      SizedBox(height: 20.0),
                      TextField(
                        controller: controllerEmail,
                        decoration: InputDecoration(
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15.0),
                          ),
                          // es un placeholder
                          hintText: 'Email',
                        ),
                        onEditingComplete: () => setState(() {
                          // ignore: avoid_print
                          print("asdasda");
                        }),
                      ),
                      SizedBox(height: 10.0),
                      TextField(
                        controller: controllerPassword,
                        decoration: InputDecoration(
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15.0),
                          ),
                          // es un placeholder
                          hintText: 'Password',
                        ),
                        onEditingComplete: () => setState(() {
                          // ignore: avoid_print
                          print("asdasda");
                        }),
                      ),
                      SizedBox(height: 20.0),
                      FilledButton(
                        onPressed: () {
                          onLoginPressed();
                        },
                        style: ElevatedButton.styleFrom(
                          minimumSize: Size(double.infinity, 50.0),
                        ),
                        child: Text("Login"),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  // fuera del build creamos una funcion para el login utilizando las validaciones
  void onLoginPressed() {
    if (confirmedEmail == controllerEmail.text &&
        confirmedPassword == controllerPassword.text) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
          builder: (context) {
            return WidgetTree();
          },
        ),
        (route) => false,
      );
    }
  }
}
