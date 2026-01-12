<?php
/**
 * Database Configuration / Deejinta Database-ka
 * Kani waa faylka uu database-ka loo dejiyo
 */

// Database Settings / Deejinada Database-ka
$host = "localhost";      // Server-ka database-ka / Database server
$db   = "weather_app";    // Magaca database-ka / Database name
$user = "root";           // Isticmaalaha database-ka / Database user
$pass = "";               // Lambarka sirta ah database-ka / Database password

try {
    // Xidhiidhka database-ka / Database connection
    $conn = new PDO(
        "mysql:host=$host;dbname=$db;charset=utf8",
        $user,
        $pass,
        [PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION]  // Muujinta qaladka / Error display
    );
} catch (PDOException $e) {
    // Haddii xidhiidhku qalad ku yeesho / If connection fails
    http_response_code(500);
    echo json_encode(["status" => false, "message" => "DB connection failed"]);
    exit;
}

