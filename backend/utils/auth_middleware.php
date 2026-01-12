<?php

function requireAuth($user_id) {
    if (!$user_id) {
        http_response_code(401);
        echo json_encode([
            "status" => false,
            "message" => "Unauthorized"
        ]);
        exit;
    }
}
