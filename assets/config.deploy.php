<?php
$host = getenv('MYSQLHOST');
$user = getenv('MYSQLUSER');
$password = getenv('MYSQLPASSWORD');
$database = getenv('MYSQLDATABASE');
$port = (int) getenv('MYSQLPORT');

$conn = mysqli_connect($host, $user, $password, $database, $port);

if (!$conn) {
    error_log("Erreur MySQL : " . mysqli_connect_error());
    die("Erreur de connexion à la base de données.");
}

mysqli_set_charset($conn, "utf8mb4");