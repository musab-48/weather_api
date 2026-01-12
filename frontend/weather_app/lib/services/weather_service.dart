/**
 * Weather Service / Adeega Cimilada
 * Kani waa kelaska adeega cimilada - wuxuu qabtaa helitaanka xogta cimilada
 * This class handles weather data - getting weather information
 */

import 'api_service.dart';  // Soo deji adeega API-ga / Import API service

/// Weather Service Class / Kelaska Adeega Cimilada
/// Kani waa kelaska qabtaya helitaanka xogta cimilada backend-ka ka / This class handles getting weather data from backend
class WeatherService {
  /// Get Weather Function / Function-ka Helitaanka Cimilada
  /// Hel xogta cimilada magaalada loo sheegay / Get weather data for specified city
  /// 
  /// [city] - Magaca magaalada / City name
  /// [country] - Wadanka (ikhtiyaari) / Country (optional)
  /// Returns: Xogta cimilada / Returns: Weather data
  static Future<Map<String, dynamic>> getWeather(String city, {String? country}) async {
    // Abuurida endpoint-ka API-ga (magaalka) / Build API endpoint (city)
    String endpoint = "weather/get_weather.php?city=${Uri.encodeComponent(city)}";  // Nadiifinta URL-ka / URL encoding
    
    // Haddii wadanku jiro, ku dar wadanka / If country exists, add country
    if (country != null && country.isNotEmpty) {
      endpoint += "&country=${Uri.encodeComponent(country)}";  // Ku dar wadanka endpoint-ka / Add country to endpoint
    }
    
    // Samee codsi GET-ka API-ga / Make GET request to API
    final response = await ApiService.get(endpoint);
    
    // Hubi in jawaabtu guulaysatay / Check if response is successful
    if (response['status'] == true) {
      return response['data'];  // Soo celi xogta cimilada / Return weather data
    } else {
      // Soo bixi qaladka / Throw error
      throw Exception(response['message'] ?? "Weather not found");  // Qaladka ama fariinta qaladka caadiga ah / Error or default error message
    }
  }

  /// Get Forecast Function / Function-ka Helitaanka Waqtiga Hore ee Cimilada
  /// Hel xogta wagtiga hore ee cimilada (5 maalmood) / Get weather forecast data (5 days)
  /// 
  /// [city] - Magaca magaalada / City name
  /// [country] - Wadanka (ikhtiyaari) / Country (optional)
  /// Returns: Xogta wagtiga hore ee cimilada / Returns: Forecast data
  static Future<Map<String, dynamic>> getForecast(String city, {String? country}) async {
    // Abuurida endpoint-ka API-ga forecast-ka (magaalka) / Build forecast API endpoint (city)
    String endpoint = "weather/get_forecast.php?city=${Uri.encodeComponent(city)}";  // Nadiifinta URL-ka / URL encoding
    
    // Haddii wadanku jiro, ku dar wadanka / If country exists, add country
    if (country != null && country.isNotEmpty) {
      endpoint += "&country=${Uri.encodeComponent(country)}";  // Ku dar wadanka endpoint-ka / Add country to endpoint
    }
    
    // Samee codsi GET-ka API-ga / Make GET request to API
    final response = await ApiService.get(endpoint);
    
    // Hubi in jawaabtu guulaysatay / Check if response is successful
    if (response['status'] == true) {
      return response['data'];  // Soo celi xogta forecast-ka / Return forecast data
    } else {
      // Soo bixi qaladka / Throw error
      throw Exception(response['message'] ?? "Forecast not found");  // Qaladka ama fariinta qaladka caadiga ah / Error or default error message
    }
  }
}
