<?php
$host = "localhost";
$user = "appuser";
$pass = "REDACTED_PASSWORD";
$db   = "app_pendaftaran";

$conn = new mysqli($host, $user, $pass, $db);
if ($conn->connect_error) {
    die("Koneksi database gagal: " . $conn->connect_error);
}
?>
