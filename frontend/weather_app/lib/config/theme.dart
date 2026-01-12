// Ku dar xirmooyinka loo baahan yahay (Import necessary packages)
import 'package:flutter/material.dart'; // Xirmooyinka Flutter UI (Flutter UI widgets)

// AppTheme waxa ay ka kooban tahay mawduucyada app-ka (AppTheme contains the app's themes)
class AppTheme {
  // Mawduuca mugdiga ah (Dark theme)
  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark, // Iftiin mugdi ah (Dark brightness)
    useMaterial3: true, // Isticmaal Material 3 (Use Material 3)
    primaryColor: Colors.amberAccent, // Midabka ugu muhiimsan (Primary color)
    scaffoldBackgroundColor: const Color(0xFF1A1A2E), // Midabka background-ka scaffold-ka (Scaffold background color)
    colorScheme: ColorScheme.dark(
      primary: Colors.blue.shade300, // Midabka ugu muhiimsan (Primary color)
      secondary: Colors.purple.shade300, // Midabka labaad (Secondary color)
      surface: const Color(0xFF16213E), // Midabka surface-ka (Surface color)
    ),
  );

  // Mawduuca iftiin leh (Light theme)
  static ThemeData lightTheme = ThemeData(
    brightness: Brightness.light, // Iftiin cad (Light brightness)
    useMaterial3: true, // Isticmaal Material 3 (Use Material 3)
    primaryColor: Colors.blue.shade700, // Midabka ugu muhiimsan (Primary color)
    scaffoldBackgroundColor: const Color(0xFFF5F7FA), // Midabka background-ka scaffold-ka (Scaffold background color)
    colorScheme: ColorScheme.light(
      primary: Colors.blue.shade700, // Midabka ugu muhiimsan (Primary color)
      secondary: Colors.purple.shade700, // Midabka labaad (Secondary color)
      surface: Colors.white, // Midabka surface-ka (Surface color)
    ),
  );
}
