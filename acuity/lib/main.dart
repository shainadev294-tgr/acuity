import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const new({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home:Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.blue,
            title: const Text("ACUITY LOGO HERE"),
          ),
          body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                spacing: 300.0,
                children: const [
                  Text("PLANT ANIMATION"),
                  Text("WORE GLASSES"),
              ],
            ),
        ),
        bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          selectedItemColor: Colors.blue,
          unselectedItemColor: Colors.grey,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: "Home",
              ),
            BottomNavigationBarItem(
              icon: Icon(Icons.check_box),
              label: "Check-In",
              ),
          BottomNavigationBarItem(
            icon: Icon(Icons.track_changes),
            label: "Exercise",
            ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shop),
            label: "Order",
            ),
          ]
        ),
      ),
    );
  }
}