<?php
// Test script to debug login issues
require_once "backend/config/database.php";

header("Content-Type: text/html; charset=UTF-8");

echo "<h2>Testing Login System</h2>";

// Check what users exist
echo "<h3>All Users in Database:</h3>";
$stmt = $conn->query("SELECT id, full_name, email, role, approved, LEFT(password, 20) as password_hash FROM users");
$users = $stmt->fetchAll(PDO::FETCH_ASSOC);

echo "<table border='1' cellpadding='10'>";
echo "<tr><th>ID</th><th>Name</th><th>Email</th><th>Role</th><th>Approved</th><th>Password Hash (first 20 chars)</th></tr>";
foreach ($users as $user) {
    echo "<tr>";
    echo "<td>" . htmlspecialchars($user['id']) . "</td>";
    echo "<td>" . htmlspecialchars($user['full_name']) . "</td>";
    echo "<td>" . htmlspecialchars($user['email']) . "</td>";
    echo "<td>" . htmlspecialchars($user['role']) . "</td>";
    echo "<td>" . ($user['approved'] ? 'Yes' : 'No') . "</td>";
    echo "<td>" . htmlspecialchars($user['password_hash']) . "...</td>";
    echo "</tr>";
}
echo "</table>";

// Test password verification
echo "<h3>Testing Password Verification:</h3>";
$test_email = $_GET['email'] ?? 'admin@weather.com';
$test_password = $_GET['password'] ?? 'admin123';

echo "<form method='GET'>";
echo "Email: <input type='email' name='email' value='$test_email'><br><br>";
echo "Password: <input type='password' name='password' value='$test_password'><br><br>";
echo "<button type='submit'>Test Login</button>";
echo "</form>";

if (isset($_GET['email']) && isset($_GET['password'])) {
    echo "<hr><h4>Test Results:</h4>";
    
    $email = strtolower(trim($_GET['email']));
    $password = $_GET['password'];
    
    echo "Searching for email: <strong>" . htmlspecialchars($email) . "</strong><br>";
    
    $stmt = $conn->prepare("SELECT * FROM users WHERE email = ?");
    $stmt->execute([$email]);
    $user = $stmt->fetch(PDO::FETCH_ASSOC);
    
    if (!$user) {
        echo "<p style='color: red;'>❌ User not found with that email!</p>";
        echo "<p>Available emails: ";
        $all = $conn->query("SELECT email FROM users");
        while ($row = $all->fetch(PDO::FETCH_ASSOC)) {
            echo htmlspecialchars($row['email']) . " ";
        }
        echo "</p>";
    } else {
        echo "<p style='color: green;'>✅ User found!</p>";
        echo "Full Name: " . htmlspecialchars($user['full_name']) . "<br>";
        echo "Email: " . htmlspecialchars($user['email']) . "<br>";
        echo "Role: " . htmlspecialchars($user['role']) . "<br>";
        echo "Approved: " . ($user['approved'] ? 'Yes' : 'No') . "<br><br>";
        
        echo "Testing password verification...<br>";
        $password_match = password_verify($password, $user['password']);
        
        if ($password_match) {
            echo "<p style='color: green; font-weight: bold;'>✅ Password is CORRECT!</p>";
        } else {
            echo "<p style='color: red; font-weight: bold;'>❌ Password is INCORRECT!</p>";
            echo "Stored hash: " . htmlspecialchars(substr($user['password'], 0, 30)) . "...<br>";
            
            // Try to generate a new hash
            echo "<br><p>Try updating the password:</p>";
            $new_hash = password_hash($password, PASSWORD_DEFAULT);
            echo "<code>UPDATE users SET password = '$new_hash' WHERE email = '$email';</code>";
        }
    }
}

