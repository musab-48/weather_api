<?php
/**
 * Approve User Endpoint (Admin) / Goobaha Oggolaanshaha Isticmaalaha (Maamulaha)
 * Kani waa endpoint-ka cusbooneeynta isticmaalaha (admin kaliya)
 * This endpoint updates user approval status (admin only)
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

// Cusbooneeyi oggolaanshaha isticmaalaha database-ka / Update user approval status in database
$stmt = $conn->prepare("
    UPDATE users
    SET approved = ?
    WHERE id = ?
");  // Diyaarinta SQL query-ga / Prepare SQL query
$approved = isset($data->approved) ? (int)$data->approved : 1;  // Oggolaanshaha (1 = oggolaaday, 0 = sugaya) / Approval status (1 = approved, 0 = pending)
$stmt->execute([$approved, $data->user_id]);  // Fulinta query-ga / Execute query

// Jawaabta guulaysata / Success response
echo json_encode([
    "status" => true,
    "message" => "User updated successfully"  // Isticmaalaha waa la cusbooneeyey / User updated successfully
]);
