import 'package:flutter/material.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  TextEditingController controller = TextEditingController();
  // nulable boolean
  bool? isChecked = false;
  bool isSwitched = false;
  double sliderValue = 0.0;
  //establecemos e1 como key por default
  String? menuItem = "e1";

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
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
            TextField(
              controller: controller,
              decoration: InputDecoration(border: OutlineInputBorder()),
              onEditingComplete: () => setState(() {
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
                  print("data");
                });
              },
            ),
            GestureDetector(
              onTap: () {
                print("image selected");
              },
              child: Image.asset("assets/images/1.jpg", height: 499),
            ),
            InkWell(
              splashColor: Colors.black,
              onTap: () {
                print("image selected");
              },
              child: Container(
                height: 50,
                width: double.infinity,
                color: Colors.white12,
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
                foregroundColor: Colors.white,
              ),
              onPressed: () {},
              child: Text("CLICK ME"),
            ),
            ElevatedButton(onPressed: () {}, child: Text("CLICK ME")),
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
    );
  }
}
