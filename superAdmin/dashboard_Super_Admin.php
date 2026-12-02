
<?php
session_start();
require_once '../assets/config.php';

// Vérification de la session
if (!isset($_SESSION['uid'])) {
    header("Location: ../index.php");
    exit();
}

// Vérification du rôle
$uid = $_SESSION['uid'];

$stmt = mysqli_prepare($conn,
    "SELECT role FROM users WHERE id = ?"
);
mysqli_stmt_bind_param($stmt, "s", $uid);
mysqli_stmt_execute($stmt);

$result = mysqli_stmt_get_result($stmt);
$user = mysqli_fetch_assoc($result);
mysqli_stmt_close($stmt);

if (!$user || $user['role'] !== 'super_admin') {
    header("Location: ../index.php");
    exit();
}

// Statistiques des écoles
$totalSchools = mysqli_fetch_assoc(
    mysqli_query($conn, "SELECT COUNT(*) AS total FROM schools")
)['total'];

$activeSchools = mysqli_fetch_assoc(
    mysqli_query($conn,
        "SELECT COUNT(*) AS total FROM schools WHERE status = 'active'")
)['total'];

$inactiveSchools = mysqli_fetch_assoc(
    mysqli_query($conn,
        "SELECT COUNT(*) AS total FROM schools WHERE status != 'active'")
)['total'];

// Nombre total des utilisateurs
$totalUsers = mysqli_fetch_assoc(
    mysqli_query($conn, "SELECT COUNT(*) AS total FROM users")
)['total'];
?>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Super Admin Dashboard</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
          rel="stylesheet">

    <style>
        body {
            background: #f4f6f9;
            font-family: Arial, sans-serif;
        }

        .sidebar {
            width: 250px;
            min-height: 100vh;
            background: #172554;
            color: white;
            position: fixed;
            padding: 25px 15px;
        }

        .sidebar h4 {
            margin-bottom: 35px;
            text-align: center;
        }

        .sidebar a {
            display: block;
            color: white;
            text-decoration: none;
            padding: 13px;
            border-radius: 8px;
            margin-bottom: 10px;
        }

        .sidebar a:hover,
        .sidebar a.active {
            background: #2563eb;
        }

        .main {
            margin-left: 250px;
            padding: 30px;
        }

        .stat-card {
            border: none;
            border-radius: 12px;
            padding: 20px;
            box-shadow: 0 3px 12px rgba(0,0,0,.06);
        }

        .stat-icon {
            font-size: 30px;
        }

        @media(max-width: 768px) {
            .sidebar {
                position: relative;
                width: 100%;
                min-height: auto;
            }

            .main {
                margin-left: 0;
            }
        }
    </style>
</head>

<body>

<!-- SIDEBAR -->
<div class="sidebar">

    <h4><i class="bi bi-mortarboard"></i> School Cloud</h4>

    <a href="dashboard.php" class="active">
        <i class="bi bi-speedometer2"></i>
        Dashboard
    </a>

    <a href="schools.php">
        <i class="bi bi-building"></i>
        Gestion des écoles
    </a>

    <a href="schools.php">
        <i class="bi bi-plus-circle"></i>
        Ajouter une école
    </a>

    <hr>

<a href="../owner_panel/logout.php">
    <i class="bi bi-box-arrow-right"></i>
    Déconnexion
</a>
</div>

<!-- MAIN CONTENT -->
<div class="main">

    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h2>Dashboard Super Admin</h2>
            <p class="text-muted">
                Bienvenue dans votre espace de gestion.
            </p>
        </div>

        <a href="schools.php?action=add" class="btn btn-primary">
            <i class="bi bi-plus-circle"></i>
            Ajouter une école
        </a>
    </div>

    <!-- STATISTICS -->
    <div class="row g-4">

        <div class="col-md-6 col-xl-3">
            <div class="card stat-card">
                <div class="d-flex justify-content-between">
                    <div>
                        <p class="text-muted">Total des écoles</p>
                        <h2><?= (int)$totalSchools ?></h2>
                    </div>
                    <i class="bi bi-building stat-icon text-primary"></i>
                </div>
            </div>
        </div>

        <div class="col-md-6 col-xl-3">
            <div class="card stat-card">
                <div class="d-flex justify-content-between">
                    <div>
                        <p class="text-muted">Écoles actives</p>
                        <h2><?= (int)$activeSchools ?></h2>
                    </div>
                    <i class="bi bi-check-circle stat-icon text-success"></i>
                </div>
            </div>
        </div>

        <div class="col-md-6 col-xl-3">
            <div class="card stat-card">
                <div class="d-flex justify-content-between">
                    <div>
                        <p class="text-muted">Écoles désactivées</p>
                        <h2><?= (int)$inactiveSchools ?></h2>
                    </div>
                    <i class="bi bi-x-circle stat-icon text-danger"></i>
                </div>
            </div>
        </div>

        <div class="col-md-6 col-xl-3">
            <div class="card stat-card">
                <div class="d-flex justify-content-between">
                    <div>
                        <p class="text-muted">Utilisateurs</p>
                        <h2><?= (int)$totalUsers ?></h2>
                    </div>
                    <i class="bi bi-people stat-icon text-info"></i>
                </div>
            </div>
        </div>

    </div>

    <!-- QUICK ACCESS -->
    <div class="card mt-5 p-4 border-0 shadow-sm">

        <h4>Gestion de la plateforme</h4>

        <p class="text-muted">
            Gérez les établissements scolaires de votre plateforme.
        </p>

        <div class="mt-3">
            <a href="schools.php" class="btn btn-primary">
                <i class="bi bi-building"></i>
                Consulter les écoles
            </a>
        </div>

    </div>

</div>

</body>
</html>
