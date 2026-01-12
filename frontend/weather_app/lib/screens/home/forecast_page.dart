/**
 * Forecast Page / Bogga Waqtiga Hore ee Cimilada
 * Kani waa bogga muujinaya wagtiga hore ee cimilada (5 maalmood)
 * This page displays weather forecast (5 days)
 */

import 'package:flutter/material.dart';  // Soo deji Flutter Material widgets / Import Flutter Material widgets
import '../../services/weather_service.dart';  // Soo deji adeega cimilada / Import weather service

class ForecastPage extends StatefulWidget {
  final String? initialCity;  // Magaca magaalada ugu horreeya / Initial city name
  final String? initialCountry;  // Wadanka ugu horreeya / Initial country

  const ForecastPage({
    super.key,
    this.initialCity,  // Magaca magaalada ugu horreeya / Initial city name
    this.initialCountry,  // Wadanka ugu horreeya / Initial country
  });

  @override
  State<ForecastPage> createState() => _ForecastPageState();
}

class _ForecastPageState extends State<ForecastPage> {
  final TextEditingController cityController = TextEditingController();  // Controller-ka magaalada / City controller
  final TextEditingController countryController = TextEditingController();  // Controller-ka wadanka / Country controller
  Map<String, dynamic>? forecastData;  // Xogta forecast-ka / Forecast data
  bool loading = false;  // Loading state / Xaalada loading-ka
  String? error;  // Qaladka / Error message

  @override
  void initState() {
    super.initState();
    // Haddii magaalada loo siiyey, samee raadinta / If city provided, make search
    if (widget.initialCity != null && widget.initialCity!.isNotEmpty) {
      cityController.text = widget.initialCity!;
      if (widget.initialCountry != null) {
        countryController.text = widget.initialCountry!;
      }
      _loadForecast();  // Soo kici forecast-ka / Load forecast
    }
  }

  @override
  void dispose() {
    cityController.dispose();  // Nadiifi controller-ka / Dispose controller
    countryController.dispose();  // Nadiifi controller-ka / Dispose controller
    super.dispose();
  }

  // Soo kici forecast-ka / Load forecast
  Future<void> _loadForecast() async {
    if (cityController.text.trim().isEmpty) {
      setState(() => error = "Fadlan geli magaca magaalada");  // Please enter city name
      return;
    }

    setState(() {
      loading = true;  // Muuji loading / Show loading
      error = null;  // Nadiifi qaladka / Clear error
      forecastData = null;  // Nadiifi xogta / Clear data
    });

    try {
      // Soo qaado forecast-ka / Get forecast
      final data = await WeatherService.getForecast(
        cityController.text.trim(),  // Magaca magaalada / City name
        country: countryController.text.trim().isEmpty  // Wadanka (ikhtiyaari) / Country (optional)
            ? null
            : countryController.text.trim(),
      );
      setState(() => forecastData = data);  // Kaydi xogta / Save data
    } catch (e) {
      setState(() => error = e.toString().replaceAll('Exception: ', ''));  // Muuji qaladka / Show error
    } finally {
      setState(() => loading = false);  // Jooji loading / Stop loading
    }
  }

  // Beddel maalinta / Format day name
  String _formatDayName(String dayName) {
    // Beddel maalinta Ingiriisiga ilaa Soomaaliga / Convert English day to Somali
    Map<String, String> days = {
      'Monday': 'Monday',
      'Tuesday': 'Tuesday',
      'Wednesday': 'Wednesday',
      'Thursday': 'Thursday',
      'Friday': 'Friday',
      'Saturday': 'Saturday',
      'Sunday': 'Sunday',
    };
    return days[dayName] ?? dayName;  // Soo celi maalinta / Return day name
  }

