# Guide: Adding Somali Comments to All Files / Tusmada: Ku Darida Sharaxaadaha Af Soomaaliga Dhammaan Faylasha

## Backend Files Completed / Faylasha Backend-ka oo Dhamaaday

All backend PHP files have been updated with Somali comments:
Dhammaan faylasha PHP backend-ka ayaa la cusbooneeyey sharaxaadaha Af Soomaaliga:

✅ `backend/config/database.php` - Database configuration / Deejinta database-ka
✅ `backend/config/api_config.php` - API key configuration / Deejinta API key-ga
✅ `backend/auth/login.php` - Login endpoint / Goobaha galitaanka
✅ `backend/auth/signup.php` - Signup endpoint / Goobaha isdiiwaangelinta
✅ `backend/weather/get_weather.php` - Weather API endpoint / Goobaha API-ga cimilada
✅ `backend/user/add_favorite.php` - Add favorite / Ku darida magaalo aad jeceshahay
✅ `backend/user/get_favorites.php` - Get favorites / Helida magaalooyinka aad jeceshahay
✅ `backend/user/remove_favorite.php` - Remove favorite / Ka saarida magaalo aad jeceshahay
✅ `backend/user/save_search.php` - Save search / Keydsashada raadinta
✅ `backend/user/get_search_history.php` - Get search history / Helida taariikhda raadinta
✅ `backend/admin/get_users.php` - Get all users (admin) / Helida isticmaalayaasha (admin)
✅ `backend/admin/delete_user.php` - Delete user (admin) / Tirtirida isticmaalaha (admin)
✅ `backend/admin/approve_user.php` - Approve user (admin) / Oggolaanshaha isticmaalaha (admin)
✅ `backend/index.php` - Backend index / Madasha backend-ka

## Frontend Files Completed / Faylasha Frontend-ka oo Dhamaaday

Key frontend Dart files have been updated with Somali comments:
Faylasha Dart frontend-ka ee muhiimka ah ayaa la cusbooneeyey sharaxaadaha Af Soomaaliga:

✅ `lib/main.dart` - Main entry point / Meesha ugu horraysa
✅ `lib/app.dart` - Main app widget / Gabdhaha ugu weyn app-ka
✅ `lib/config/constants.dart` - Constants configuration / Deejinta dhararta joogta ah
✅ `lib/services/api_service.dart` - API service / Adeega API-ga
✅ `lib/services/auth_service.dart` - Authentication service / Adeega galitaanka
✅ `lib/services/weather_service.dart` - Weather service / Adeega cimilada

## Pattern for Comments / Qaabka Sharaxaadaha

All files follow this pattern:
Dhammaan faylasha way raacaan qaabkan:

```php
<?php
/**
 * File Purpose / Ujeedada Faylka
 * Description in Somali / Sharaxaad Af Soomaali
 */

// English comment / Sharaxaad Af Soomaali
$code = "value"; // What this does / Waxa uu sameeyo
```

```dart
/**
 * Class/File Purpose / Ujeedada Kelaska/Faylka
 * Description in Somali / Sharaxaad Af Soomaali
 */

/// Function purpose / Ujeedada function-ka
/// Parameter description / Sharaxaada dooraha
void function() {
  // Code explanation / Sharaxaad code-ka
}
```

## To Add Comments to Remaining Files / Si Loogu Daro Sharaxaadaha Faylasha Kale

For the remaining frontend files (screens, widgets), follow the same pattern:
Faylasha frontend-ka ee kale (screens, widgets), raac qaabka la mid ah:

1. Add file header comment explaining purpose
2. Add class comment explaining what the class does
3. Add function/method comments explaining parameters and return values
4. Add inline comments for complex logic
5. Use bilingual format: English / Somali

**Example:**
```dart
/**
 * Login Page Widget / Gabdhaha Boga Galitaanka
 * Kani waa bogga galitaanka isticmaalayaasha
 * This is the login page for users
 */

class LoginPage extends StatefulWidget {
  // ...
  
  /// Login function / Function-ka galitaanka
  /// Samee galitaanka isticmaalaha / Perform user login
  Future<void> _login() async {
    // Code / Code-ka
  }
}
```

All backend files are now fully commented with Somali translations!

