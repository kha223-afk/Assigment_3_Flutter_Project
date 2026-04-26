import 'package:flutter/material.dart';

class image_page extends StatefulWidget{
  const image_page({super.key});

  @override
  State<image_page> createState() => _image_pageState();
}

class _image_pageState extends State<image_page> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Center(

          child: Text("Converter",
            style: TextStyle(
                color: Colors.deepOrangeAccent,
                fontWeight: FontWeight.bold,
                fontSize: 40

            ),),
        ),
      ),
      body: Container(
        height: double.infinity,
        width: double.infinity,

        child: Image.asset(
          "assets/images/Converter.jpg",

        ),
      ),

    );
  }
}