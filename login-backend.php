<?php
session_start();
header('Content-Type: application/json; charset=utf-8');

// 1. Vérifier la méthode HTTP
if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    http_response_code(405);
    echo json_encode([
        'status' => 'error',
        'message' => 'Méthode non autorisée.'
    ]);
    exit;
}

// 2. Vérifier les champs
if (
    empty($_POST['email']) ||
    !isset($_POST['password']) ||
    $_POST['password'] === ''
) {
    echo json_encode([
        'status' => 'error',
        'message' => 'Veuillez saisir votre email et votre mot de passe.'
    ]);
    exit;
}

// 3. Connexion à la base de données
$configFile = __DIR__ . '/assets/config.php';

if (!file_exists($configFile)) {
    $configFile = __DIR__ . '/assets/config.deploy.php';
}

require_once $configFile;

if (!$conn) {
    echo json_encode([
        'status' => 'error',
        'message' => 'Erreur de connexion à la base de données.'
    ]);
    exit;
}

$email = trim($_POST['email']);
$password = $_POST['password'];
$school_code = trim($_POST['school_code'] ?? '');


// ==========================================
// CAS 1 : SUPER ADMIN
// ==========================================

$sql = "SELECT id, role, password_hash, school_id
        FROM users
        WHERE email = ?
        AND role = 'super_admin'
        LIMIT 1";

$stmt = mysqli_prepare($conn, $sql);

if (!$stmt) {
    echo json_encode([
        'status' => 'error',
        'message' => 'Erreur SQL.'
    ]);
    exit;
}

mysqli_stmt_bind_param($stmt, "s", $email);
mysqli_stmt_execute($stmt);

$result = mysqli_stmt_get_result($stmt);
$superAdmin = mysqli_fetch_assoc($result);

mysqli_stmt_close($stmt);

if ($superAdmin) {
    session_regenerate_id(true);

    if (!password_verify($password, $superAdmin['password_hash'])) {
        echo json_encode([
            'status' => 'error',
            'message' => 'Mot de passe incorrect.'
        ]);
        exit;
    }

    

    $_SESSION['uid'] = $superAdmin['id'];
    $_SESSION['role'] = 'super_admin';
    $_SESSION['school_id'] = null;
    $_SESSION['school_code'] = null;

    echo json_encode([
        'status' => 'success',
        'role' => 'super_admin'
    ]);
    exit;
}


// ==========================================
// CAS 2 : AUTRES UTILISATEURS
// ==========================================

// Le code école reste obligatoire pour les autres rôles.
if ($school_code === '') {
    echo json_encode([
        'status' => 'error',
        'message' => 'Veuillez saisir le code de votre école.'
    ]);
    exit;
}


// ==========================================
// 4. VÉRIFIER L'ÉCOLE
// ==========================================

$sqlSchool = "SELECT id, school_code
              FROM schools
              WHERE school_code = ?
              AND status = 'active'
              LIMIT 1";

$stmtSchool = mysqli_prepare($conn, $sqlSchool);

if (!$stmtSchool) {
    echo json_encode([
        'status' => 'error',
        'message' => 'Erreur lors de la vérification de l’école.'
    ]);
    exit;
}

mysqli_stmt_bind_param($stmtSchool, "s", $school_code);
mysqli_stmt_execute($stmtSchool);

$resultSchool = mysqli_stmt_get_result($stmtSchool);
$school = mysqli_fetch_assoc($resultSchool);

mysqli_stmt_close($stmtSchool);

if (!$school) {
    echo json_encode([
        'status' => 'error',
        'message' => 'Code école invalide ou école inactive.'
    ]);
    exit;
}

$school_id = $school['id'];


// ==========================================
// 5. RECHERCHER L'UTILISATEUR
// ==========================================

// CORRECTION : ajout du rôle parent
$sqlUser = "SELECT id, role, password_hash, school_id
            FROM users
            WHERE email = ?
            AND school_id = ?
            AND role IN (
                'admin',
                'owner',
                'teacher',
                'student',
                'parent'
            )
            LIMIT 1";

$stmtUser = mysqli_prepare($conn, $sqlUser);

if (!$stmtUser) {
    echo json_encode([
        'status' => 'error',
        'message' => 'Erreur lors de la vérification du compte.'
    ]);
    exit;
}

mysqli_stmt_bind_param($stmtUser, "si", $email, $school_id);
mysqli_stmt_execute($stmtUser);

$resultUser = mysqli_stmt_get_result($stmtUser);
$user = mysqli_fetch_assoc($resultUser);

mysqli_stmt_close($stmtUser);


// ==========================================
// 6. VÉRIFIER LE MOT DE PASSE
// ==========================================

if (!$user || !password_verify($password, $user['password_hash'])) {

    echo json_encode([
        'status' => 'error',
        'message' => 'Email ou mot de passe incorrect pour cette école.'
    ]);
    exit;
}


// ==========================================
// 7. CRÉER LA SESSION
// ==========================================

session_regenerate_id(true);

$_SESSION['uid'] = $user['id'];
$_SESSION['role'] = $user['role'];
$_SESSION['school_id'] = $user['school_id'];
$_SESSION['school_code'] = $school['school_code'];


// ==========================================
// 8. RETOURNER LE RÉSULTAT
// ==========================================
error_log("ROLE CONNECTE : " . $user['role']);

echo json_encode([
    'status' => 'success',
    'role' => $user['role']
]);

exit;
?>
