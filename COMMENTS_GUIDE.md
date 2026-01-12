# Somali Comments Guide / Tusmada Sharaxaadaha Af Soomaaliga

## How to Add Somali Comments / Sidee Loo Daro Sharaxaadaha Af Soomaaliga

I've created example files showing how to add Somali comments to your code. Here's the pattern:

### Backend PHP Comments / Sharaxaadaha PHP Backend-ka

```php
<?php
/**
 * File Purpose / Ujeedada Faylka
 * Description in Somali / Sharaxaad Af Soomaali
 */

// English comment / Sharaxaad Af Soomaali
$variable = "value"; // Variable purpose / Ujeedada dooraha
```

### Frontend Dart Comments / Sharaxaadaha Dart Frontend-ka

```dart
/// Class Purpose / Ujeedada Kelaska
/// Description in Somali / Sharaxaad Af Soomaali
class MyClass {
  // Variable purpose / Ujeedada dooraha
  String variable;
  
  /// Function purpose / Ujeedada function-ka
  /// Parameter description / Sharaxaadaha dooraha
  void myFunction() {
    // Code explanation / Sharaxaadaha code-ka
  }
}
```

## Files with Somali Comments / Faylasha leh Sharaxaadaha Af Soomaaliga

Example files created:
1. `backend/config/database_soomaali.php` - Example with Somali comments
2. `backend/auth/login_soomaali.php` - Example with Somali comments

## Apply to All Files / Codsi Dhammaan Faylasha

To add Somali comments to all your files, follow this pattern:

### Backend Files to Update / Faylasha Backend-ka la Cusbooneeyeyo

1. Copy the pattern from example files
2. Apply to:
   - `backend/config/database.php`
   - `backend/auth/signup.php`
   - `backend/auth/login.php`
   - `backend/weather/get_weather.php`
   - `backend/user/*.php`
   - `backend/admin/*.php`

### Frontend Files to Update / Faylasha Frontend-ka la Cusbooneeyeyo

1. Use Dart comment style `///` or `//`
2. Apply to:
   - `lib/main.dart`
   - `lib/app.dart`
   - `lib/screens/**/*.dart`
   - `lib/services/*.dart`
   - `lib/config/*.dart`

## Quick Reference / Tixraac Degdeg ah

### Common Comments / Sharaxaadaha Caadiga

```php
// Backend PHP
// Database connection / Xidhiidhka database-ka
// User login / Galitaanka isticmaalaha
// Get weather data / Hel xogta cimilada
// Save to database / Keydso database-ka
// Error handling / Qabsashada qaladka
```

```dart
// Frontend Dart
/// User authentication / Galitaanka isticmaalaha
/// Weather service / Adeega cimilada
/// API request / Codsi API-ga
/// UI widget / Gabdhaha UI
/// State management / Maamulka xaalada
```

---

**Note**: The example files show the pattern. You can apply this to all your code files following the same structure.

