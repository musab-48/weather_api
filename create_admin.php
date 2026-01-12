<?php
// Script to create admin user with proper password hash
require_once "backend/config/database.php";

$admin_email = "admin@weather.com";
$admin_password = "admin123";
$admin_name = "Admin User";

// Check if admin already exists
$check = $conn->prepare("SELECT id FROM users WHERE email = ?");
$check->execute([$admin_email]);
$existing = $check->fetch();

if ($existing) {
    // Update existing admin password
    $hash = password_hash($admin_password, PASSWORD_DEFAULT);
    $stmt = $conn->prepare("
        UPDATE users 
        SET password = ?, role = 'admin', approved = 1 
        WHERE email = ?
    ");
    $stmt->execute([$hash, $admin_email]);
    echo "Admin password updated successfully!<br>";
    echo "Email: $admin_email<br>";
    echo "Password: $admin_password<br>";
} else {
    // Create new admin
    $hash = password_hash($admin_password, PASSWORD_DEFAULT);
    $stmt = $conn->prepare("
        INSERT INTO users (full_name, email, password, role, approved) 
        VALUES (?, ?, ?, 'admin', 1)
    ");
    $stmt->execute([$admin_name, $admin_email, $hash]);
    echo "Admin user created successfully!<br>";
    echo "Email: $admin_email<br>";
    echo "Password: $admin_password<br>";
}

echo "<br><a href='login.html'>Go to Login Page</a>";

