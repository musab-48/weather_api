# Flutter App Setup Guide

## ✅ Backend is Ready!

The backend API is fully compatible with Flutter. All endpoints are REST-based and return JSON responses.

## Flutter Configuration

### 1. API Base URL

The Flutter app is configured in `lib/config/constants.dart`:

- **Android Emulator:** `http://10.0.2.2/weather_api/backend` (already set)
- **iOS Simulator:** `http://localhost/weather_api/backend`
- **Physical Device (same network):** `http://YOUR_COMPUTER_IP/weather_api/backend`
- **Web/Desktop:** `http://localhost/weather_api/backend`

### 2. For Physical Device Testing

1. Find your computer's IP address:
   - Windows: Open CMD and type `ipconfig`
   - Look for IPv4 Address (e.g., 192.168.1.100)

2. Update `lib/config/constants.dart`:
   ```dart
   static const String baseUrl = "http://192.168.1.100/weather_api/backend";
   ```

3. Make sure your phone and computer are on the same WiFi network

## Testing the Connection

### Step 1: Make sure backend is running
- XAMPP Apache and MySQL must be running
- Test backend: `http://localhost/weather_api/backend/index.php`
- Should return: `{"status":true,"message":"Weather API backend is running"}`

### Step 2: Run Flutter App

```bash
cd frontend/weather_app
flutter run
```

### Step 3: Test Features

1. **Registration:**
   - Fill signup form
   - Should register successfully (no approval needed)

2. **Login:**
   - Use registered credentials
   - Should login successfully

3. **Weather Search:**
   - Search for any city
   - Should display weather data

## Updated Files

I've updated these Flutter files to work with your backend:

1. ✅ `lib/services/api_service.dart` - Added GET method
2. ✅ `lib/services/weather_service.dart` - Now uses your backend API
3. ✅ `lib/services/auth_service.dart` - Removed approval check

## API Endpoints Available

### Authentication
- `POST /auth/signup.php` - Register user
- `POST /auth/login.php` - Login user

### Weather
- `GET /weather/get_weather.php?city=London&country=UK` - Get weather

### User Features (require authentication)
- `POST /user/add_favorite.php` - Add favorite city
- `GET /user/get_favorites.php?user_id=1` - Get favorites
- `POST /user/remove_favorite.php` - Remove favorite
- `GET /user/get_search_history.php?user_id=1` - Get search history
- `POST /user/save_search.php` - Save search

### Admin (admin role required)
- `GET /admin/get_users.php` - Get all users
- `POST /admin/delete_user.php` - Delete user

## Troubleshooting

### "Connection refused" or network error
- Make sure XAMPP Apache is running
- Check the base URL is correct for your platform
- For physical device: Ensure same WiFi network

### "Invalid credentials" on login
- Use the debug tool: `http://localhost/weather_api/backend/debug_users.php`
- Reset password if needed

### Weather not loading
- Check API key in `backend/config/api_config.php`
- Verify OpenWeatherMap API key is valid

## Next Steps

1. Update Flutter UI if needed to match backend responses
2. Add favorites functionality to Flutter app
3. Add search history to Flutter app
4. Add admin panel to Flutter app (if needed)

The backend is ready and working! Just connect your Flutter app and test it.

