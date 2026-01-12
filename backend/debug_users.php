<?php
// Simple debug script to check users
require_once "config/database.php";

header("Content-Type: text/html; charset=UTF-8");
?>
<!DOCTYPE html>
<html>
<head>
    <title>Debug Users</title>
    <style>
        body { font-family: Arial; padding: 20px; background: #f5f5f5; }
        table { background: white; border-collapse: collapse; width: 100%; margin: 20px 0; }
        th, td { padding: 10px; border: 1px solid #ddd; text-align: left; }
        th { background: #4A90E2; color: white; }
        .test-form { background: white; padding: 20px; margin: 20px 0; border-radius: 8px; }
        input { padding: 8px; margin: 5px; width: 200px; }
        button { padding: 10px 20px; background: #4A90E2; color: white; border: none; cursor: pointer; }
        .success { color: green; font-weight: bold; }
        .error { color: red; font-weight: bold; }
    </style>
</head>
<body>
    <h1>User Debug Tool</h1>
    
    <h2>All Users:</h2>
    <?php
    $stmt = $conn->query("SELECT id, full_name, email, role, approved, created_at FROM users ORDER BY id");
    $users = $stmt->fetchAll(PDO::FETCH_ASSOC);
    
    if (empty($users)) {
        echo "<p>No users found in database.</p>";
    } else {
        echo "<table>";
        echo "<tr><th>ID</th><th>Name</th><th>Email</th><th>Role</th><th>Approved</th><th>Created</th></tr>";
        foreach ($users as $user) {
            echo "<tr>";
            echo "<td>{$user['id']}</td>";
            echo "<td>{$user['full_name']}</td>";
            echo "<td>{$user['email']}</td>";
            echo "<td>{$user['role']}</td>";
            echo "<td>" . ($user['approved'] ? 'Yes' : 'No') . "</td>";
            echo "<td>{$user['created_at']}</td>";
            echo "</tr>";
        }
        echo "</table>";
    }
    ?>
    
    <div class="test-form">
        <h2>Test Login:</h2>
        <form method="GET">
            <input type="email" name="test_email" placeholder="Email" required>
            <input type="password" name="test_password" placeholder="Password" required>
            <button type="submit">Test Login</button>
        </form>
        
        <?php
        if (isset($_GET['test_email']) && isset($_GET['test_password'])) {
            $email = strtolower(trim($_GET['test_email']));
            $password = $_GET['test_password'];
            
            $stmt = $conn->prepare("SELECT * FROM users WHERE email = ?");
            $stmt->execute([$email]);
            $user = $stmt->fetch(PDO::FETCH_ASSOC);
            
            if (!$user) {
                echo "<p class='error'>❌ User not found!</p>";
            } else {
                echo "<p class='success'>✅ User found: {$user['full_name']}</p>";
                
                if (password_verify($password, $user['password'])) {
                    echo "<p class='success'>✅ Password is CORRECT!</p>";
                } else {
                    echo "<p class='error'>❌ Password is WRONG!</p>";
                    echo "<p>To fix: Run this SQL in phpMyAdmin:</p>";
                    $new_hash = password_hash($password, PASSWORD_DEFAULT);
                    echo "<code>UPDATE users SET password = '$new_hash' WHERE email = '$email';</code>";
                }
            }
        }
        ?>
    </div>
    
    <div class="test-form">
        <h2>Quick Fix - Reset User Password:</h2>
        <form method="GET">
            <input type="email" name="reset_email" placeholder="User Email" required>
            <input type="password" name="new_password" placeholder="New Password" required>
            <button type="submit" name="reset">Reset Password</button>
        </form>
        
        <?php
        if (isset($_GET['reset']) && isset($_GET['reset_email']) && isset($_GET['new_password'])) {
            $email = strtolower(trim($_GET['reset_email']));
            $new_password = $_GET['new_password'];
            
            $hash = password_hash($new_password, PASSWORD_DEFAULT);
            $stmt = $conn->prepare("UPDATE users SET password = ? WHERE email = ?");
            $stmt->execute([$hash, $email]);
            
            if ($stmt->rowCount() > 0) {
                echo "<p class='success'>✅ Password reset successful for: $email</p>";
                echo "<p>New password: <strong>$new_password</strong></p>";
            } else {
                echo "<p class='error'>❌ User not found!</p>";
            }
        }
        ?>
    </div>
</body>
</html>

