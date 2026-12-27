import 'package:flutter/material.dart';
import "Home.dart";
import "Exercise.dart";
import "CheckIn.dart";
import "Order.dart";

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const new({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int myIndex = 0;
  List<Widget> widgetList = const [
    Home(),
    Exercise(),
    CheckIn(),
    Order(),
  ];
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home:Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.blue,
            title: const Text("ACUITY LOGO HERE"),
          ),
          body: Center(
              child: widgetList[myIndex],
        ),
        bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          selectedItemColor: Colors.blue,
          unselectedItemColor: Colors.grey,
          onTap: (index) {
             setState(() {
               
              myIndex = index;
             });
          },
          currentIndex: myIndex,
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