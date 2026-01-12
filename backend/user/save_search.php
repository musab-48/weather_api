<?php
/**
 * Save Search Endpoint / Goobaha Keydsashada Raadinta
 * Kani waa endpoint-ka keydsashada raadinta isticmaalaha taariikhda
 * This endpoint saves a user's search to history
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

// Geli raadinta taariikhda database-ka / Insert search into history database
$stmt = $conn->prepare("
    INSERT INTO searches (user_id, city, country)
    VALUES (?, ?, ?)
");  // Diyaarinta SQL query-ga / Prepare SQL query
$stmt->execute([
    $data->user_id,        // ID-ga isticmaalaha / User ID
    $data->city,           // Magaalka la raadiyey / Searched city
    $data->country ?? ''   // Wadanka (ikhtiyaari) / Country (optional)
]);  // Fulinta query-ga / Execute query

// Jawaabta guulaysata / Success response
echo json_encode(["status" => true, "message" => "Search saved"]);  // Raadinta waa la keydiyey / Search saved
