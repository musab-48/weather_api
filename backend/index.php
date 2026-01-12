<?php
/**
 * Backend Index / Madasha Backend-ka
 * Kani waa endpoint-ka ugu horreeya backend-ka (test endpoint)
 * This is the main backend endpoint (test endpoint)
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

// Jawaabta backend-ka way shaqeynaysaa / Response that backend is running
echo json_encode([
    "status" => true,  // Guulaysatay / Success
    "message" => "Weather API backend is running"  // Backend-ka API-ga cimilada way shaqeynaysaa / Weather API backend is running
]);
