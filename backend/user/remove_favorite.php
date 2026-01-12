<?php
/**
 * Remove Favorite Endpoint / Goobaha Ka Saarida Magaalo Aad Jeceshahay
 * Kani waa endpoint-ka ka saarida magaalo magaalooyinka aad jeceshahay
 * This endpoint removes a city from user's favorites
 */

// Set HTTP Headers / Deji Madaxaha HTTP-ka
header("Content-Type: application/json");  // Jawaabta waa JSON / Response is JSON
header("Access-Control-Allow-Origin: *");  // Ogolaanshaha CORS / CORS permission
header("Access-Control-Allow-Methods: POST, DELETE, OPTIONS");  // Ogolaanshaha POST, DELETE iyo OPTIONS / Allow POST, DELETE and OPTIONS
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

// Tirtir magaalada magaalooyinka aad jeceshahay database-ka / Delete city from favorites database
$stmt = $conn->prepare("
    DELETE FROM favorites
    WHERE user_id = ? AND city = ?
");  // Diyaarinta SQL query-ga / Prepare SQL query
$stmt->execute([$data->user_id, $data->city]);  // Fulinta query-ga / Execute query

// Hubi in magaalada la tirtiray / Check if city was deleted
if ($stmt->rowCount() > 0) {
    // Jawaabta guulaysata - magaalada waa la tirtiray / Success response - city was deleted
    echo json_encode([
        "status" => true,
        "message" => "City removed from favorites"  // Magaalada waa laga saaray magaalooyinka aad jeceshahay / City removed from favorites
    ]);
} else {
    // Jawaabta qaladka - magaalada lama helin / Error response - city not found
    echo json_encode([
        "status" => false,
        "message" => "Favorite not found"  // Magaalada aad jeceshahay lama helin / Favorite not found
    ]);
}

