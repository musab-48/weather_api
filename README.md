# Weather App - Professional Dashboard

A modern, professional weather application with user authentication, favorites, search history, and admin panel.

## Features

- 🌤️ **Real-time Weather Data** - Search for weather in any city/country using OpenWeatherMap API
- 👤 **User Authentication** - Sign up and login (no admin approval required)
- ❤️ **Favorites** - Save your favorite cities for quick access
- 📜 **Search History** - View your recent searches
- 👥 **Admin Panel** - Manage users (admin only)
- 🎨 **Modern UI** - Beautiful, responsive design
- 🔒 **Secure** - Password hashing and proper authentication

## Setup Instructions

### 1. Database Setup

1. Open phpMyAdmin or MySQL command line
2. Import the database schema:
   ```sql
   source database_schema.sql
   ```
   Or copy and paste the contents of `database_schema.sql` into phpMyAdmin SQL tab

### 2. API Key Configuration

1. Get your free API key from [OpenWeatherMap](https://openweathermap.org/api)
2. Open `backend/config/api_config.php`
3. Replace `YOUR_API_KEY_HERE` with your actual API key:
   ```php
   define('OPENWEATHER_API_KEY', 'your_actual_api_key_here');
   ```

### 3. Backend Configuration

1. Update database credentials in `backend/config/database.php` if needed:
   ```php
   $host = "localhost";
   $db   = "weather_app";
   $user = "root";
   $pass = "";
   ```

### 4. Frontend Configuration

1. Update the API base URL in `app.js` and `auth.js` if your backend is not at `http://localhost/weather_api/backend`:
   ```javascript
   const API_BASE = 'http://localhost/weather_api/backend';
   ```

### 5. Start the Application

1. Make sure XAMPP is running (Apache and MySQL)
2. Open your browser and navigate to:
   ```
   http://localhost/weather_api/index.html
   ```

## Default Admin Account

After importing the database, you can login with:
- **Email:** admin@weather.com
- **Password:** admin123

**Important:** Change the admin password after first login!

## Project Structure

```
weather_api/
├── backend/
│   ├── admin/          # Admin endpoints
│   ├── auth/           # Authentication endpoints
│   ├── config/         # Configuration files
│   ├── user/           # User endpoints
│   ├── weather/        # Weather API endpoint
│   └── utils/          # Utility functions
├── frontend/           # Flutter app (not used in web version)
├── database_schema.sql # Database schema
├── index.html          # Main dashboard
├── login.html          # Login page
├── signup.html         # Signup page
├── styles.css          # Stylesheet
├── app.js              # Main application logic
└── auth.js             # Authentication logic
```

## API Endpoints

### Authentication
- `POST /backend/auth/signup.php` - User registration
- `POST /backend/auth/login.php` - User login

### Weather
- `GET /backend/weather/get_weather.php?city=London&country=UK` - Get weather data

### User
- `GET /backend/user/get_profile.php?user_id=1` - Get user profile
- `GET /backend/user/get_favorites.php?user_id=1` - Get favorites
- `POST /backend/user/add_favorite.php` - Add favorite
- `POST /backend/user/remove_favorite.php` - Remove favorite
- `GET /backend/user/get_search_history.php?user_id=1` - Get search history
- `POST /backend/user/save_search.php` - Save search

### Admin
- `GET /backend/admin/get_users.php` - Get all users
- `POST /backend/admin/approve_user.php` - Approve/update user
- `POST /backend/admin/delete_user.php` - Delete user

## Features Explained

### User Registration & Login
- Users can register immediately without admin approval
- Passwords are securely hashed using PHP's `password_hash()`
- Session is managed via localStorage in the frontend

### Weather Search
- Search by city name (required)
- Optional country code for more accurate results
- Real-time data from OpenWeatherMap API
- Beautiful weather card display with all details

### Favorites
- Logged-in users can add cities to favorites
- Quick access to favorite cities
- One-click weather search from favorites

### Search History
- All searches are saved for logged-in users
- View recent searches
- Click to search again

### Admin Panel
- View all registered users
- Delete users
- See user roles and status

## Technologies Used

- **Frontend:** HTML5, CSS3, JavaScript (Vanilla)
- **Backend:** PHP 7.4+
- **Database:** MySQL
- **API:** OpenWeatherMap API
- **Icons:** Font Awesome

## Browser Support

- Chrome (latest)
- Firefox (latest)
- Safari (latest)
- Edge (latest)

## Security Notes

- Passwords are hashed using `password_hash()` with default algorithm
- SQL injection protection using prepared statements
- CORS headers configured for API access
- Input validation on both frontend and backend

## Troubleshooting

### Weather data not loading
- Check your OpenWeatherMap API key in `backend/config/api_config.php`
- Verify API key is active on OpenWeatherMap website
- Check browser console for errors

### Database connection errors
- Verify MySQL is running in XAMPP
- Check database credentials in `backend/config/database.php`
- Ensure database `weather_app` exists

### CORS errors
- Make sure all backend files have CORS headers
- Check that you're accessing via `http://localhost` not `file://`

## License

This project is open source and available for personal and commercial use.

