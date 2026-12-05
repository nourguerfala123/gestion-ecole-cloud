
<?php

$required = [
    'MYSQLHOST',
    'MYSQLPORT',
    'MYSQLUSER',
    'MYSQLPASSWORD',
    'MYSQLDATABASE'
];

foreach ($required as $variable) {
    $value = getenv($variable);

    echo $variable . ': ' .
        (($value !== false && $value !== '') ? 'OK' : 'MANQUANTE') .
        '<br>';
}

$host = getenv('MYSQLHOST');
$port = (int) getenv('MYSQLPORT');
$user = getenv('MYSQLUSER');
$password = getenv('MYSQLPASSWORD');
$database = getenv('MYSQLDATABASE');

if (!$host || !$port || !$user || !$password || !$database) {
    die('Configuration MySQL incomplète.');
}

$conn = mysqli_connect($host, $user, $password, $database, $port);

if (!$conn) {
    die('Connexion MySQL impossible.');
}

mysqli_set_charset($conn, 'utf8mb4');
?>
