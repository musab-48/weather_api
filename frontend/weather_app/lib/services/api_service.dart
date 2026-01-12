/**
 * API Service / Adeega API-ga
 * Kani waa kelaska adeega API-ga guud - wuxuu qabtaa dhammaan HTTP requests-ka
 * This class handles all HTTP requests between Flutter and PHP backend
 */

import 'dart:convert';  // Soo deji jsonEncode iyo jsonDecode / Import jsonEncode and jsonDecode
import 'package:http/http.dart' as http;  // Soo deji http package si loo sameeyo HTTP requests / Import http package for HTTP requests
import '../config/constants.dart';  // Soo deji dhararta joogta ah / Import constants

/// API Service Class / Kelaska Adeega API-ga
/// Kani waa kelaska qabtaya dhammaan HTTP requests-ka Flutter iyo PHP backend-ka dhexeeya
/// This class handles all HTTP requests between Flutter and PHP backend
class ApiService {
  /// Generic POST Request / Codsi POST-ka Guud
  /// Samee codsi POST-ka API-ga / Make POST request to API
  /// 
  /// [endpoint] - Goobaha API-ga (tusaale: "auth/login.php") / API endpoint (e.g., "auth/login.php")
  /// [body] - Xogta la dirinayo (JSON) / Data to send (JSON)
  /// Returns: Jawaabta JSON-ka ah / Returns: JSON response
  static Future<Map<String, dynamic>> post(
    String endpoint,  // Goobaha API-ga / API endpoint
    Map<String, dynamic> body,  // Xogta la dirinayo / Data to send
  ) async {
    // Samee codsi POST-ka / Make POST request
    final response = await http.post(
      Uri.parse("${AppConstants.baseUrl}/$endpoint"),  // URL-ga oo dhamaystiran / Complete URL
      headers: {
        "Content-Type": "application/json",  // Nooca xogta waa JSON / Content type is JSON
      },
      body: jsonEncode(body),  // Badeli xogta JSON-ka ah / Convert data to JSON
    );

    // Soo celi jawaabta oo la fahmay / Return decoded response
    return jsonDecode(response.body);  // Badeli JSON-ka xogta / Convert JSON to data
  }

  /// Generic GET Request / Codsi GET-ka Guud
  /// Samee codsi GET-ka API-ga / Make GET request to API
  /// 
  /// [endpoint] - Goobaha API-ga (tusaale: "user/get_favorites.php?user_id=1") / API endpoint (e.g., "user/get_favorites.php?user_id=1")
  /// Returns: Jawaabta JSON-ka ah / Returns: JSON response
  static Future<Map<String, dynamic>> get(String endpoint) async {
    // Samee codsi GET-ka / Make GET request
    final response = await http.get(
      Uri.parse("${AppConstants.baseUrl}/$endpoint"),  // URL-ga oo dhamaystiran / Complete URL
      headers: {
        "Content-Type": "application/json",  // Nooca xogta waa JSON / Content type is JSON
      },
    );

    // Soo celi jawaabta oo la fahmay / Return decoded response
    return jsonDecode(response.body);  // Badeli JSON-ka xogta / Convert JSON to data
  }
}
