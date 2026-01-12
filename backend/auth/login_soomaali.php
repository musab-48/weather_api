<?php
/**
 * Login Endpoint / Goobaha Galitaanka
 * Kani waa endpoint-ka isticmaalayaasha u galitaanka
 */

// CORS Headers / Madaxaha CORS (waa loo baahan yahay Flutter)
header("Content-Type: application/json");
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: POST, OPTIONS");
header("Access-Control-Allow-Headers: Content-Type");

// Handle preflight requests / Qabsashada codsiyada preflight
if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    http_response_code(200);
    exit;
}

require_once "../config/database.php";

// Soo qaado xogta galitaanka / Get login data
$data = json_decode(file_get_contents("php://input"));

// Hubi in xogta la helay / Check if data is received
if (!$data || !isset($data->email) || !isset($data->password)) {
    echo json_encode(["status" => false, "message" => "Email and password are required"]);
    exit;
}

// Nadiifinta iimaylka / Clean email
$email = strtolower(trim($data->email));
$password = $data->password;

// Hubi in aysan uunayn / Check if not empty
if (empty($email) || empty($password)) {
    echo json_encode(["status" => false, "message" => "Email and password cannot be empty"]);
    exit;
}

// Raadi isticmaalaha database-ka / Find user in database
$stmt = $conn->prepare("SELECT * FROM users WHERE email=?");
$stmt->execute([$email]);
$user = $stmt->fetch(PDO::FETCH_ASSOC);

// Haddii isticmaalaha la helin / If user not found
if (!$user) {
    echo json_encode(["status" => false, "message" => "Invalid email or password"]);
    exit;
}

// Hubi lambarka sirta ah / Verify password
if (!password_verify($password, $user['password'])) {
    echo json_encode(["status" => false, "message" => "Invalid email or password"]);
    exit;
}

// Jawaabta guulaysata / Success response
echo json_encode([
    "status" => true,
    "user" => [
        "id" => $user['id'],                    // ID-ga isticmaalaha / User ID
        "full_name" => $user['full_name'],      // Magaca buuxa / Full name
        "email" => $user['email'],              // Iimaylka / Email
        "role" => $user['role'] ?? 'user'       // Goobaha (user/admin) / Role
    ]
]);

