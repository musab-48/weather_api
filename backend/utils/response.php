<?php

function success($data = [], $message = "Success") {
    echo json_encode([
        "status" => true,
        "message" => $message,
        "data" => $data
    ]);
    exit;
}

function error($message = "Error", $code = 400) {
    http_response_code($code);
    echo json_encode([
        "status" => false,
        "message" => $message
    ]);
    exit;
}