  // Beddel taariikhda / Format date
  String _formatDate(String dateStr) {
    try {
      final date = DateTime.parse(dateStr);  // Parse taariikhda / Parse date
      return '${date.day}/${date.month}/${date.year}';  // Soo celi taariikhda / Return formatted date
    } catch (e) {
      return dateStr;  // Soo celi asalka haddii qalad / Return original if error
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,  // Isticmaal midabka qaabka / Use theme color
      appBar: AppBar(
        title: const Text('Weather forecast'),  // Weather Forecast
        backgroundColor: Colors.transparent,  // Midabka app bar-ka / App bar color
        elevation: 0,  // Elevation-ka / Elevation
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),  // Padding / Padding
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,  // Align-ka / Alignment
          children: [
            // Search Section / Qaybta Raadinta
            Container(
              padding: const EdgeInsets.all(20),  // Padding / Padding
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.blue.shade700, Colors.purple.shade700],  // Gradient colors
                  begin: Alignment.topLeft,  // Bilowga / Start
                  end: Alignment.bottomRight,  // Dhammaadka / End
                ),
                borderRadius: BorderRadius.circular(20),  // Wareegga geesaha / Border radius
              ),
              child: Column(
                children: [
                  const Text(
                    'Search Weather forecast',  // Search Weather Forecast
                    style: TextStyle(
                      fontSize: 24,  // Baaxadda qoraalka / Font size
                      fontWeight: FontWeight.bold,  // Culuska qoraalka / Font weight
                      color: Colors.white,  // Midabka qoraalka / Text color
                    ),
                  ),
                  const SizedBox(height: 20),  // Meel bannaan / Spacer
                  TextField(
                    controller: cityController,  // Controller-ka magaalada / City controller
                    style: const TextStyle(color: Colors.white),  // Midabka qoraalka / Text color
                    decoration: InputDecoration(
                      hintText: "Enter City name  (eg: London, New York)",  // Enter city name (e.g., London, New York)
                      hintStyle: TextStyle(color: Colors.white.withOpacity(0.7)),  // Midabka hint-ka / Hint color
                      filled: true,  // Buuxi / Filled
                      fillColor: Colors.white.withOpacity(0.2),  // Midabka background-ka / Background color
                      prefixIcon: const Icon(Icons.search, color: Colors.white),  // Icon-ka hore / Prefix icon
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),  // Wareegga geesaha / Border radius
                        borderSide: BorderSide.none,  // Ha lahayn border / No border
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),  // Meel bannaan / Spacer
                  TextField(
                    controller: countryController,  // Controller-ka wadanka / Country controller
                    style: const TextStyle(color: Colors.white),  // Midabka qoraalka / Text color
                    decoration: InputDecoration(
                      hintText: "Wadanka (ikhtiyaari)",  // Country (optional)
                      hintStyle: TextStyle(color: Colors.white.withOpacity(0.7)),  // Midabka hint-ka / Hint color
                      filled: true,  // Buuxi / Filled
                      fillColor: Colors.white.withOpacity(0.2),  // Midabka background-ka / Background color
                      prefixIcon: const Icon(Icons.public, color: Colors.white),  // Icon-ka hore / Prefix icon
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),  // Wareegga geesaha / Border radius
                        borderSide: BorderSide.none,  // Ha lahayn border / No border
                      ),
                    ),
                  ),
                  const SizedBox(height: 15),  // Meel bannaan / Spacer
                  SizedBox(
                    width: double.infinity,  // Ballac buuxa / Full width
                    height: 50,  // Dhererka / Height
                    child: ElevatedButton(
                      onPressed: loading ? null : _loadForecast,  // Shaqada raadinta / Search action
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,  // Midabka background-ka / Background color
                        foregroundColor: Colors.blue.shade700,  // Midabka qoraalka / Text color
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),  // Wareegga geesaha / Border radius
                        ),
                      ),
                      child: loading  // Haddii uu loading yahay / If loading
                          ? const SizedBox(
                              height: 20,  // Dhererka / Height
                              width: 20,  // Ballac / Width
                              child: CircularProgressIndicator(strokeWidth: 2),  // Loading indicator
                            )
                          : const Text(
                              "Raadi",  // Search
                              style: TextStyle(
                                fontSize: 16,  // Baaxadda qoraalka / Font size
                                fontWeight: FontWeight.bold,  // Culuska qoraalka / Font weight
                              ),
                            ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),  // Meel bannaan / Spacer

            // Error Message / Fariinta Qaladka
            if (error != null)  // Haddii uu jiro qalad / If error exists
              Container(
                padding: const EdgeInsets.all(15),  // Padding / Padding
                decoration: BoxDecoration(
                  color: Colors.red.shade900.withOpacity(0.3),  // Midabka background-ka / Background color
                  borderRadius: BorderRadius.circular(12),  // Wareegga geesaha / Border radius
                  border: Border.all(color: Colors.red.shade700),  // Border / Border
                ),
                child: Row(
                  children: [
                    const Icon(Icons.error_outline, color: Colors.redAccent),  // Icon-ka qaladka / Error icon
                    const SizedBox(width: 10),  // Meel bannaan / Spacer
                    Expanded(
                      child: Text(
                        error!,  // Fariinta qaladka / Error message
                        style: const TextStyle(color: Colors.redAccent),  // Midabka qoraalka / Text color
                      ),
                    ),
                  ],
                ),
              ),

