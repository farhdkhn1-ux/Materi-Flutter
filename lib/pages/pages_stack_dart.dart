

import  'package:flutter/material.dart';

class PagesStackDart extends StatelessWidget {
  const PagesStackDart({super.key});

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amber,
        title: Text(" page stack"),
      ),
      body: Stack(
        children: [
          Container(
            width: double.infinity,
            height: 200,
            color: Colors.red,
          ),

          Container(
            width: 150,
            height: 200,
            color: Colors.green,
          ),

          Container(
            width: 150,
            height: 100,
            color: Colors.yellow,
          ),

          Container(
            width: 150,
            height: 100,
            color: Colors.blue,
          ),
          Container(
            width: 150,
            height: 100,
            color: Colors.black,
          ),

        ],
      ),
    );
  }
}