# Unused Features in Weather App

This document lists all features, widgets, pages, models, and backend endpoints that exist in your codebase but are **NOT currently being used** in the app.

## 📱 Frontend - Unused Widgets

### 1. **WeatherCard Widget** (`lib/widgets/weather_card.dart`)
- **Status**: ❌ Not used
- **Description**: A widget for displaying weather data in a card format
- **Why unused**: Dashboard page uses a custom inline weather card instead
- **Note**: Was removed from imports in dashboard_page.dart

### 2. **PrimaryButton Widget** (`lib/widgets/primary_button.dart`)
- **Status**: ❌ Not used (imported but never called)
- **Description**: A reusable button widget with amber accent color
- **Why unused**: Login page imports it but uses regular ElevatedButton instead
- **Fix**: Remove unused import from `login_page.dart` line 3

---

## 📄 Frontend - Unused Pages/Screens

### 3. **HomePage** (`lib/screens/home/home_page.dart`)
- **Status**: ❌ Not navigated to anywhere
- **Description**: Simple page showing "Weather Dashboard - Search weather without login"
- **Why unused**: App starts directly with DashboardPage instead
- **Could be used for**: Welcome/landing page before dashboard

### 4. **ForecastPage** (`lib/screens/home/forecast_page.dart`)
- **Status**: ❌ Not navigated to anywhere
- **Description**: Placeholder page for "7-Day Forecast (API later)"
- **Why unused**: Feature not implemented yet
- **Could be used for**: Weather forecast feature (requires OpenWeatherMap forecast API)

### 5. **RegionsPage** (`lib/screens/home/regions_page.dart`)
- **Status**: ❌ Not navigated to anywhere
- **Description**: Placeholder page showing "Weather by Regions"
- **Why unused**: Feature not implemented yet
- **Could be used for**: Regional weather browsing feature

### 6. **SettingsPage** (`lib/screens/home/settings_page.dart`)
- **Status**: ❌ Not navigated to anywhere
- **Description**: Simple page with a logout button
- **Why unused**: Logout functionality is already in DashboardPage (drawer and app bar)
- **Could be used for**: User settings page (theme, units, profile, etc.)

### 7. **WaitingPage** (`lib/screens/auth/waiting_page.dart`)
- **Status**: ❌ Not used (obsolete)
- **Description**: Page that waits for admin approval after signup
- **Why unused**: Users are now auto-approved on signup (no admin approval needed)
- **Note**: This feature was removed - users can login immediately after signup

---

## 🗂️ Frontend - Unused Models

### 8. **UserModel** (`lib/models/user_model.dart`)
- **Status**: ❌ Not imported/used anywhere
- **Description**: Model class for user data with `fullName` and `email` fields
- **Why unused**: App uses `Map<String, dynamic>` for user data instead
- **Could be used for**: Type-safe user data handling

### 9. **WeatherModel** (`lib/models/weather_model.dart`)
- **Status**: ❌ Not imported/used anywhere
- **Description**: Model class for weather data with `city`, `temperature`, and `description`
- **Why unused**: App uses `Map<String, dynamic>` for weather data instead
- **Could be used for**: Type-safe weather data handling

---

## 🛠️ Frontend - Unused Utils

### 10. **Validators** (`lib/utils/validators.dart`)
- **Status**: ❓ Need to check if used
- **Description**: Validation utility functions
- **Why unused**: Not imported anywhere in the codebase
- **Could be used for**: Input validation (email, password, etc.)

---

## 🔌 Backend - Unused API Endpoints

### 11. **User Profile Endpoint** (`backend/user/get_profile.php`)
- **Status**: ❌ Not called from frontend
- **Description**: Gets user profile information (id, full_name, email, created_at)
- **Why unused**: User data is already returned in login response
- **Could be used for**: Profile page or user details view

### 12. **User Preferences Endpoint** (`backend/user/save_preferences.php`)
- **Status**: ❌ Not called from frontend
- **Description**: Gets/saves user preferences (theme, units)
- **Why unused**: Theme preferences are saved in SharedPreferences (local storage)
- **Note**: Backend has preferences table, but frontend doesn't use it
- **Could be used for**: Server-side preference sync across devices

### 13. **Admin Approve User** (`backend/admin/approve_user.php`)
- **Status**: ❌ Not called from frontend
- **Description**: Updates user approval status
- **Why unused**: Users are now auto-approved on signup
- **Note**: This feature was removed - approval is automatic

### 14. **Check Approval Endpoint** (`backend/auth/check_approval.php`)
- **Status**: ❌ Not called from frontend
- **Description**: Checks if a user is approved
- **Why unused**: Users are now auto-approved, no need to check
- **Note**: This feature was removed - approval is automatic

---

## 📊 Summary

### Totals:
- **Unused Widgets**: 2
- **Unused Pages**: 5
- **Unused Models**: 2
- **Unused Utils**: 1
- **Unused Backend Endpoints**: 4

### Recommendations:

1. **Remove obsolete features** (not needed anymore):
   - `waiting_page.dart` (admin approval removed)
   - `check_approval.php` (auto-approval now)
   - `approve_user.php` endpoint (or keep for future use)

2. **Clean up unused imports**:
   - Remove `primary_button.dart` import from `login_page.dart`

3. **Keep for future use** (useful features not yet implemented):
   - `ForecastPage` - for weather forecast feature
   - `RegionsPage` - for regional weather browsing
   - `SettingsPage` - for user settings
   - `UserModel` & `WeatherModel` - for type safety
   - `get_profile.php` - for profile page
   - `save_preferences.php` - for server-side preferences

4. **Consider removing** (duplicate/redundant):
   - `WeatherCard` widget (dashboard has custom implementation)
   - `PrimaryButton` widget (not used, regular buttons used instead)
   - `HomePage` (redundant, dashboard is home)

