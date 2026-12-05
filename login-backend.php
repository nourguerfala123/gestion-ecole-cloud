
<?php

// ==========================================
// 1. INITIALISATION
// ==========================================

session_start();

header('Content-Type: application/json; charset=utf-8');

// Éviter l'affichage des erreurs PHP dans la réponse JSON
ini_set('display_errors', '0');
error_reporting(E_ALL);


// ==========================================
// 2. VÉRIFIER LA MÉTHODE HTTP
// ==========================================

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {

    http_response_code(405);

    echo json_encode([
        'status' => 'error',
        'message' => 'Méthode non autorisée.'
    ]);

    exit;
}


// ==========================================
// 3. VÉRIFIER LES CHAMPS
// ==========================================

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


// ==========================================
// 4. CONNEXION À LA BASE DE DONNÉES
// ==========================================

$configFile = __DIR__ . '/assets/config.php';

if (!file_exists($configFile)) {
    $configFile = __DIR__ . '/assets/config.deploy.php';
}

if (!file_exists($configFile)) {

    http_response_code(500);

    echo json_encode([
        'status' => 'error',
        'message' => 'Fichier de configuration introuvable.'
    ]);

    exit;
}

require_once $configFile;

if (!isset($conn) || !$conn) {

    http_response_code(500);

    echo json_encode([
        'status' => 'error',
        'message' => 'Erreur de connexion à la base de données.'
    ]);

    exit;
}


// ==========================================
// 5. RÉCUPÉRER LES INFORMATIONS
// ==========================================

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

    http_response_code(500);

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


// ==========================================
// 6. AUTHENTIFICATION SUPER ADMIN
// ==========================================

if ($superAdmin) {

    // Vérifier le mot de passe
    if (!password_verify($password, $superAdmin['password_hash'])) {

        echo json_encode([
            'status' => 'error',
            'message' => 'Mot de passe incorrect.'
        ]);

        exit;
    }

    // Régénérer la session après authentification
    if (!session_regenerate_id(true)) {

        http_response_code(500);

        echo json_encode([
            'status' => 'error',
            'message' => 'Erreur lors de la création de la session.'
        ]);

        exit;
    }

    // Enregistrer les informations de session
    $_SESSION['uid'] = $superAdmin['id'];

    $_SESSION['role'] = 'super_admin';

    $_SESSION['school_id'] = null;

    $_SESSION['school_code'] = null;

    error_log("ROLE CONNECTE : super_admin");

    echo json_encode([
        'status' => 'success',
        'role' => 'super_admin'
    ]);

    exit;
}


// ==========================================
// CAS 2 : AUTRES UTILISATEURS
// ==========================================

// Le code école est obligatoire
if ($school_code === '') {

    echo json_encode([
        'status' => 'error',
        'message' => 'Veuillez saisir le code de votre école.'
    ]);

    exit;
}


// ==========================================
// 7. VÉRIFIER L'ÉCOLE
// ==========================================

$sqlSchool = "SELECT id, school_code
              FROM schools
              WHERE school_code = ?
              AND status = 'active'
              LIMIT 1";

$stmtSchool = mysqli_prepare($conn, $sqlSchool);

if (!$stmtSchool) {

    http_response_code(500);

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


// Vérifier si l'école existe
if (!$school) {

    echo json_encode([
        'status' => 'error',
        'message' => 'Code école invalide ou école inactive.'
    ]);

    exit;
}

$school_id = $school['id'];


// ==========================================
// 8. RECHERCHER L'UTILISATEUR
// ==========================================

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

    http_response_code(500);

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
// 9. VÉRIFIER LE MOT DE PASSE
// ==========================================

if (!$user || !password_verify($password, $user['password_hash'])) {

    echo json_encode([
        'status' => 'error',
        'message' => 'Email ou mot de passe incorrect pour cette école.'
    ]);

    exit;
}


// ==========================================
// 10. CRÉER LA SESSION
// ==========================================

if (!session_regenerate_id(true)) {

    http_response_code(500);

    echo json_encode([
        'status' => 'error',
        'message' => 'Erreur lors de la création de la session.'
    ]);

    exit;
}

$_SESSION['uid'] = $user['id'];

$_SESSION['role'] = $user['role'];

$_SESSION['school_id'] = $user['school_id'];

$_SESSION['school_code'] = $school['school_code'];


// ==========================================
// 11. RETOURNER LE RÉSULTAT
// ==========================================

error_log("ROLE CONNECTE : " . $user['role']);

echo json_encode([
    'status' => 'success',
    'role' => $user['role']
]);

exit;

?>
