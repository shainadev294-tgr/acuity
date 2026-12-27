import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
      )
    );
  }
}