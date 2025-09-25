<?php
$host = "127.0.0.1";
$user = "root";
$pass = ""; // leave empty unless you set a MySQL root password
$db   = "laundrydb";

$conn = new mysqli($host, $user, $pass, $db);

if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}
?>
