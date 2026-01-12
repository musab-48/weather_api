# Quick Setup Guide

## Step 1: Database Setup

1. Open phpMyAdmin (http://localhost/phpmyadmin)
2. Click on "SQL" tab
3. Copy and paste the entire content from `database_schema.sql`
4. Click "Go" to execute

## Step 2: Configure API Key

1. Get your free API key from: https://openweathermap.org/api
2. Open `backend/config/api_config.php`
3. Replace `YOUR_API_KEY_HERE` with your actual key:
   ```php
   define('OPENWEATHER_API_KEY', 'your_actual_key_here');
   ```

## Step 3: Verify Database Connection

1. Open `backend/config/database.php`
2. Update credentials if needed (default XAMPP settings should work):
   ```php
   $host = "localhost";
   $db   = "weather_app";
   $user = "root";
   $pass = "";
   ```

## Step 4: Access the Application

1. Make sure XAMPP Apache and MySQL are running
2. Open browser and go to:
   ```
   http://localhost/weather_api/index.html
   ```

## Step 5: First Login

You can either:
- **Register a new account** (no approval needed!)
- **Login as admin:**
  - Email: `admin@weather.com`
  - Password: `admin123`

## Troubleshooting

### "Failed to fetch weather data"
- Check your API key in `backend/config/api_config.php`
- Verify the key is active on OpenWeatherMap website

### "DB connection failed"
- Make sure MySQL is running in XAMPP
- Check database name is `weather_app`
- Verify credentials in `database.php`

### "CORS error" or "Network error"
- Make sure you're accessing via `http://localhost` not `file://`
- Check that Apache is running
- Verify file paths are correct

### Weather not displaying
- Open browser console (F12) to see errors
- Check API key is correct
- Verify city name spelling

## Need Help?

Check the main `README.md` for detailed documentation.

