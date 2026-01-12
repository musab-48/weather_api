/**
 * Constants Configuration / Deejinta Dhararta Joogta Ah
 * Kani waa faylka deejinta dhararta joogta ah ee app-ka (sida URL-ga API-ga)
 * This file configures app constants (like API URL)
 */

import 'package:flutter/foundation.dart' show kIsWeb;  // Soo deji kIsWeb si loo ogaado in web yahay / Import kIsWeb to detect web platform

/// App Constants Class / Kelaska Dhararta Joogta Ah
/// Kani waa kelaska dhararta joogta ah ee app-ka / This is the app constants class
class AppConstants {
  /// Base URL Getter / Helitaanka URL-ga Aasaasiga Ah
  /// Helitaanka URL-ga API-ga iyadoo la eegayo platform-ka / Get API base URL based on platform
  /// 
  /// Web: isticmaal localhost / Web: use localhost
  /// Android Emulator: isticmaal 10.0.2.2 / Android emulator: use 10.0.2.2
  /// iOS/Desktop: isticmaal localhost / iOS/Desktop: use localhost
  static String get baseUrl {
    if (kIsWeb) {
      // Haddii web yahay (Chrome, Safari, iwm) / If running on web (Chrome, Safari, etc.)
      return "http://localhost/weather_api/backend";  // URL-ga web-ka / Web URL
    } else {
      // Mobile/Desktop - Android emulator: isticmaal 10.0.2.2 / Mobile/desktop - Android emulator: use 10.0.2.2
      // Qalabka dhabta ah: beddel IP-ga kombiyuutarkaaga / Physical devices: change to your computer's IP
      // iOS simulator ama desktop: beddel localhost / iOS simulator or desktop: change to localhost
      return "http://10.0.2.2/weather_api/backend";  // URL-ga Android emulator-ka / Android emulator URL
    }
  }
}
