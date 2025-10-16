// Import the Flutter material design library
// This gives us access to widgets like Scaffold, AppBar, Text, etc.
import 'package:flutter/material.dart';

// The main function is the entry point of every Flutter app
// This is where the app starts running
void main() {
  // runApp() tells Flutter to display our app on the screen
  runApp(ProfileCardApp());
}

// ProfileCardApp is our main widget
// StatelessWidget means this widget doesn't change over time
class ProfileCardApp extends StatelessWidget {
  // This is the build method - it describes how to display the widget
  @override
  Widget build(BuildContext context) {
    // MaterialApp is the root of your app
    // It provides theme, navigation, and other app-level features
    return MaterialApp(
      // This removes the debug banner in the top right corner
      debugShowCheckedModeBanner: false,
      // title appears in the task manager on Android
      title: 'Profile Card',
      // theme defines the colors and styles for the whole app
      theme: ThemeData(
        primarySwatch: Colors.blue, // Main color theme
      ),
      // home is the first screen the user sees
      home: ProfileCard(),
    );
  }
}

// ProfileCard is the widget that displays our profile information
// It's also a StatelessWidget because the profile info doesn't change
class ProfileCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Scaffold provides the basic visual structure
    // It includes space for an AppBar, body, and more
    return Scaffold(
      // AppBar is the top bar of the app
      appBar: AppBar(
        title: Text('My Profile'), // Text shown in the AppBar
        centerTitle: true, // Centers the title
        backgroundColor: Colors.teal, // Background color of AppBar
      ),
      
      // body is the main content area below the AppBar
      body: Center(
        // Center widget centers its child horizontally and vertically
        child: Column(
          // Column arranges its children vertically (top to bottom)
          mainAxisAlignment: MainAxisAlignment.center, // Centers children vertically
          children: [
            // 1. PROFILE IMAGE
            // CircleAvatar creates a circular image
            CircleAvatar(
              radius: 80, // Size of the circle (80 pixels radius)
              backgroundColor: Colors.teal, // Border color
              child: CircleAvatar(
                radius: 75, // Inner circle slightly smaller for border effect
                // backgroundImage loads the image from assets
                backgroundImage: AssetImage('assets/images/profile.jpg'),
                // No default icon - just show the image
              ),
            ),
            
            // SizedBox adds spacing between widgets
            SizedBox(height: 20),
            
            // 2. NAME
            // Text widget displays text on screen
            Text(
              'Nawamwena Nazifa', // Your name
              style: TextStyle(
                fontSize: 28, // Size of the text
                fontWeight: FontWeight.bold, // Makes text bold
                color: Colors.teal[900], // Dark teal color
              ),
            ),
            
            // Small spacing
            SizedBox(height: 8),
            
            // 3. TITLE
            Text(
              'Flutter Developer', // Your title/profession
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey[700], // Gray color for subtitle
                letterSpacing: 2.0, // Space between letters
              ),
            ),
            
            // 4. DIVIDER LINE
            // Padding adds space around a widget
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 50, // 50 pixels padding on left and right
                vertical: 20, // 20 pixels padding on top and bottom
              ),
              child: Divider(
                // Divider creates a horizontal line
                thickness: 1.5, // Thickness of the line
                color: Colors.teal[200], // Light teal color
              ),
            ),
            
            // 5. CONTACT INFO - Email
            // Card creates a material design card with shadow
            Card(
              margin: EdgeInsets.symmetric(horizontal: 25, vertical: 8),
              child: ListTile(
                // ListTile is perfect for displaying icon + text
                leading: Icon(
                  Icons.email, // Email icon
                  color: Colors.teal,
                ),
                title: Text(
                  'nawamwenaphicratte192@gmail.com', // Your email
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
            
            // 6. CONTACT INFO - Phone
            Card(
              margin: EdgeInsets.symmetric(horizontal: 25, vertical: 8),
              child: ListTile(
                leading: Icon(
                  Icons.phone, // Phone icon
                  color: Colors.teal,
                ),
                title: Text(
                  '+256744112108', // Your phone number
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
            
            // 7. CONTACT INFO - Location
            Card(
              margin: EdgeInsets.symmetric(horizontal: 25, vertical: 8),
              child: ListTile(
                leading: Icon(
                  Icons.location_on, // Location pin icon
                  color: Colors.teal,
                ),
                title: Text(
                  'Kampala, Bukoto, Uganda', // Your location
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}