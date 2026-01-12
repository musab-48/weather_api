<?php
/**
 * Add Favorite Endpoint / Goobaha Ku Darida Magaalo Aad Jeceshahay
 * Kani waa endpoint-ka ku darida magaalo magaalooyinka aad jeceshahay
 * This endpoint adds a city to user's favorites
 */

// Set HTTP Headers / Deji Madaxaha HTTP-ka
header("Content-Type: application/json");  // Jawaabta waa JSON / Response is JSON
header("Access-Control-Allow-Origin: *");  // Ogolaanshaha CORS / CORS permission
header("Access-Control-Allow-Methods: POST, OPTIONS");  // Ogolaanshaha POST iyo OPTIONS / Allow POST and OPTIONS
header("Access-Control-Allow-Headers: Content-Type");  // Ogolaanshaha madaxaha / Allow headers

// Handle preflight requests (CORS) / Qabsashada codsiyada preflight (CORS)
if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    http_response_code(200);  // Jawaabta 200 OK / 200 OK response
    exit;  // Ka bax / Exit
}

// Soo deji faylka database-ka / Include database file
require_once "../config/database.php";

// Soo qaado xogta (JSON-ka) / Get data (JSON)
$data = json_decode(file_get_contents("php://input"));

// Hubi in ID-ga isticmaalaha iyo magaalka la siiyey / Check if user ID and city are provided
if (empty($data->user_id) || empty($data->city)) {
    echo json_encode([
        "status" => false,
        "message" => "User ID and city are required"  // ID-ga isticmaalaha iyo magaalka waa loo baahan yahay / User ID and city are required
    ]);
    exit;  // Ka bax / Exit
}

// Hubi in magaalada hore uusan jirin magaalooyinka aad jeceshahay / Check if city is already in favorites
$check = $conn->prepare("SELECT id FROM favorites WHERE user_id = ? AND city = ?");  // Diyaarinta SQL query-ga / Prepare SQL query
$check->execute([$data->user_id, $data->city]);  // Fulinta query-ga / Execute query

// Haddii magaalada hore uu jiro magaalooyinka aad jeceshahay / If city already exists in favorites
if ($check->fetch()) {
    echo json_encode([
        "status" => false,
        "message" => "City already in favorites"  // Magaalada hore uu jirey magaalooyinka aad jeceshahay / City already in favorites
    ]);
    exit;  // Ka bax / Exit
}

// Geli magaalada magaalooyinka aad jeceshahay database-ka / Insert city into favorites database
$stmt = $conn->prepare("
    INSERT INTO favorites (user_id, city, country)
    VALUES (?, ?, ?)
");  // Diyaarinta SQL query-ga / Prepare SQL query
$stmt->execute([
    $data->user_id,        // ID-ga isticmaalaha / User ID
    $data->city,           // Magaalka / City name
    $data->country ?? ''   // Wadanka (ikhtiyaari) / Country (optional)
]);  // Fulinta query-ga / Execute query

// Jawaabta guulaysata / Success response
echo json_encode([
    "status" => true,
    "message" => "City added to favorites"  // Magaalada waa lagu daray magaalooyinka aad jeceshahay / City added to favorites
]);

