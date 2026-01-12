<?php
/**
 * Delete User Endpoint (Admin) / Goobaha Tirtirida Isticmaalaha (Maamulaha)
 * Kani waa endpoint-ka tirtirida isticmaalaha (admin kaliya)
 * This endpoint deletes a user and all related data (admin only)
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

// Hubi in ID-ga isticmaalaha la siiyey / Check if user ID is provided
if (empty($data->user_id)) {
    echo json_encode([
        "status" => false,
        "message" => "User ID is required"  // ID-ga isticmaalaha waa loo baahan yahay / User ID is required
    ]);
    exit;  // Ka bax / Exit
}

// Tirtir xogta isticmaalaha la xiriira (marka hore) / Delete user's related data first
$conn->prepare("DELETE FROM favorites WHERE user_id = ?")->execute([$data->user_id]);    // Tirtir magaalooyinka aad jeceshahay / Delete favorites
$conn->prepare("DELETE FROM searches WHERE user_id = ?")->execute([$data->user_id]);     // Tirtir taariikhda raadinta / Delete search history
$conn->prepare("DELETE FROM preferences WHERE user_id = ?")->execute([$data->user_id]);  // Tirtir doorashooyinka / Delete preferences

// Tirtir isticmaalaha / Delete user
$stmt = $conn->prepare("DELETE FROM users WHERE id = ?");  // Diyaarinta SQL query-ga / Prepare SQL query
$stmt->execute([$data->user_id]);  // Fulinta query-ga / Execute query

// Jawaabta guulaysata / Success response
echo json_encode([
    "status" => true,
    "message" => "User deleted successfully"  // Isticmaalaha waa la tirtiray / User deleted successfully
]);

