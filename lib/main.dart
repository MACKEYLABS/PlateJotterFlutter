import 'package:flutter/material.dart';
import 'screens/login_page.dart'; // Import the new login page file

void main() {
  runApp(const PlateJotterApp());
}

class PlateJotterApp extends StatelessWidget {
  const PlateJotterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Plate Jotter',
      theme: ThemeData(
        primarySwatch: Colors.purple,
        scaffoldBackgroundColor: Colors.grey[200], // A light grey background
        fontFamily: 'Inter', // Make sure to add the Inter font to your project
      ),
      // Set the LoginPage as the starting screen of the app
      home: const LoginPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}
