import 'package:flutter/material.dart';
import "Home.dart";
import "History.dart";
import "CheckIn.dart";
import "Play.dart";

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
    History(),
    CheckIn(),
    Play(),
  ];
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home:Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.blue.shade200,
            title: const Text("Acuity", style: TextStyle(fontFamily: "Times", letterSpacing: 0.0),),
            leading: Icon(Icons.logo_dev, size: 40.0,),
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
              icon: Icon(Icons.trending_up),
              label: "History",
              ),
          BottomNavigationBarItem(
            icon: Icon(Icons.check_box),
            label: "Check-In",
            ),
          BottomNavigationBarItem(
            icon: Icon(Icons.play_circle_fill),
            label: "Play",
            ),
          ]
        ),
      ),
    );
  }
}