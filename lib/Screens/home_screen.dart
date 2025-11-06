import 'package:flutter/material.dart';
import 'package:travel_app_kerela/ui_helper/tile_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Drawer: sliding menu
      drawer: Drawer(
        backgroundColor: Colors.black87,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            // Drawer Header
            DrawerHeader(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.teal, Colors.blueAccent],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.person, size: 40, color: Colors.teal),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Welcome User",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold),
                  ),
                  Text(
                    "+91-XXXXXXXXXX",
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                ],
              ),
            ),

            // Menu items
            ListTile(
              leading: const Icon(Icons.account_circle, color: Colors.white),
              title: const Text("Account", style: TextStyle(color: Colors.white)),
              onTap: () {
                // Navigate to Account screen
              },
            ),
            ListTile(
              leading: const Icon(Icons.settings, color: Colors.white),
              title: const Text("Settings", style: TextStyle(color: Colors.white)),
              onTap: () {
                // Navigate to Settings screen
              },
            ),
            ListTile(
              leading: const Icon(Icons.info, color: Colors.white),
              title: const Text("About", style: TextStyle(color: Colors.white)),
              onTap: () {
                // Navigate to About screen
              },
            ),
            const Divider(color: Colors.white54),
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.white),
              title: const Text("Logout", style: TextStyle(color: Colors.white)),
              onTap: () {
                // Logout logic
              },
            ),
          ],
        ),
      ),

      // AppBar with gradient
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.teal, Colors.blueAccent],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        title: const Text("NATPAC Dashboard", style: TextStyle(
          fontWeight: FontWeight.bold
        ),),
        centerTitle: true,
      ),
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        padding: EdgeInsets.all(8),
        child: Column(
          children: [

            CategoryTile(
              title: "Beach Facilities",
              imagePath: "assets/5cf339ae-502a-4c6e-8934-09ce6a445dd6.jpg",
            ),
            CategoryTile(
              title: "Mountain Hiking",
              imagePath: "assets/Munnar Hills, #Kerala.jpg",
            ),
            CategoryTile(
              title: "Kerela\'s Best Food",
              imagePath: "assets/Onam Sadhya.jpg",
            ),
            CategoryTile(
              title: "Divine Power Special",
              imagePath: "assets/Kandanar Kelan Theyyam_ A traditional ritual performance in Kerala.jpg",
            ),
            CategoryTile(
              title: "Local Bus Details",
              imagePath: "assets/download (1).jpg",
            ),
            CategoryTile(
              title: "Map Guide",
              imagePath: "assets/download (2).jpg",
            ),


          ],
        ),
      ),

    );
  }
}
