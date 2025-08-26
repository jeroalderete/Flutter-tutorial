import 'package:flutter/material.dart';

class ExpandedFlexiblePage extends StatelessWidget {
  const ExpandedFlexiblePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("expandible test")),

      // body: Column(
      //   children: [
      //     Expanded(child: Container(color: Colors.teal)),
      //     Expanded(flex: 2, child: Container(color: Colors.orange)),
      //   ],
      // ),
      body: Column(
        children: [
          Row(
            children: [
              // Expanded(child: Container(color: Colors.teal, height: 20.0)),
              Expanded(
                flex: 2,
                child: Container(color: Colors.teal, height: 20.0),
              ),
              Flexible(
                child: Container(
                  color: Colors.orange,
                  height: 20.0,
                  child: Text('helloasdasdasda'),
                ),
              ),
            ],
          ),
          Divider(),
          Row(
            children: [
              // Expanded(child: Container(color: Colors.teal, height: 20.0)),
              Flexible(
                flex: 4,
                child: Container(
                  color: Colors.orange,
                  height: 20.0,
                  child: Text('helloasdasd'),
                ),
              ),
              Expanded(
                flex: 2,
                child: Container(color: Colors.teal, height: 20.0),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
