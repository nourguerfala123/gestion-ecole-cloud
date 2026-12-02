
<?php
session_start();

require_once '../assets/config.php';

// Vérifier si le parent est connecté
if (
    !isset($_SESSION['uid']) ||
    !isset($_SESSION['role']) ||
    strtolower($_SESSION['role']) !== 'parent'
) {
    header("Location: ../index.php");
    exit();
}

$parent_id = $_SESSION['uid'];

// Récupérer les enfants associés au parent
$sql = "SELECT
            s.id,
            s.fname,
            s.lname,
            s.`class` AS student_class,
            s.section,
            s.image,
            s.gender,
            ps.relation
        FROM parent_students ps
        INNER JOIN students s ON ps.student_id = s.id
        WHERE ps.parent_id = ?
        ORDER BY s.fname ASC";

$stmt = $conn->prepare($sql);

if (!$stmt) {
    die("Erreur SQL : " . htmlspecialchars($conn->error));
}

$stmt->bind_param("s", $parent_id);
$stmt->execute();

$result = $stmt->get_result();

$children = [];

while ($row = $result->fetch_assoc()) {
    $children[] = $row;
}

$total_children = count($children);

$stmt->close();
?>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Parent Dashboard</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
</head>

<body class="bg-light">

<nav class="navbar navbar-dark bg-primary px-4">
    <span class="navbar-brand">Espace Parent</span>
    <a href="logout.php" class="btn btn-light btn-sm">Déconnexion</a>
</nav>

<div class="container py-4">

    <h2 class="mb-4">Bienvenue dans votre espace parent</h2>

    <div class="row g-3 mb-4">

<div class="row g-3 mb-4">

    <!-- Nombre d'enfants -->
    <div class="col-md-3">
        <div class="card shadow-sm border-0 h-100">
            <div class="card-body">
                <i class="bi bi-people fs-2 text-primary"></i>
                <h6 class="mt-2">Nombre d'enfants</h6>
                <h2><?= $total_children ?></h2>
            </div>
        </div>
    </div>

    <!-- Notes -->
    <div class="col-md-3">
        <div class="card shadow-sm border-0 h-100">
            <div class="card-body">
                <i class="bi bi-mortarboard fs-2 text-success"></i>
                <h6 class="mt-2">Notes et résultats</h6>
                <a href="parent_marks.php" class="btn btn-success btn-sm mt-2">
                    Consulter les notes
                </a>
            </div>
        </div>
    </div>
       <!-- consulter les annonces -->
    <div class="col-md-3">
        <div class="card shadow-sm border-0 h-100">
            <div class="card-body">
                <i class="bi bi-mortarboard fs-2 text-success"></i>
                <h6 class="mt-2">Consulter les annonces</h6>
                <a href="parent_notes.php".php" class="btn btn-success btn-sm mt-2">
                    Consulter les annonces
                </a>
            </div>
        </div>
    </div>


    <!-- Présences -->
    <div class="col-md-3">
        <div class="card shadow-sm border-0 h-100">
            <div class="card-body">
                <i class="bi bi-calendar-check fs-2 text-warning"></i>
                <h6 class="mt-2">Présences et absences</h6>
                <a href="parent_attendance.php" class="btn btn-warning btn-sm mt-2">
                    Consulter les présences
                </a>
            </div>
        </div>
    </div>

    <!-- Emploi du temps -->
    <div class="col-md-3">
        <div class="card shadow-sm border-0 h-100">
            <div class="card-body">
                <i class="bi bi-calendar-week fs-2 text-info"></i>
                <h6 class="mt-2">Emploi du temps</h6>
                <a href="parent_timetable.php" class="btn btn-info btn-sm mt-2">
                    Voir l'emploi du temps
                </a>
            </div>
        </div>
    </div>

</div>




    <div class="card shadow-sm border-0">
        <div class="card-body">

            <div class="d-flex justify-content-between align-items-center mb-3">
                <h5>Mes enfants</h5>
                <a href="children.php" class="btn btn-primary btn-sm">
                    Voir tous les enfants
                </a>
            </div>

            <?php if ($total_children > 0): ?>

                <div class="table-responsive">
                    <table class="table table-striped align-middle">
                        <thead>
                            <tr>
                                <th>Nom</th>
                                <th>Identifiant</th>
                                <th>Classe</th>
                                <th>Section</th>
                                <th>Relation</th>
                            </tr>
                        </thead>

                        <tbody>
                        <?php foreach ($children as $child): ?>
                            <tr>
                                <td>
                                    <?= htmlspecialchars($child['fname'] . ' ' . $child['lname']) ?>
                                </td>
                                <td><?= htmlspecialchars($child['id']) ?></td>
                                <td><?= htmlspecialchars($child['student_class'] ?? '') ?></td>
                                <td><?= htmlspecialchars($child['section'] ?? '') ?></td>
                                <td><?= htmlspecialchars($child['relation']) ?></td>
                            </tr>
                        <?php endforeach; ?>
                        </tbody>
                    </table>
                </div>

            <?php else: ?>

                <p class="text-muted">Aucun enfant associé à votre compte.</p>

            <?php endif; ?>

        </div>
    </div>

</div>

</body>
</html>
