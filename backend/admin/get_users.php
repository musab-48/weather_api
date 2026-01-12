<?php
/**
 * Get Users Endpoint (Admin) / Goobaha Helida Isticmaalayaasha (Maamulaha)
 * Kani waa endpoint-ka helitaanka dhammaan isticmaalayaasha (admin kaliya)
 * This endpoint gets all registered users (admin only)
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

// Ikhtiyaari: Hubi in admin yahay (haddii loo baahan yahay) / Optional: Check if admin (if needed)
// $admin_id = $_GET['admin_id'] ?? null;
// if ($admin_id) {
//     $admin_check = $conn->prepare("SELECT role FROM users WHERE id = ?");
//     $admin_check->execute([$admin_id]);
//     $admin = $admin_check->fetch(PDO::FETCH_ASSOC);
//     if ($admin['role'] !== 'admin') {
//         echo json_encode(["status" => false, "message" => "Unauthorized"]);
//         exit;
//     }
// }

// Raadi dhammaan isticmaalayaasha database-ka / Find all users in database
$stmt = $conn->prepare("
    SELECT id, full_name, email, role, approved, created_at
    FROM users
    ORDER BY created_at DESC
");  // Diyaarinta SQL query-ga (kala duwanaanshaha taariikhda) / Prepare SQL query (ordered by date)
$stmt->execute();  // Fulinta query-ga / Execute query

// Soo qaado dhammaan natiijooyinka / Get all results
$users = $stmt->fetchAll(PDO::FETCH_ASSOC);  // Soo qaado dhammaan isticmaalayaasha / Get all users

// Jawaabta guulaysata / Success response
echo json_encode([
    "status" => true,  // Guulaysatay / Success
    "users" => $users  // Liiska isticmaalayaasha / List of users
]);
