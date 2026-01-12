<?php
header("Content-Type: application/json");
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: GET, POST, OPTIONS");
header("Access-Control-Allow-Headers: Content-Type");

if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    http_response_code(200);
    exit;
}

require_once "../config/database.php";

$user_id = $_GET['user_id'] ?? null;

if (!$user_id) {
    echo json_encode([
        "status" => false,
        "message" => "User ID required"
    ]);
    exit;
}

$stmt = $conn->prepare("
    SELECT theme, units
    FROM preferences
    WHERE user_id = ?
    LIMIT 1
");
$stmt->execute([$user_id]);

$pref = $stmt->fetch(PDO::FETCH_ASSOC);

if (!$pref) {
    echo json_encode([
        "status" => true,
        "preferences" => [
            "theme" => "dark",
            "units" => "metric"
        ]
    ]);
    exit;
}

echo json_encode([
    "status" => true,
    "preferences" => $pref
]);
