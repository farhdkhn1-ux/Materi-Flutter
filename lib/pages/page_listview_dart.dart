import 'package:flutter/material.dart';

class PageListviewDart extends StatelessWidget {
  const PageListviewDart({super.key});

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amber,
        title: Text(" page list view"),
      ),
      body: ListView(
        children: [
          Container(

            height: 100,
            color: Colors.red,
          ),
          SizedBox(height: 10,),
          Container(

            height: 100,
            color: Colors.green,
          ),
          SizedBox(height: 10,),
          Container(

            height: 100,
            color: Colors.yellow,
          ),
          SizedBox(height: 10,),
          Container(

            height: 100,
            color: Colors.blue,
          ),
          Container(

            height: 100,
            color: Colors.black,
          ),

        ],
      ),


    );
  }   }

