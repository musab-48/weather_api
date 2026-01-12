<?php
header("Content-Type: application/json");
require_once "../config/database.php";

$data = json_decode(file_get_contents("php://input"));

$stmt = $conn->prepare("SELECT approved FROM users WHERE email=?");
$stmt->execute([$data->email]);

$row = $stmt->fetch(PDO::FETCH_ASSOC);

echo json_encode(["approved" => (bool)$row['approved']]);
