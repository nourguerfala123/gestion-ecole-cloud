
<?php
session_start();

require_once '../assets/config.php';

// Vérifier la session
if (
    !isset($_SESSION['uid']) ||
    !isset($_SESSION['role']) ||
    strtolower($_SESSION['role']) !== 'parent'
) {
    header("Location: ../index.php");
    exit();
}

$parent_id = $_SESSION['uid'];

// Récupérer les enfants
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
    <title>Mes enfants</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="bg-light">

<nav class="navbar navbar-dark bg-primary px-4">
    <a href="dashboard_parent.php" class="navbar-brand">
        Espace Parent
    </a>

    <a href="logout.php" class="btn btn-light btn-sm">
        Déconnexion
    </a>
</nav>

<div class="container py-4">

    <a href="dashboard_parent.php" class="btn btn-outline-primary mb-3">
        Retour au dashboard
    </a>

    <h2 class="mb-3">Mes enfants</h2>

    <p class="text-muted">
        Nombre total d'enfants : <?= $total_children ?>
    </p>

    <?php if ($total_children > 0): ?>

        <div class="row g-3">

            <?php foreach ($children as $child): ?>

                <div class="col-md-4">

                    <div class="card shadow-sm h-100">

                        <div class="card-body">

                            <h5 class="card-title">
                                <?= htmlspecialchars($child['fname'] . ' ' . $child['lname']) ?>
                            </h5>

                            <p>
                                <strong>Identifiant :</strong>
                                <?= htmlspecialchars($child['id']) ?>
                            </p>

                            <p>
                                <strong>Classe :</strong>
                                <?= htmlspecialchars($child['student_class'] ?? '') ?>
                            </p>

                            <p>
                                <strong>Section :</strong>
                                <?= htmlspecialchars($child['section'] ?? '') ?>
                            </p>

                            <p>
                                <strong>Relation :</strong>
                                <?= htmlspecialchars($child['relation']) ?>
                            </p>

                        </div>

                    </div>

                </div>

            <?php endforeach; ?>

        </div>

    <?php else: ?>

        <div class="alert alert-warning">
            Aucun élève n'est actuellement associé à votre compte parent.
        </div>

    <?php endif; ?>

</div>

</body>
</html>
