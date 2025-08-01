// Import the Flutter material package for UI components
import 'package:flutter/material.dart';
// Import the custom login page
import 'login_page.dart';

// Entry point of the Flutter application
void main() {
  runApp(const MyApp()); // Launch the app using MyApp widget
}

// Root widget of the application
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Build the MaterialApp widget
    return MaterialApp(
      debugShowCheckedModeBanner: false, // Hide the debug banner
      home: const LoginPage(), // Set the initial screen to LoginPage
    );
  }
}
