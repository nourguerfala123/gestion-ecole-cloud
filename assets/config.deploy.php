
<?php

$host = getenv('MYSQLHOST');
$port = (int) getenv('MYSQLPORT');
$user = getenv('MYSQLUSER');
$password = getenv('MYSQLPASSWORD');
$database = getenv('MYSQLDATABASE');

if (!$host || !$port || !$user || !$password || !$database) {
    error_log("Configuration MySQL incomplète.");
    die("Erreur de configuration de la base de données.");
}

$conn = mysqli_connect(
    $host,
    $user,
    $password,
    $database,
    $port
);

if (!$conn) {
    error_log("Erreur de connexion MySQL : " . mysqli_connect_error());
    die("Erreur de connexion à la base de données.");
}

mysqli_set_charset($conn, 'utf8mb4');
