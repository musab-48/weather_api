<?php
/**
 * Get Search History Endpoint / Goobaha Helida Taariikhda Raadinta
 * Kani waa endpoint-ka helitaanka dhammaan raadintii hore ee isticmaalaha
 * This endpoint gets all search history for a user
 */

// Set HTTP Headers / Deji Madaxaha HTTP-ka
header("Content-Type: application/json");  // Jawaabta waa JSON / Response is JSON
header("Access-Control-Allow-Origin: *");  // Ogolaanshaha CORS / CORS permission
header("Access-Control-Allow-Methods: GET, OPTIONS");  // Ogolaanshaha GET iyo OPTIONS / Allow GET and OPTIONS
header("Access-Control-Allow-Headers: Content-Type");  // Ogolaanshaha madaxaha / Allow headers

// Handle preflight requests (CORS) / Qabsashada codsiyada preflight (CORS)
if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    http_response_code(200);  // Jawaabta 200 OK / 200 OK response
    exit;  // Ka bax / Exit
}

// Soo deji faylka database-ka / Include database file
require_once "../config/database.php";

// Soo qaado ID-ga isticmaalaha GET parameter-ka ka / Get user ID from GET parameter
$user_id = $_GET['user_id'] ?? null;

// Hubi in ID-ga isticmaalaha la siiyey / Check if user ID is provided
if (!$user_id) {
    echo json_encode([
        "status" => false,
        "message" => "User ID is required"  // ID-ga isticmaalaha waa loo baahan yahay / User ID is required
    ]);
    exit;  // Ka bax / Exit
}

// Raadi dhammaan raadintii hore ee isticmaalaha database-ka / Find all search history for user in database
$stmt = $conn->prepare("
    SELECT city, country, created_at
    FROM searches
    WHERE user_id = ?
    ORDER BY created_at DESC
    LIMIT 50
");  // Diyaarinta SQL query-ga (kala duwanaanshaha taariikhda, ugu badan 50) / Prepare SQL query (ordered by date, max 50)
$stmt->execute([$user_id]);  // Fulinta query-ga / Execute query

// Soo qaado dhammaan natiijooyinka / Get all results
$history = $stmt->fetchAll(PDO::FETCH_ASSOC);  // Soo qaado dhammaan taariikhda raadinta / Get all search history

// Jawaabta guulaysata / Success response
echo json_encode([
    "status" => true,  // Guulaysatay / Success
    "history" => $history  // Liiska taariikhda raadinta / List of search history
]);
