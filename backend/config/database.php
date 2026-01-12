<?php
/**
 * Database Configuration File / Faylka Deejinta Database-ka
 * Kani waa faylka uu database-ka loo dejiyo
 * This file sets up the database connection
 */

// Database Connection Settings / Deejinada Xidhiidhka Database-ka
$host = "localhost";      // Server-ka database-ka (server-ka MySQL-ka) / Database server (MySQL server)
$db   = "weather_app";    // Magaca database-ka / Database name
$user = "root";           // Isticmaalaha database-ka / Database username
$pass = "";               // Lambarka sirta ah database-ka / Database password

try {
    // Samee xidhiidhka database-ka iyadoo la adeegsanayo PDO / Create database connection using PDO
    $conn = new PDO(
        "mysql:host=$host;dbname=$db;charset=utf8",  // Connection string / Qoraalka xidhiidhka
        $user,                                         // Username / Magaca isticmaalaha
        $pass,                                         // Password / Lambarka sirta ah
        [PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION] // Muujinta qaladka haddii ay dhacdo / Error display if occurs
    );
} catch (PDOException $e) {
    // Haddii xidhiidhka database-ka qalad ku yeesho / If database connection fails
    http_response_code(500);  // Jawaabta HTTP 500 (qaladka server-ka) / HTTP 500 response (server error)
    echo json_encode(["status" => false, "message" => "DB connection failed"]);  // Soo diraha qaladka JSON-ka ah / Send error as JSON
    exit;  // Ka bax / Exit
}
