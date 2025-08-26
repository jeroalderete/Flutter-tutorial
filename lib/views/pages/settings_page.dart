import 'package:airsoft/views/pages/expanded_flexible_page.dart';
import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key, required this.title});

  final String title;

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  TextEditingController controller = TextEditingController();
  // nulable boolean
  bool? isChecked = false;
  bool isSwitched = false;
  double sliderValue = 0.0;
  //establecemos e1 como key por default
  String? menuItem = "e1";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              DropdownButton(
                value: menuItem,
                items: [
                  DropdownMenuItem(value: "e1", child: Text("Element1")),
                  DropdownMenuItem(value: "e2", child: Text("Element2")),
                  DropdownMenuItem(value: "e3", child: Text("Element3")),
                ],
                onChanged: (String? value) {
                  setState(() {
                    menuItem = value;
                  });
                },
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  foregroundColor: Colors.white,
                ),
                child: Text('Open Snackbar'),
                onPressed: () {
                  // el context toma el contexto del scaffold padre que esta arriba
                  // Llamamos al widget Snackbar
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("Snackbar"),
                      duration: Duration(seconds: 5),
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                },
              ),
              SizedBox(height: 50.0, child: VerticalDivider()),
              Divider(color: Colors.teal, thickness: 1.0, endIndent: 200.0),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  foregroundColor: Colors.white,
                ),
                child: Text('Open Dialog'),
                onPressed: () {
                  // Llamamos al la funcion showDialog
                  showDialog(
                    context: context,
                    builder: (context) {
                      // return AboutDialog();
                      return AlertDialog(
                        content: Text('Alert Content'),
                        title: Text('Alert Title'),
                        actions: [
                          FilledButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            child: Text('close'),
                          ),
                        ],
                      );
                    },
                  );
                },
              ),
              TextField(
                controller: controller,
                decoration: InputDecoration(border: OutlineInputBorder()),
                onEditingComplete: () => setState(() {
                  // ignore: avoid_print
                  print("asdasda");
                }),
              ),
              Text(controller.text),
              // bool? por que puede ser null
              Checkbox.adaptive(
                tristate: true,
                value: isChecked,
                onChanged: (bool? value) {
                  setState(() {
                    isChecked = value;
                  });
                },
              ),
              CheckboxListTile.adaptive(
                // puede tener un tree value
                tristate: true,
                // puede tener title
                title: Text("Click me"),
                value: isChecked,
                onChanged: (value) {
                  setState(() {
                    isChecked = value;
                  });
                },
              ),
              Switch(
                value: isSwitched,
                onChanged: (bool value) {
                  setState(() {
                    isSwitched = value;
                  });
                },
              ),
              SwitchListTile.adaptive(
                title: Text("Switch me"),
                value: isSwitched,
                onChanged: (value) {
                  setState(() {
                    isSwitched = value;
                  });
                },
              ),
              Slider.adaptive(
                max: 10.0,
                divisions: 10,
                value: sliderValue,
                onChanged: (double value) {
                  setState(() {
                    sliderValue = value;
                    // ignore: avoid_print
                    print("data");
                  });
                },
              ),
              GestureDetector(
                onTap: () {
                  // ignore: avoid_print
                  print("image selected");
                },
                child: Image.asset("assets/images/1.jpg", height: 499),
              ),
              InkWell(
                splashColor: Colors.black,
                onTap: () {
                  // ignore: avoid_print
                  print("image selected");
                },
                child: Container(
                  height: 50,
                  width: double.infinity,
                  color: Colors.white12,
                ),
              ),

              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return ExpandedFlexiblePage();
                      },
                    ),
                  );
                },
                child: Text("Show flexible and expanded "),
              ),
              FilledButton(
                style: FilledButton.styleFrom(backgroundColor: Colors.red),
                onPressed: () {},
                child: Text("CLICK ME"),
              ),
              TextButton(onPressed: () {}, child: Text("asd")),
              OutlinedButton(onPressed: () {}, child: Text("asd")),
              CloseButton(),
              BackButton(),
            ],
          ),
        ),
      ),
    );
  }
}
