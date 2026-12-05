<?php

// ==========================================
// 1. CONFIGURATION DE LA BASE DE DONNEES
// ==========================================

if (getenv('MYSQLHOST')) {

    // Railway
    $server = getenv('MYSQLHOST');
    $user = getenv('MYSQLUSER');
    $password = getenv('MYSQLPASSWORD');
    $db = getenv('MYSQLDATABASE');
    $port = (int) (getenv('MYSQLPORT') ?: 3306);

} elseif (getenv('DOCKER_ENV') === 'true') {

    // Docker
    $server = "db";
    $user = "ecole_user";
    $password = "ecole_password_change_me";
    $db = "gestion_ecole_cloud";
    $port = 3306;

} else {

    // XAMPP
    $server = "localhost";
    $user = "root";
    $password = "";
    $db = "gestion_ecole_cloud";
    $port = 3306;
}

// ==========================================
// 2. CONNEXION MYSQL
// ==========================================

mysqli_report(MYSQLI_REPORT_OFF);

$conn = mysqli_connect(
    $server,
    $user,
    $password,
    $db,
    $port
);

if (!$conn) {

    error_log("Erreur MySQL : " . mysqli_connect_error());

    http_response_code(500);

    die("Erreur de connexion à la base de données.");
}

// ==========================================
// 3. ENCODAGE
// ==========================================

mysqli_set_charset($conn, "utf8mb4");

