<?php
// Cookies de session plus sûrs (à faire AVANT session_start)
session_set_cookie_params([
    'httponly' => true,
    'secure'   => !empty($_SERVER['HTTPS']),
    'samesite' => 'Lax',
]);
session_start();
header('Content-Type: application/json; charset=utf-8');

// Fonction utilitaire : envoie une réponse JSON et arrête le script
function respond(array $data, int $code = 200)
{
    http_response_code($code);
    echo json_encode($data, JSON_UNESCAPED_UNICODE);
    exit;
}

function fail(string $message, int $code = 200)
{
    respond(['status' => 'error', 'message' => $message], $code);
}

// 1. Vérifier la méthode HTTP
if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    fail('Méthode non autorisée.', 405);
}

// 2. Vérifier les champs (et que ce sont bien des chaînes, pas des tableaux)
$email       = isset($_POST['email']) && is_string($_POST['email']) ? trim($_POST['email']) : '';
$password    = isset($_POST['password']) && is_string($_POST['password']) ? $_POST['password'] : '';
$school_code = isset($_POST['school_code']) && is_string($_POST['school_code']) ? trim($_POST['school_code']) : '';

if ($email === '' || $password === '') {
    fail('Veuillez saisir votre email et votre mot de passe.');
}

if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
    fail('Adresse email invalide.');
}

// 3. Connexion à la base de données
// CORRECTION : $conn n'était jamais défini. Adaptez le chemin vers votre fichier de connexion.
require_once __DIR__ . '/../assets/config.deploy.php';   // doit créer $conn = mysqli_connect(...)

if (!isset($conn) || !$conn) {
    fail('Erreur de connexion à la base de données.', 500);
}
mysqli_set_charset($conn, 'utf8mb4');

// Petite fonction pour éviter de répéter prepare/bind/execute/fetch
function fetchOne($conn, string $sql, string $types, array $params)
{
    $stmt = mysqli_prepare($conn, $sql);
    if (!$stmt) {
        error_log('SQL prepare error: ' . mysqli_error($conn));
        fail('Erreur interne.', 500);
    }
    mysqli_stmt_bind_param($stmt, $types, ...$params);
    mysqli_stmt_execute($stmt);
    $row = mysqli_fetch_assoc(mysqli_stmt_get_result($stmt));
    mysqli_stmt_close($stmt);
    return $row ?: null;
}

// Fonction qui crée la session (évite la duplication)
function startUserSession(array $user, ?string $schoolCode)
{
    session_regenerate_id(true);
    $_SESSION = [];                       // repartir d'une session propre
    $_SESSION['uid']         = $user['id'];
    $_SESSION['role']        = $user['role'];
    $_SESSION['school_id']   = $user['role'] === 'super_admin' ? null : $user['school_id'];
    $_SESSION['school_code'] = $schoolCode;
}

// ==========================================
// CAS 1 : SUPER ADMIN
// ==========================================
$superAdmin = fetchOne(
    $conn,
    "SELECT id, role, password_hash, school_id
     FROM users
     WHERE email = ? AND role = 'super_admin'
     LIMIT 1",
    's',
    [$email]
);

if ($superAdmin) {
    // CORRECTION : message générique (ne révèle pas que cet email est un super admin)
    if (!password_verify($password, $superAdmin['password_hash'])) {
        fail('Email ou mot de passe incorrect.');
    }
    startUserSession($superAdmin, null);
    respond(['status' => 'success', 'role' => 'super_admin']);
}

// ==========================================
// CAS 2 : AUTRES UTILISATEURS
// ==========================================
if ($school_code === '') {
    fail('Veuillez saisir le code de votre école.');
}

// 4. Vérifier l'école
$school = fetchOne(
    $conn,
    "SELECT id, school_code
     FROM schools
     WHERE school_code = ? AND status = 'active'
     LIMIT 1",
    's',
    [$school_code]
);

if (!$school) {
    fail('Code école invalide ou école inactive.');
}

// 5. Rechercher l'utilisateur dans CETTE école
$user = fetchOne(
    $conn,
    "SELECT id, role, password_hash, school_id
     FROM users
     WHERE email = ?
       AND school_id = ?
       AND role IN ('admin', 'owner', 'teacher', 'student', 'parent')
     LIMIT 1",
    'si',
    [$email, (int)$school['id']]
);

// 6. Vérifier le mot de passe
if (!$user || !password_verify($password, $user['password_hash'])) {
    fail('Email ou mot de passe incorrect pour cette école.');
}

// 7. Créer la session
startUserSession($user, $school['school_code']);

// 8. Retourner le résultat
respond(['status' => 'success', 'role' => $user['role']]);