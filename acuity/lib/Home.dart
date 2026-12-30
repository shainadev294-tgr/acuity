import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import "CameraScreen.dart";

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          spacing: 100.0,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              spacing: 50.0,
              children: [
                FloatingActionButton(
                  foregroundColor: Colors.green,
                  backgroundColor: Colors.grey[300],
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  child: Icon(Icons.remove_red_eye, size: 30,),
                  onPressed: () async {},
                ),

                FloatingActionButton(
                  foregroundColor: Colors.green,
                  backgroundColor: Colors.grey[300],
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  child: Icon(Icons.camera_alt_outlined, size: 30,),
                  onPressed: () async {
                    final XFile? photo = await showCameraScreen(context);
                    if (photo != null) {
                      debugPrint("Saved photo at: ${photo.path}");
                      //Pass photo.path to ocr logic/model next
                    }
                  },
                ),

                FloatingActionButton(
                  foregroundColor: Colors.green,
                  backgroundColor: Colors.grey[300],
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  child: Icon(Icons.track_changes_outlined, size: 30,),
                  onPressed: () async {},
                ),
              ],
            ),

            Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                color: Colors.blueGrey,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                spacing: 40.0,
                children: [
                  Icon(Icons.eco, color: Colors.green, size: 100.0),
                  Text("__ min of daylight/lux"),
                ],
              ),
            ),

            Container(
              width: 350,
              height: 200,
              decoration: BoxDecoration(
                color: Colors.green,
                borderRadius: BorderRadius.circular(15),
              ),
              alignment: Alignment.center,
              child: Text(
                "SUMMARY",
                style: TextStyle(
                  fontSize: 50,
                  fontWeight: FontWeight(10),
                  letterSpacing: 3.0,
                  fontFamily: "Courier",
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
