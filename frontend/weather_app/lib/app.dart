/**
 * Main App Widget / Gabdhaha Ugu Weyn App-ka
 * Kani waa widget-ka ugu weyn app-ka - wuxuu dejiyaa qaabka iyo bogga ugu horreeya
 * This is the main app widget - it configures the theme and initial screen
 */

import 'package:flutter/material.dart';  // Soo deji Flutter Material widgets / Import Flutter Material widgets
import 'package:weather_app/screens/dashboard/dashboard_page.dart';  // Soo deji bogga madasha / Import dashboard page
import 'config/theme.dart';  // Soo deji qaabka qurxinta / Import theme configuration
import 'package:shared_preferences/shared_preferences.dart';  // Si loo kaydiyo xogta qaabka / To save theme preference

/// Weather App Class / Kelaska App-ka Cimilada
/// Kani waa kelaska ugu weyn app-ka / This is the main app class
class WeatherApp extends StatefulWidget {
  const WeatherApp({super.key});

  @override
  State<WeatherApp> createState() => _WeatherAppState();
}

class _WeatherAppState extends State<WeatherApp> {
  // Qaabka hadda la isticmaalayo (Current theme mode)
  ThemeMode _themeMode = ThemeMode.dark; // Asal ahaan mugdi (Default dark)

  @override
  void initState() {
    super.initState();
    _loadThemePreference(); // Soo kici qaabka la kaydiyay (Load saved theme preference)
  }

  // Soo kici qaabka la kaydiyay (Load saved theme preference)
  Future<void> _loadThemePreference() async {
    final prefs = await SharedPreferences.getInstance();
    final isDarkMode = prefs.getBool('isDarkMode') ?? true; // Asal ahaan mugdi (Default dark)
    setState(() {
      _themeMode = isDarkMode ? ThemeMode.dark : ThemeMode.light; // Go'aami qaabka (Set theme mode)
    });
  }

  // Beddel qaabka (Change theme)
  void _toggleTheme(bool isDark) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isDarkMode', isDark); // Kaydi qaabka (Save theme preference)
    setState(() {
      _themeMode = isDark ? ThemeMode.dark : ThemeMode.light; // Cusbooneysii qaabka (Update theme mode)
    });
  }

  // Soo celi qaabka hadda la isticmaalayo (Get current theme mode)
  ThemeMode get themeMode => _themeMode;

  /// Build Method / Habka Dhisidda
  /// Kani waa method-ka uu Flutter-ku u dhisayo UI-ga / This is the method Flutter uses to build the UI
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,  // Ha muujin calaamada debug-ka / Don't show debug banner
      theme: AppTheme.lightTheme,  // Qaabka iftiin leh (Light theme)
      darkTheme: AppTheme.darkTheme,  // Qaabka mugdiga ah (Dark theme)
      themeMode: _themeMode,  // Qaabka hadda la isticmaalayo (Current theme mode)
      home: DashboardPage(
        toggleTheme: _toggleTheme,  // Dir shaqada beddelka qaabka (Pass theme toggle function)
        isDarkMode: _themeMode == ThemeMode.dark,  // Dir xaalada qaabka (Pass theme state)
      ),  // Bogga ugu horreeya waa madasha / Initial screen is dashboard
    );
  }
}
