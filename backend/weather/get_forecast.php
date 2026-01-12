<?php
/**
 * Weather Forecast API Endpoint / Goobaha API-ga Waqtiga Hore ee Cimilada
 * Kani waa endpoint-ka helitaanka xogta wagtiga hore ee cimilada OpenWeatherMap-ka (5 maalmood)
 * This endpoint gets weather forecast data from OpenWeatherMap API (5 days)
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

// URL-ka API-ga OpenWeatherMap-ka (forecast - 5 maalmood / 5 days) / OpenWeatherMap API URL (forecast - 5 days)
$url = "https://api.openweathermap.org/data/2.5/forecast?q=" . urlencode($query) . "&appid=" . $api_key . "&units=metric";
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
        "message" => $error_data['message'] ?? "Failed to fetch forecast data"  // Qaladka ama fariinta qaladka caadiga ah / Error or default error message
    ]);
    exit;  // Ka bax / Exit
}

// Fahamso jawaabta JSON-ka ah / Decode JSON response
$forecast_data = json_decode($response, true);

// Hubi in jawaabtu sax tahay / Check if response is valid
if (!$forecast_data || !isset($forecast_data['list'])) {
    echo json_encode([
        "status" => false,
        "message" => "Invalid response from weather API"  // Jawaabta qaldan / Invalid response
    ]);
    exit;  // Ka bax / Exit
}

// Habee xogta forecast-ka (maalmo ahaan) / Format forecast data (by days)
$city_name = $forecast_data['city']['name'] ?? $city;  // Magaca magaalada / City name
$country_code = $forecast_data['city']['country'] ?? '';  // Koodhka wadanka / Country code
$forecast_list = $forecast_data['list'];  // Liiska forecast-ka / Forecast list

// Abuurida liiska maalmaha (5 maalmood) / Build list of days (5 days)
$daily_forecast = [];  // Liiska maalmo ahaan / List by days
$current_date = '';  // Taariikhda hadda / Current date

foreach ($forecast_list as $item) {
    $date = date('Y-m-d', $item['dt']);  // Taariikhda (maalmo) / Date (day)
    
    // Haddii taariikhdu ay tahay mid cusub, ku dar maalinta cusub / If date is new, add new day
    if ($date !== $current_date) {
        $current_date = $date;
        
        // Raadi heerkulka ugu dheereeyey iyo ugu hooseeyey maalinta / Find highest and lowest temperature of the day
        $day_temps = [];
        foreach ($forecast_list as $day_item) {
            if (date('Y-m-d', $day_item['dt']) === $date) {
                $day_temps[] = $day_item['main']['temp'];
            }
        }
        
        $max_temp = max($day_temps);  // Heerkulka ugu dheereeyey / Highest temperature
        $min_temp = min($day_temps);  // Heerkulka ugu hooseeyey / Lowest temperature
        
        // Ku dar maalinta cusub / Add new day
        $daily_forecast[] = [
            "date" => $date,  // Taariikhda / Date
            "day_name" => date('l', $item['dt']),  // Magaca maalinta (e.g., Monday) / Day name
            "max_temp" => round($max_temp),  // Heerkulka ugu dheereeyey / Maximum temperature
            "min_temp" => round($min_temp),  // Heerkulka ugu hooseeyey / Minimum temperature
            "description" => $item['weather'][0]['description'],  // Sharaxaadka cimilada / Weather description
            "icon" => $item['weather'][0]['icon'],  // Calaamada cimilada / Weather icon
            "humidity" => $item['main']['humidity'],  // Qoynka hawada / Humidity
            "wind_speed" => $item['wind']['speed'] ?? 0,  // Xawaaraha dabaysha / Wind speed
        ];
        
        // Haddii aad heshay 5 maalmood, jooji / If we got 5 days, stop
        if (count($daily_forecast) >= 5) {
            break;
        }
    }
}

// Soo diraha jawaabta qurxoon / Format and send response
echo json_encode([
    "status" => true,  // Guulaysatay / Success
    "data" => [
        "city" => $city_name,  // Magaalka / City name
        "country" => $country_code,  // Wadanka / Country
        "forecast" => $daily_forecast  // Liiska forecast-ka (5 maalmood) / Forecast list (5 days)
    ]
]);

