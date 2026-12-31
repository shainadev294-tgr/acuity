import "package:camera/camera.dart";
import "package:flutter/material.dart";
import "CameraScreen.dart";
import "LightTracker.dart";
import "ClinicCard.dart";

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            spacing: 32.0,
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
                  color: Color(0xFFF6F5F0),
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
              // CHANGING LAYOUT HERE
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  spacing: 16,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      spacing: 12,
                      children: [
                        Container(
                          width: 135,
                          height: 70,
                          decoration: BoxDecoration(
                            color: Colors.grey[300],
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: Center(child: Text("LIGHT QUALITY")),
                        ),
                        Column(
                          spacing: 10,
                          children: [
                            Container(
                              width: 70,
                              height: 30,
                              decoration: BoxDecoration(
                                color: Colors.grey[300],
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: Center(child: Text("LEFT")),
                            ),
                            Container(
                              width: 70,
                              height: 30,
                              decoration: BoxDecoration(
                                color: Colors.grey[300],
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: Center(child: Text("RIGHT")),
                            ),
                          ],
                        ),
                        Container(
                          width: 75,
                          height: 75,
                          decoration: BoxDecoration(
                            color: Colors.grey[300],
                            shape: BoxShape.circle,
                          ),
                          child: LightTracker(),
                        ),
                      ],
                    ),
          
                    Divider(
                      height: 1,
                      thickness: 1,
                      color: Colors.white.withValues(alpha: 0.3),
                    ),

                    ClinicCard(                                  // Placeholder values and function
                      clinicName: "Clearview Eye Clinic", 
                      doctorAndAddress: "Dr. Maya Ellison · 24 Birch St", 
                      phone: "(555) 014-2290", 
                      nextExamDue: "18 Sep 2024", 
                      onBookTap: () {
                        debugPrint("Book tapped");
                      }, 
                      onReorderTap: () {
                        debugPrint("Reorder tapped");
                      },
                      expandedContent: const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Latest Prescription",
                            style: TextStyle(fontWeight: FontWeight.w700),
                          ),
                          SizedBox(height: 6),
                          Text("OD (Right): -2.00  |  OS (Left): -1.75"),
                        ],
                      ),
                    ),
                  ],
                )
              ),
            ],
          ),
        ),
      ),
    );
  }
}
