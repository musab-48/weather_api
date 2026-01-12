/**
 * Authentication Service / Adeega Galitaanka
 * Kani waa kelaska adeega galitaanka - wuxuu qabtaa login iyo signup
 * This class handles authentication - login and signup
 */

import 'api_service.dart';  // Soo deji adeega API-ga / Import API service

/// Authentication Service Class / Kelaska Adeega Galitaanka
/// Kani waa kelaska qabtaya galitaanka isticmaalayaasha / This class handles user authentication
class AuthService {
  /// Login Function / Function-ka Galitaanka
  /// Samee galitaanka isticmaalaha / Perform user login
  /// 
  /// [email] - Iimaylka isticmaalaha / User email
  /// [password] - Lambarka sirta ah / User password
  /// Returns: Macluumaadka isticmaalaha / Returns: User data
  static Future<Map<String, dynamic>> login(
    String email,  // Iimaylka / Email
    String password,  // Lambarka sirta ah / Password
  ) {
    // Samee codsi POST-ka API-ga galitaanka / Make POST request to login API
    return ApiService.post(
      "auth/login.php",  // Goobaha galitaanka / Login endpoint
      {
        "email": email,  // Iimaylka / Email
        "password": password,  // Lambarka sirta ah / Password
      },
    );
  }

  /// Signup Function / Function-ka Isdiiwaangelinta
  /// Samee isdiiwaangelinta isticmaale cusub / Perform new user registration
  /// 
  /// [name] - Magaca buuxa isticmaalaha / User full name
  /// [email] - Iimaylka isticmaalaha / User email
  /// [password] - Lambarka sirta ah / User password
  /// Returns: Jawaabta isdiiwaangelinta / Returns: Registration response
  static Future<Map<String, dynamic>> signup(
    String name,  // Magaca buuxa / Full name
    String email,  // Iimaylka / Email
    String password,  // Lambarka sirta ah / Password
  ) {
    // Samee codsi POST-ka API-ga isdiiwaangelinta / Make POST request to signup API
    return ApiService.post(
      "auth/signup.php",  // Goobaha isdiiwaangelinta / Signup endpoint
      {
        "full_name": name,  // Magaca buuxa / Full name
        "email": email,  // Iimaylka / Email
        "password": password,  // Lambarka sirta ah / Password
      },
    );
  }

  // Hubinta oggolaanshaha waa la tirtiray - isticmaalayaasha si toos ah bay oggolaadaan marka la isdiiwaangalayo
  // Approval check removed - users are auto-approved on registration
}
