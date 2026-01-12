<?php
/**
 * Get Favorites Endpoint / Goobaha Helida Magaalooyinka Aad Jeceshahay
 * Kani waa endpoint-ka helitaanka dhammaan magaalooyinka isticmaalaha uu jeceshahay
 * This endpoint gets all favorite cities for a user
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

// Raadi dhammaan magaalooyinka isticmaalaha uu jeceshahay database-ka / Find all favorite cities for user in database
$stmt = $conn->prepare("
    SELECT id, city, country, created_at
    FROM favorites
    WHERE user_id = ?
    ORDER BY created_at DESC
");  // Diyaarinta SQL query-ga (kala duwanaanshaha taariikhda) / Prepare SQL query (ordered by date)
$stmt->execute([$user_id]);  // Fulinta query-ga / Execute query

// Soo qaado dhammaan natiijooyinka / Get all results
$favorites = $stmt->fetchAll(PDO::FETCH_ASSOC);  // Soo qaado dhammaan magaalooyinka aad jeceshahay / Get all favorites

// Jawaabta guulaysata / Success response
echo json_encode([
    "status" => true,  // Guulaysatay / Success
    "favorites" => $favorites  // Liiska magaalooyinka aad jeceshahay / List of favorite cities
]);

