<?php
/**
 * Weather API Endpoint / Goobaha API-ga Cimilada
 * Kani waa endpoint-ka helitaanka xogta cimilada OpenWeatherMap-ka
 * This endpoint gets weather data from OpenWeatherMap API
 */

// Set HTTP Headers / Deji Madaxaha HTTP-ka
header("Content-Type: application/json");  // Jawaabta waa JSON / Response is JSON
header("Access-Control-Allow-Origin: *");  // Ogolaanshaha CORS / CORS permission
header("Access-Control-Allow-Methods: GET, POST, OPTIONS");  // Ogolaanshaha GET, POST iyo OPTIONS / Allow GET, POST and OPTIONS
header("Access-Control-Allow-Headers: Content-Type");  // Ogolaanshaha madaxaha / Allow headers

// Handle preflight requests (CORS) / Qabsashada codsiyada preflight (CORS)
if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    http_response_code(200);  // Jawaabta 200 OK / 200 OK response
    exit;  // Ka bax / Exit
}

// Soo deji faylasha loo baahan yahay / Include required files
require_once "../config/database.php";      // Faylka database-ka / Database file
require_once "../config/api_config.php";    // Faylka deejinta API key-ga / API config file

// Soo qaado API key-ga OpenWeatherMap-ka / Get OpenWeatherMap API key
$api_key = OPENWEATHER_API_KEY;

// Soo qaado magaalka iyo wadanka GET parameters-ka ka / Get city and country from GET parameters
$city = $_GET['city'] ?? '';        // Magaalka / City name
$country = $_GET['country'] ?? '';  // Wadanka (ikhtiyaari) / Country (optional)

// Hubi in magaca magaalada la siiyey / Check if city name is provided
if (empty($city)) {
    echo json_encode([
        "status" => false,
        "message" => "City name is required"  // Magaca magaalada waa loo baahan yahay / City name is required
    ]);
    exit;  // Ka bax / Exit
}

// Abuurada query string-ka (magaalka + wadanka) / Build query string (city + country)
$query = $city;  // Bilowga query-ga waa magaalka / Query starts with city
if (!empty($country)) {
    $query .= ',' . $country;  // Haddii wadanku jiro, ku dar wadanka / If country exists, add country
}

// URL-ka API-ga OpenWeatherMap-ka / OpenWeatherMap API URL
$url = "https://api.openweathermap.org/data/2.5/weather?q=" . urlencode($query) . "&appid=" . $api_key . "&units=metric";
// urlencode() waa nadiifinta URL-ka / urlencode() cleans the URL
// units=metric waa celsius / units=metric means celsius

// Samee codsi-ga cURL-ka (waa qalabka PHP-ka uu u wadayo HTTP requests) / Initialize cURL (PHP tool for HTTP requests)
$ch = curl_init();  // Bilowga cURL-ka / Initialize cURL
curl_setopt($ch, CURLOPT_URL, $url);  // Deji URL-ka / Set URL
curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);  // Soo celi jawaabta / Return response
curl_setopt($ch, CURLOPT_TIMEOUT, 10);  // Wakhtiga ugu badan 10 ilbiriqsi / Maximum time 10 seconds
curl_setopt($ch, CURLOPT_SSL_VERIFYPEER, false);  // Ha hubin SSL-ka (development only) / Don't verify SSL (development only)

// Samee codsi-ga API-ga / Make API request
$response = curl_exec($ch);  // Soo qaado jawaabta / Get response
$http_code = curl_getinfo($ch, CURLINFO_HTTP_CODE);  // Soo qaado nambarka HTTP-ka (200 = guulaysatay) / Get HTTP code (200 = success)
curl_close($ch);  // Xidh xidhiidhka / Close connection

// Haddii codsi-ga qalad ku yeesho (ma aha 200) / If request fails (not 200)
if ($http_code !== 200) {
    $error_data = json_decode($response, true);  // Fahamso qaladka / Decode error
    echo json_encode([
        "status" => false,
        "message" => $error_data['message'] ?? "Failed to fetch weather data"  // Qaladka ama fariinta qaladka caadiga ah / Error or default error message
    ]);
    exit;  // Ka bax / Exit
}

// Fahamso jawaabta JSON-ka ah / Decode JSON response
$weather_data = json_decode($response, true);

// Hubi in jawaabtu sax tahay / Check if response is valid
if (!$weather_data) {
    echo json_encode([
        "status" => false,
        "message" => "Invalid response from weather API"  // Jawaabta qaldan / Invalid response
    ]);
    exit;  // Ka bax / Exit
}

// Soo diraha jawaabta qurxoon / Format and send response
echo json_encode([
    "status" => true,  // Guulaysatay / Success
    "data" => [
        "city" => $weather_data['name'],                              // Magaalka / City name
        "country" => $weather_data['sys']['country'] ?? '',           // Wadanka / Country
        "temperature" => round($weather_data['main']['temp']),        // Heerkulka (celsius) / Temperature (celsius)
        "feels_like" => round($weather_data['main']['feels_like']),   // Heerkulka uu u dareemayo / Feels like temperature
        "description" => $weather_data['weather'][0]['description'],  // Sharaxaadka cimilada / Weather description
        "icon" => $weather_data['weather'][0]['icon'],                // Calaamada cimilada / Weather icon
        "humidity" => $weather_data['main']['humidity'],              // Qoynka hawada / Humidity percentage
        "wind_speed" => $weather_data['wind']['speed'] ?? 0,          // Xawaaraha dabaysha (m/s) / Wind speed (m/s)
        "pressure" => $weather_data['main']['pressure'],              // Cadaadiska hawada / Air pressure
        "visibility" => ($weather_data['visibility'] ?? 0) / 1000,    // Aragga (km) - loo beddelay ilaa km / Visibility (km) - converted to km
        "sunrise" => $weather_data['sys']['sunrise'],                 // Wakhtiga qorraxda soo baxdo (timestamp) / Sunrise time (timestamp)
        "sunset" => $weather_data['sys']['sunset'],                   // Wakhtiga qorraxda dhacdo (timestamp) / Sunset time (timestamp)
        "coord" => [
            "lat" => $weather_data['coord']['lat'],                   // Latitude (meesha u dhexaysa) / Latitude (location)
            "lon" => $weather_data['coord']['lon']                    // Longitude (meesha u dhexaysa) / Longitude (location)
        ]
    ]
]);