            // Forecast Display / Muujinta Forecast-ka
            if (forecastData != null) ...[  // Haddii xogta ay jirto / If data exists
              const SizedBox(height: 20),  // Meel bannaan / Spacer
              Text(
                '${forecastData!['city']}${forecastData!['country'] != null && forecastData!['country'].toString().isNotEmpty ? ', ${forecastData!['country']}' : ''}',  // Magaalada iyo wadanka / City and country
                style: TextStyle(
                  fontSize: 24,  // Baaxadda qoraalka / Font size
                  fontWeight: FontWeight.bold,  // Culuska qoraalka / Font weight
                  color: Theme.of(context).textTheme.titleLarge?.color,  // Midabka qoraalka / Text color
                ),
              ),
              const SizedBox(height: 15),  // Meel bannaan / Spacer
              ...(forecastData!['forecast'] as List).map((day) => Container(
                    margin: const EdgeInsets.only(bottom: 15),  // Margin / Margin
                    padding: const EdgeInsets.all(20),  // Padding / Padding
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.blue.shade800, Colors.purple.shade800],  // Gradient colors
                        begin: Alignment.topLeft,  // Bilowga / Start
                        end: Alignment.bottomRight,  // Dhammaadka / End
                      ),
                      borderRadius: BorderRadius.circular(15),  // Wareegga geesaha / Border radius
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),  // Midabka hoos-u-dhaca / Shadow color
                          blurRadius: 5,  // Blur radius / Blur radius
                          offset: const Offset(0, 3),  // Offset / Offset
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        // Icon-ka cimilada / Weather icon
                        if (day['icon'] != null)
                          Image.network(
                            'https://openweathermap.org/img/wn/${day['icon']}@2x.png',  // URL-ka icon-ka / Icon URL
                            width: 60,  // Ballac / Width
                            height: 60,  // Dhererka / Height
                          ),
                        const SizedBox(width: 15),  // Meel bannaan / Spacer
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,  // Align-ka / Alignment
                            children: [
                              Text(
                                _formatDayName(day['day_name'] ?? ''),  // Magaca maalinta / Day name
                                style: const TextStyle(
                                  fontSize: 18,  // Baaxadda qoraalka / Font size
                                  fontWeight: FontWeight.bold,  // Culuska qoraalka / Font weight
                                  color: Colors.white,  // Midabka qoraalka / Text color
                                ),
                              ),
                              Text(
                                _formatDate(day['date'] ?? ''),  // Taariikhda / Date
                                style: TextStyle(
                                  fontSize: 14,  // Baaxadda qoraalka / Font size
                                  color: Colors.white.withOpacity(0.8),  // Midabka qoraalka / Text color
                                ),
                              ),
                              const SizedBox(height: 5),  // Meel bannaan / Spacer
                              Text(
                                day['description']?.toString().toUpperCase() ?? '',  // Sharaxaadka cimilada / Weather description
                                style: TextStyle(
                                  fontSize: 12,  // Baaxadda qoraalka / Font size
                                  color: Colors.white.withOpacity(0.9),  // Midabka qoraalka / Text color
                                ),
                              ),
                            ],
                          ),
                        ),
                        // Heerkulka / Temperature
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,  // Align-ka / Alignment
                          children: [
                            Text(
                              '${day['max_temp']?.toString() ?? ''}°C',  // Heerkulka ugu dheereeyey / Maximum temperature
                              style: const TextStyle(
                                fontSize: 24,  // Baaxadda qoraalka / Font size
                                fontWeight: FontWeight.bold,  // Culuska qoraalka / Font weight
                                color: Colors.white,  // Midabka qoraalka / Text color
                              ),
                            ),
                            Text(
                              '${day['min_temp']?.toString() ?? ''}°C',  // Heerkulka ugu hooseeyey / Minimum temperature
                              style: TextStyle(
                                fontSize: 16,  // Baaxadda qoraalka / Font size
                                color: Colors.white.withOpacity(0.8),  // Midabka qoraalka / Text color
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  )).toList(),
            ],
          ],
        ),
      ),
    );
  }
}
