<?php
/**
 * Login Endpoint / Goobaha Galitaanka
 * Kani waa endpoint-ka isticmaalayaasha u galitaanka
 * This endpoint handles user login
 */

// Set HTTP Headers / Deji Madaxaha HTTP-ka
header("Content-Type: application/json");  // Jawaabta waa JSON / Response is JSON
header("Access-Control-Allow-Origin: *");  // Ogolaanshaha CORS (waa loo baahan yahay Flutter) / CORS permission (needed for Flutter)
header("Access-Control-Allow-Methods: POST, OPTIONS");  // Ogolaanshaha POST iyo OPTIONS / Allow POST and OPTIONS
header("Access-Control-Allow-Headers: Content-Type");  // Ogolaanshaha madaxaha / Allow headers

// Handle preflight requests (CORS) / Qabsashada codsiyada preflight (CORS)
if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    http_response_code(200);  // Jawaabta 200 OK / 200 OK response
    exit;  // Ka bax / Exit
}

// Soo deji faylka database-ka / Include database file
require_once "../config/database.php";

// Soo qaado xogta galitaanka (JSON-ka) / Get login data (JSON)
$data = json_decode(file_get_contents("php://input"));

// Hubi in xogta la helay / Check if data is received
if (!$data || !isset($data->email) || !isset($data->password)) {
    echo json_encode(["status" => false, "message" => "Email and password are required"]);  // Iimaylka iyo lambarka sirta ah waa loo baahan yahay / Email and password are required
    exit;  // Ka bax / Exit
}

// Nadiifinta iimaylka (halka hoose iyo meelaha booska ah ka saar) / Clean email (lowercase and trim)
$email = strtolower(trim($data->email));
$password = $data->password;  // Soo qaado lambarka sirta ah / Get password

// Hubi in aysan uunayn / Check if not empty
if (empty($email) || empty($password)) {
    echo json_encode(["status" => false, "message" => "Email and password cannot be empty"]);  // Iimaylka iyo lambarka sirta ah ma noqon karaan madhan / Email and password cannot be empty
    exit;  // Ka bax / Exit
}

// Raadi isticmaalaha database-ka iyadoo la adeegsanayo email-ka / Find user in database using email
$stmt = $conn->prepare("SELECT * FROM users WHERE email=?");  // Diyaarinta SQL query-ga / Prepare SQL query
$stmt->execute([$email]);  // Fulinta query-ga / Execute query
$user = $stmt->fetch(PDO::FETCH_ASSOC);  // Soo qaado natiijada / Get result

// Haddii isticmaalaha la helin / If user not found
if (!$user) {
    echo json_encode(["status" => false, "message" => "Invalid email or password"]);  // Iimayl ama lambar sir ah qaldan / Invalid email or password
    exit;  // Ka bax / Exit
}

// Hubi lambarka sirta ah (waxaa la adeegsanayaa password_verify) / Verify password (using password_verify)
if (!password_verify($password, $user['password'])) {
    echo json_encode(["status" => false, "message" => "Invalid email or password"]);  // Lambarka sirta ah qaldan / Invalid password
    exit;  // Ka bax / Exit
}

// Jawaabta guulaysata - soo celi macluumaadka isticmaalaha / Success response - return user data
echo json_encode([
    "status" => true,  // Guulaysatay / Success
    "user" => [
        "id" => $user['id'],                    // ID-ga isticmaalaha / User ID
        "full_name" => $user['full_name'],      // Magaca buuxa / Full name
        "email" => $user['email'],              // Iimaylka / Email
        "role" => $user['role'] ?? 'user'       // Goobaha (user/admin) / Role (user/admin)
    ]
]);
