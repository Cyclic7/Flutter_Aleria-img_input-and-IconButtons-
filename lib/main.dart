import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Activity using buttons, icons, and image',
      theme: ThemeData(primarySwatch: Colors.cyan),
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blue,
          title: Text(
            'Icon/Button',
            style: TextStyle(fontSize: 24),
          ),
          actions: [
            IconButton(
              icon: Icon(Icons.search),
              onPressed: () {},
              tooltip: 'Search',
            )
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Displaying Image/s - make sure 'assets/face.jpg' is added in pubspec.yaml
              Image.asset("assets/face.jpg"),

              SizedBox(height: 24), // spacing

              ElevatedButton.icon(
                onPressed: () {},
                icon: Icon(Icons.edit),
                label: Text('Edit Item'),
              ),
              SizedBox(height: 12), // spacing
              ElevatedButton.icon(
                onPressed: () {},
                icon: Icon(Icons.delete),
                label: Text('Delete Item'),
              ),
            ],
          ),
        ),
        bottomNavigationBar: BottomAppBar(
          color: Colors.teal,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.settings, color: Colors.white),
                  tooltip: 'Settings',
                ),
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.home, color: Colors.white),
                  tooltip: 'Home',
                ),
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.person, color: Colors.white),
                  tooltip: 'Profile',
                ),
                // A proper image from network
                Image.network(
                  'https://i.redd.it/mmxwwrspv7r71.jpg',

                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
