<?php
/**
 * Signup Endpoint / Goobaha Isdiiwaangelinta
 * Kani waa endpoint-ka isticmaalayaasha u isdiiwaangelinta
 * This endpoint handles user registration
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

// Soo qaado xogta isdiiwaangelinta (JSON-ka) / Get registration data (JSON)
$data = json_decode(file_get_contents("php://input"));

// Hubi in dhammaan meelaha ay buuxaan / Check if all fields are filled
if (empty($data->full_name) || empty($data->email) || empty($data->password)) {
    echo json_encode(["status" => false, "message" => "All fields required"]);  // Dhammaan meelaha waa loo baahan yahay / All fields are required
    exit;  // Ka bax / Exit
}

// Nadiifinta iimaylka (halka hoose iyo meelaha booska ah ka saar) / Clean email (lowercase and trim)
$email = strtolower(trim($data->email));

// Hubi in iimaylka hore uusan jirin database-ka / Check if email already exists in database
$check = $conn->prepare("SELECT id FROM users WHERE email=?");  // Diyaarinta SQL query-ga / Prepare SQL query
$check->execute([$email]);  // Fulinta query-ga / Execute query

// Haddii iimaylka hore uu jiro / If email already exists
if ($check->fetch()) {
    echo json_encode(["status" => false, "message" => "Email already exists"]);  // Iimaylka hore uu jirey / Email already exists
    exit;  // Ka bax / Exit
}

// Hash lambarka sirta ah si loo keydiyo (ma keydno lambarka sirta ah ee asalka ah) / Hash password for storage (don't store plain password)
$hash = password_hash($data->password, PASSWORD_DEFAULT);  // Samee hash-ka lambarka sirta ah / Create password hash

// Goobaha isticmaalaha (caadiga ah waa 'user', laakiin waa noqon karaa 'admin') / User role (default is 'user', but can be 'admin')
$role = $data->role ?? 'user';  // Haddii goobaha la siin waayo, waa 'user' / If role not provided, default to 'user'

// Geli macluumaadka isticmaalaha cusub database-ka / Insert new user data into database
$stmt = $conn->prepare("
    INSERT INTO users (full_name, email, password, approved, role)
    VALUES (?, ?, ?, 1, ?)
");  // Diyaarinta SQL query-ga / Prepare SQL query
$stmt->execute([$data->full_name, $email, $hash, $role]);  // Fulinta query-ga / Execute query
// approved = 1 waa la dhignaayo (ma ahan in admin oggolaado) / approved = 1 is set (no admin approval needed)

// Jawaabta guulaysata / Success response
echo json_encode(["status" => true, "message" => "Registration successful"]);  // Isdiiwaangelinta waa guulaysatay / Registration successful
