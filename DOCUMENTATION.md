# Weather App - Full Documentation
# App-ka Cimilada - Dukumiinta Buuxa

## Table of Contents / Liiska Waxyaabaha
1. [Project Overview / Dhammaadka Mashruuca](#project-overview)
2. [Features / Goobaha](#features)
3. [System Architecture / Qaabka Nidaamka](#system-architecture)
4. [Database Schema / Qaabka Database-ka](#database-schema)
5. [Backend API Endpoints / Goobaha Backend API](#backend-api-endpoints)
6. [Frontend Structure / Qaabka Frontend](#frontend-structure)
7. [Installation & Setup / Rakibaadda & Dejinta](#installation--setup)
8. [How It Works / Sidee U Shaqeeyaa](#how-it-works)
9. [User Guide / Tusmada Isticmaalaha](#user-guide)
10. [Admin Guide / Tusmada Maamulaha](#admin-guide)

---

## Project Overview / Dhammaadka Mashruuca

This is a professional Weather Application built with:
- **Backend**: PHP with MySQL database
- **Frontend**: Flutter (Mobile/Web)
- **API**: OpenWeatherMap API for weather data

Kani waa App-ka Cimilada oo professional ah oo lagu dhisay:
- **Backend**: PHP iyo MySQL database
- **Frontend**: Flutter (Mobile/Web)
- **API**: OpenWeatherMap API si loo helo xogta cimilada

---

## Features / Goobaha

### 1. Guest Features / Goobaha Martida
- ✅ Search weather for any city/country (without login)
- ✅ View detailed weather information
- ✅ Beautiful, modern UI design

**Af Soomaali:**
- ✅ Raadi cimilada magaalo kasta ama dal (aan login lahayn)
- ✅ Fiiri macluumaadka cimilada ee buuxa
- ✅ Qaabka qurxoon iyo casri ah

### 2. User Features / Goobaha Isticmaalaha
- ✅ User registration (no admin approval needed)
- ✅ User login/logout
- ✅ Save favorite cities
- ✅ View search history
- ✅ Automatic search saving

**Af Soomaali:**
- ✅ Isdiiwaangeli (ma ahan in admin oggolaado)
- ✅ Gal/Bax
- ✅ Keydso magaalooyinka aad jeceshahay
- ✅ Fiiri taariikhda raadintaada
- ✅ Si toos ah u keydsashada raadinta

### 3. Admin Features / Goobaha Maamulaha
- ✅ Admin panel
- ✅ View all registered users
- ✅ Delete users
- ✅ See user roles and status
- ✅ All regular user features

**Af Soomaali:**
- ✅ Gudiga maamulaha
- ✅ Fiiri dhammaan isticmaalayaasha diiwaangashan
- ✅ Tirtir isticmaalayaasha
- ✅ Fiiri goobaha iyo xaalada isticmaalayaasha
- ✅ Dhammaan goobaha isticmaalayaasha caadiga ah

---

## System Architecture / Qaabka Nidaamka

```
Weather App Structure / Qaabka App-ka Cimilada
│
├── Backend (PHP)
│   ├── config/
│   │   ├── database.php      (Xidhiidhka database-ka)
│   │   └── api_config.php    (Deejinta API key-ga)
│   ├── auth/
│   │   ├── login.php         (Galitaanka)
│   │   └── signup.php        (Isdiiwaangelinta)
│   ├── user/
│   │   ├── get_favorites.php      (Helida magaalooyinka aad jeceshahay)
│   │   ├── add_favorite.php       (Ku dar magaalo aad jeceshahay)
│   │   ├── remove_favorite.php    (Ka saar magaalo aad jeceshahay)
│   │   ├── get_search_history.php (Helida taariikhda raadinta)
│   │   └── save_search.php        (Keydsashada raadinta)
│   ├── weather/
│   │   └── get_weather.php   (Helida xogta cimilada)
│   └── admin/
│       ├── get_users.php     (Helida isticmaalayaasha)
│       └── delete_user.php   (Tirtirida isticmaalayaasha)
│
└── Frontend (Flutter)
    ├── lib/
    │   ├── screens/
    │   │   ├── auth/         (Bogagga galitaanka)
    │   │   ├── dashboard/    (Bogga madasha)
    │   │   └── home/         (Bogagga guriga)
    │   ├── services/         (Adeegyada API)
    │   ├── widgets/          (Gabdhaha UI)
    │   └── config/           (Deejinta)
    └── pubspec.yaml          (Dependencies-ka)
```

---

## Database Schema / Qaabka Database-ka

### Users Table / Jadwalka Isticmaalayaasha
```sql
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,      -- Magaca buuxa
    email VARCHAR(255) UNIQUE NOT NULL,    -- Iimaylka
    password VARCHAR(255) NOT NULL,        -- Lambarka sirta ah
    role ENUM('user', 'admin') DEFAULT 'user',  -- Goobaha (user/admin)
    approved TINYINT(1) DEFAULT 1,         -- Oggolaanshaha
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP  -- Taariikhda abuurista
);
```

### Favorites Table / Jadwalka Magaalooyinka Aad Jeceshahay
```sql
CREATE TABLE favorites (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,                  -- ID-ga isticmaalaha
    city VARCHAR(255) NOT NULL,            -- Magaalka
    country VARCHAR(100),                  -- Wadanka
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);
```

### Searches Table / Jadwalka Raadinta
```sql
CREATE TABLE searches (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,                  -- ID-ga isticmaalaha
    city VARCHAR(255) NOT NULL,            -- Magaalka la raadiyey
    country VARCHAR(100),                  -- Wadanka
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);
```

### Preferences Table / Jadwalka Doorashooyinka
```sql
CREATE TABLE preferences (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    theme VARCHAR(50) DEFAULT 'light',     -- Nooca qurxinta
    units VARCHAR(10) DEFAULT 'metric',    -- Nooca cabbirada
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);
```

---

## Backend API Endpoints / Goobaha Backend API

### Authentication / Galitaanka

#### POST `/backend/auth/signup.php`
**Purpose / Ujeedada**: Register new user / Isdiiwaangeli isticmaale cusub

**Request Body:**
```json
{
    "full_name": "Ahmed Ali",
    "email": "ahmed@example.com",
    "password": "password123"
}
```

**Response:**
```json
{
    "status": true,
    "message": "Registration successful"
}
```

#### POST `/backend/auth/login.php`
**Purpose / Ujeedada**: User login / Galitaanka isticmaalaha

**Request Body:**
```json
{
    "email": "ahmed@example.com",
    "password": "password123"
}
```

**Response:**
```json
{
    "status": true,
    "user": {
        "id": 1,
        "full_name": "Ahmed Ali",
        "email": "ahmed@example.com",
        "role": "user"
    }
}
```

### Weather / Cimilada

#### GET `/backend/weather/get_weather.php?city=London&country=UK`
**Purpose / Ujeedada**: Get weather data / Hel xogta cimilada

**Response:**
```json
{
    "status": true,
    "data": {
        "city": "London",
        "country": "GB",
        "temperature": 15,
        "feels_like": 14,
        "description": "clear sky",
        "icon": "01d",
        "humidity": 65,
        "wind_speed": 4.5,
        "pressure": 1013,
        "visibility": 10,
        "sunrise": 1607415768,
        "sunset": 1607448968
    }
}
```

### User Features / Goobaha Isticmaalayaasha

#### GET `/backend/user/get_favorites.php?user_id=1`
**Purpose / Ujeedada**: Get user favorites / Hel magaalooyinka aad jeceshahay

#### POST `/backend/user/add_favorite.php`
**Purpose / Ujeedada**: Add favorite / Ku dar magaalo aad jeceshahay

**Request Body:**
```json
{
    "user_id": 1,
    "city": "London",
    "country": "UK"
}
```

#### POST `/backend/user/remove_favorite.php`
**Purpose / Ujeedada**: Remove favorite / Ka saar magaalo aad jeceshahay

#### GET `/backend/user/get_search_history.php?user_id=1`
**Purpose / Ujeedada**: Get search history / Hel taariikhda raadinta

#### POST `/backend/user/save_search.php`
**Purpose / Ujeedada**: Save search / Keydso raadinta

### Admin Features / Goobaha Maamulaha

#### GET `/backend/admin/get_users.php`
**Purpose / Ujeedada**: Get all users / Hel dhammaan isticmaalayaasha

#### POST `/backend/admin/delete_user.php`
**Purpose / Ujeedada**: Delete user / Tirtir isticmaale

**Request Body:**
```json
{
    "user_id": 2
}
```

---

## Frontend Structure / Qaabka Frontend

### Main Files / Faylasha Muhiimka

#### `lib/main.dart`
**Purpose / Ujeedada**: Application entry point / Meesha ugu horaysa app-ka

#### `lib/app.dart`
**Purpose / Ujeedada**: Main app widget / Gabdhaha ugu weyn app-ka

#### `lib/screens/dashboard/dashboard_page.dart`
**Purpose / Ujeedada**: Main dashboard page / Bogga madasha ugu weyn

**Key Functions / Haamaha Muhiimka:**
- `searchWeather()` - Search for weather / Raadi cimilada
- `_loadFavorites()` - Load favorites / Soo deji magaalooyinka aad jeceshahay
- `_loadHistory()` - Load search history / Soo deji taariikhda raadinta
- `_toggleFavorite()` - Add/remove favorite / Ku dar/Ka saar magaalo aad jeceshahay
- `_loadUsers()` - Load users (admin only) / Soo deji isticmaalayaasha (admin kaliya)

#### `lib/services/weather_service.dart`
**Purpose / Ujeedada**: Weather API service / Adeega API-ga cimilada

#### `lib/services/auth_service.dart`
**Purpose / Ujeedada**: Authentication service / Adeega galitaanka

#### `lib/services/api_service.dart`
**Purpose / Ujeedada**: General API service / Adeega API-ga guud

---

## Installation & Setup / Rakibaadda & Dejinta

### Step 1: Database Setup / Dejinta Database-ka

1. Open phpMyAdmin / Furan phpMyAdmin
2. Create database `weather_app` / Samee database `weather_app`
3. Import `database_schema.sql` / Soo geli `database_schema.sql`

### Step 2: API Configuration / Dejinta API-ga

1. Get API key from [OpenWeatherMap](https://openweathermap.org/api)
2. Open `backend/config/api_config.php`
3. Replace `YOUR_API_KEY_HERE` with your key

**Af Soomaali:**
1. Hel API key-ga [OpenWeatherMap](https://openweathermap.org/api)
2. Furan `backend/config/api_config.php`
3. Bedel `YOUR_API_KEY_HERE` key-gaaga

### Step 3: Backend Configuration / Dejinta Backend-ka

Update `backend/config/database.php` if needed:
```php
$host = "localhost";
$db   = "weather_app";
$user = "root";
$pass = "";
```

### Step 4: Frontend Setup / Dejinta Frontend-ka

```bash
cd frontend/weather_app
flutter pub get
flutter run
```

### Step 5: Access Application / Helitaanka App-ka

- **Web**: `http://localhost/weather_api/` or Flutter web
- **Android Emulator**: `http://10.0.2.2/weather_api/backend`
- **Physical Device**: `http://YOUR_COMPUTER_IP/weather_api/backend`

---

## How It Works / Sidee U Shaqeeyaa

### User Flow / Socdaalka Isticmaalaha

1. **Guest User / Martida**
   - Opens app → Sees dashboard
   - Searches weather → Gets results
   - Can sign up or sign in

2. **Registered User / Isticmaale Diiwaangashan**
   - Signs in → Dashboard with user menu
   - Searches weather → Saved to history
   - Adds favorites → Stored in database
   - Views history → All past searches

3. **Admin User / Maamulaha**
   - Signs in as admin → Sees admin tab
   - Accesses admin panel → Manages users
   - Can delete users → Confirmation dialog
   - Has all regular user features

### Data Flow / Socdaalka Xogta

```
User Input → Frontend (Flutter) → API Request → Backend (PHP) → Database (MySQL)
                ↓
User Interface ← Frontend ← API Response ← Backend ← Database Query
```

### Authentication Flow / Socdaalka Galitaanka

1. User enters email/password
2. Frontend sends POST to `/auth/login.php`
3. Backend checks credentials in database
4. If valid, returns user data
5. Frontend saves user in SharedPreferences
6. User session maintained until logout

---

## User Guide / Tusmada Isticmaalaha

### Registration / Isdiiwaangelinta

1. Click "Sign Up" / Guji "Sign Up"
2. Fill in: Full Name, Email, Password / Buuxi: Magaca, Iimaylka, Lambarka sirta ah
3. Confirm password / Xaqiiji lambarka sirta ah
4. Click "SIGN UP" / Guji "SIGN UP"
5. Auto-login after registration / Si toos ah galitaanka kadib diiwaangelinta

### Login / Galitaanka

1. Click "Sign In" / Guji "Sign In"
2. Enter email and password / Gel iimaylka iyo lambarka sirta ah
3. Click "SIGN IN" / Guji "SIGN IN"
4. Redirected to dashboard / Loo geeyaa madasha

### Search Weather / Raadi Cimilada

1. Enter city name / Gel magaca magaalada
2. (Optional) Enter country / (Ikhtiyaari) Gel wadanka
3. Click "Search Weather" / Guji "Search Weather"
4. View results / Fiiri natiijooyinka

### Add Favorite / Ku Dar Magaalo Aad Jeceshahay

1. Search for weather / Raadi cimilada
2. Click heart icon (when logged in) / Guji calaamada wadnaha (marka la galay)
3. City saved to favorites / Magaalada loo keydiyey magaalooyinka aad jeceshahay

### View Favorites / Fiiri Magaalooyinka Aad Jeceshahay

1. Go to Favorites tab / Tag tab-ka "Favorites"
2. See all saved cities / Fiiri dhammaan magaalooyinka keydsan
3. Click to search again / Guji si aad mar kale u raadiso
4. Delete with trash icon / Tirtir adoo adeegsanaya calaamada bakhaarada

### View History / Fiiri Taariikhda

1. Go to History tab / Tag tab-ka "History"
2. See all past searches / Fiiri dhammaan raadintii hore
3. Click any item to search again / Guji wax kasta si aad mar kale u raadiso
4. Pull to refresh / Jiid si aad u cusboonaysiiso

---

## Admin Guide / Tusmada Maamulaha

### Admin Login / Galitaanka Maamulaha

- Email: `admin@weather.com`
- Password: `admin123` (change after first login)

### Admin Panel / Gudiga Maamulaha

1. Sign in as admin / Gal sida admin
2. See "Admin" tab in navigation / Fiiri tab-ka "Admin" navigation-ka
3. View all users / Fiiri dhammaan isticmaalayaasha
4. See user details: Name, Email, Role, Join Date / Fiiri faahfaahinta isticmaalaha: Magaca, Iimaylka, Goobaha, Taariikhda isku biiritaanka

### Delete User / Tirtir Isticmaale

1. Go to Admin Panel / Tag Gudiga Maamulaha
2. Find user to delete / Hel isticmaalaha la tirtiri doono
3. Click delete icon / Guji calaamada tirtirida
4. Confirm deletion / Xaqiiji tirtirida
5. User removed / Isticmaalaha waa la tirtiray

### User Roles / Goobaha Isticmaalayaasha

- **user**: Regular user / Isticmaale caadi ah
- **admin**: Administrator / Maamulaha

---

## Technical Details / Faahfaahinta Farsamada

### Backend Technologies / Teknoolojiyada Backend-ka
- PHP 7.4+
- MySQL
- PDO for database connections
- JSON API responses
- CORS enabled

### Frontend Technologies / Teknoolojiyada Frontend-ka
- Flutter SDK 3.9+
- Dart programming language
- SharedPreferences for local storage
- HTTP package for API calls
- Material Design

### Security Features / Goobaha Amniga

1. **Password Hashing** / Hash-ka Lambarka Sirta Ah
   - Passwords hashed with PHP's `password_hash()`
   - Never stored in plain text

2. **Prepared Statements** / Tirakoobyada Diyaarinta
   - All database queries use prepared statements
   - Prevents SQL injection

3. **Input Validation** / Xaqiijinta Gelitaanka
   - Frontend and backend validation
   - Email format checking
   - Required field validation

4. **CORS Headers** / Madaxaha CORS
   - Proper CORS configuration
   - Secure API access

---

## Troubleshooting / Xalinta Dhibaatooyinka

### Weather not loading / Cimilada ma soo baxayo
- Check API key in `backend/config/api_config.php`
- Verify OpenWeatherMap account is active
- Check internet connection

**Af Soomaali:**
- Hubi API key-ga `backend/config/api_config.php`
- Xaqiiji koontada OpenWeatherMap way firfircoon tahay
- Hubi xidhiidhka internetka

### Login not working / Galitaanka ma shaqaynayo
- Check database connection
- Verify user exists in database
- Use debug tool: `backend/debug_users.php`

### Database connection error / Qaladka Xidhiidhka Database-ka
- Ensure MySQL is running
- Check credentials in `backend/config/database.php`
- Verify database `weather_app` exists

### Flutter app not connecting / App-ka Flutter ma xidhiidhaynayo
- Check API base URL in `lib/config/constants.dart`
- For web: use `localhost`
- For Android emulator: use `10.0.2.2`
- For physical device: use computer's IP address

---

## File Structure / Qaabka Faylasha

### Backend Files / Faylasha Backend-ka
```
backend/
├── config/
│   ├── database.php           # Xidhiidhka database-ka
│   └── api_config.php         # Deejinta API key-ga
├── auth/
│   ├── login.php              # Galitaanka
│   └── signup.php             # Isdiiwaangelinta
├── user/
│   ├── get_favorites.php      # Helida magaalooyinka aad jeceshahay
│   ├── add_favorite.php       # Ku darida magaalo aad jeceshahay
│   ├── remove_favorite.php    # Ka saarida magaalo aad jeceshahay
│   ├── get_search_history.php # Helida taariikhda raadinta
│   └── save_search.php        # Keydsashada raadinta
├── weather/
│   └── get_weather.php        # Helida xogta cimilada
└── admin/
    ├── get_users.php          # Helida isticmaalayaasha
    └── delete_user.php        # Tirtirida isticmaalayaasha
```

### Frontend Files / Faylasha Frontend-ka
```
frontend/weather_app/lib/
├── main.dart                  # Meesha ugu horaysa app-ka
├── app.dart                   # Gabdhaha ugu weyn app-ka
├── config/
│   ├── constants.dart         # Dhararta joogta ah
│   └── theme.dart             # Nooca qurxinta
├── screens/
│   ├── auth/                  # Bogagga galitaanka
│   ├── dashboard/             # Bogga madasha
│   └── home/                  # Bogagga guriga
├── services/
│   ├── api_service.dart       # Adeega API-ga guud
│   ├── auth_service.dart      # Adeega galitaanka
│   └── weather_service.dart   # Adeega cimilada
└── widgets/                   # Gabdhaha UI
```

---

## Default Admin Account / Koontada Maamulaha Hore

- **Email / Iimaylka**: `admin@weather.com`
- **Password / Lambarka Sirta Ah**: `admin123`
- **Role / Goobaha**: `admin`

**Important / Muhiim ah**: Change password after first login! / Bedel lambarka sirta ah kadib galitaankii ugu horreeyey!

---

## API Response Format / Qaabka Jawaabta API-ga

All API endpoints return JSON in this format:
Dhammaan goobaha API-ga waxay soo celiyaan JSON qaabkan:

```json
{
    "status": true/false,
    "message": "Optional message",
    "data": { /* Response data */ }
}
```

### Success Response / Jawaabta Guulaysata
```json
{
    "status": true,
    "data": { /* Data */ }
}
```

### Error Response / Jawaabta Qaladka
```json
{
    "status": false,
    "message": "Error message"
}
```

---

## Development Notes / Xusuusta Horumarinta

### Adding New Features / Ku Darida Goobo Cusub

1. Backend: Create new PHP endpoint
2. Add to API service in Flutter
3. Update UI as needed
4. Test thoroughly

### Database Changes / Isbeddelada Database-ka

1. Update schema in `database_schema.sql`
2. Run migration on database
3. Update models if needed

### API Key Management / Maamulka API Key-ga

- Store API key in `backend/config/api_config.php`
- Never commit keys to version control
- Use environment variables in production

---

## Support & Contact / Taageerada & Xidhiidhka

For issues or questions:
Haddii aad dhibaatooyin ama su'aalo qabtid:

1. Check documentation / Fiiri dukumiintada
2. Review error logs / Dib u eeg taariikhda qaladka
3. Test with debug tools / Tijaabi adeegyada baadhista

---

## Version History / Taariikhda Nooca

- **v1.0.0** - Initial release with all features
- Full user management
- Weather search functionality
- Favorites system
- Search history
- Admin panel

---

## License / Liisansiga

This project is open source and available for personal and commercial use.

Mashruucani waa furan oo loo isticmaali karaa shakhsi ahaan iyo ganacsiga.

---

**End of Documentation / Dhamaadka Dukumiintada**

For PDF conversion, use tools like:
- Pandoc
- Markdown to PDF converters
- Online Markdown to PDF services

**Si loo beddelo PDF, isticmaal qalabka sida:**
- Pandoc
- Beddelayaasha Markdown ilaa PDF
- Adeegyada internetka Markdown ilaa PDF

