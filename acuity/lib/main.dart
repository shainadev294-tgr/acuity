import 'package:flutter/material.dart';

import "Home.dart";
import "History.dart";
import "CheckIn.dart";
import "Play.dart";
import "ReadingLight.dart";

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: MainShell());
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int myIndex = 0;

  final List<Widget> widgetList = const [Home(), History(), CheckIn(), Play()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: GestureDetector(
          onVerticalDragEnd: (details) {
            if ((details.primaryVelocity ?? 0) > 300) {
              showReadingLight(context);
            }
          },
          child: AppBar(
            backgroundColor: Colors.blue.shade200,
            title: const Text(
              "Acuity",
              style: TextStyle(fontFamily: "Times", letterSpacing: 0.0),
            ),
            leading: Icon(Icons.logo_dev, size: 40.0),
            actions: [
              IconButton(
                icon: const Icon(Icons.wb_sunny_outlined),
                tooltip: "Reading Light",
                onPressed: () => showReadingLight(context),
              ),
            ],
          ),
        ),
      ),
      body: Center(child: widgetList[myIndex]),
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
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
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
        ],
      ),
    );
  }
}
