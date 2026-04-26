import 'dart:convert';

import 'package:flutter/material.dart';

import 'Converter.dart';
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white70,
      appBar: AppBar(
        backgroundColor: Colors.blue,
        elevation: 4,
        title: Center(
          child: const Text(
            "Homepage",
            style: TextStyle(
              color: Colors.red,
              fontWeight: FontWeight.bold,
              fontSize: 40,

            ),
          ),
        ),
      ),

      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              padding: EdgeInsets.zero,
              margin: EdgeInsets.zero,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.indigo, Colors.blue],
                ),
              ),
              child: UserAccountsDrawerHeader(
                margin: EdgeInsets.zero,
                decoration: const BoxDecoration(
                  color: Colors.transparent,
                ),
                accountName: const Text(
                  "Md Khalikul Islam",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                accountEmail: const Text(
                  "mdkhalikulislam@gmail.com",
                  style: TextStyle(fontSize: 14),
                ),
                currentAccountPicture: const CircleAvatar(
                  radius: 35,
                  backgroundColor: Colors.white,
                  backgroundImage:
                  AssetImage("assets/images/project khalikul.png"),
                ),
              ),
            ),

            ListTile(
              leading: const Icon(Icons.home, color: Colors.indigo),
              title: const Text("Homepage"),
              onTap: () {
                Navigator.pop(context);
              },
            ),

            ListTile(
              leading: const Icon(Icons.person, color: Colors.indigo),
              title: const Text("Profile Page"),
              onTap: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),

      body: SingleChildScrollView(

        child: Column(

          children: [
            const SizedBox(height: 15),

            const Padding(
              padding: EdgeInsets.all(12),
              child: Text(
                "Hello 63C",
                style: TextStyle(
                  color: Colors.indigo,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            Text(
              "Welcome to the homepage",
              style: TextStyle(
                  color: Colors.purple,
                  fontSize: 16,
                  fontWeight: FontWeight.bold

                // color: Colors.grey[700],
              ),
            ),

            const SizedBox(height: 20),

            Row(
              children: [
                Container(
                  height: 160,
                  width: 260,
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  child: Card(
                    color: Colors.deepOrange,
                    elevation: 8,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Padding(
                      padding: EdgeInsets.all(20),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Name: Md Khalikul Islam",
                            style: TextStyle(

                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: 10),
                          Text(
                            "ID: 0182410012101131",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,                              color: Colors.black87,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Flexible(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      height: 160,
                      width: 260,
                      //padding: const EdgeInsets.all(20),
                      // margin: const EdgeInsets.all(20),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Colors.indigo, Colors.blue],
                        ),
                        borderRadius: BorderRadius.circular(25),
                        // boxShadow: const [
                        //   BoxShadow(
                        //     color: Colors.black26,
                        //     blurRadius: 10,
                        //     offset: Offset(0, 5),
                        //   ),
                        // ],


                      ),
                      child: Image.asset(
                        height: double.infinity,
                          width: double.infinity,
                          "assets/images/project khalikul.png"

                      ),
                    ),
                  ),
                ),
              ],
            ),


          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        elevation: 6,
        onPressed: () {
          Navigator.push(context,
              MaterialPageRoute(builder: (context) => image_page()));

        },
        child: const Icon(Icons.add),
      ),
    );
  }
}