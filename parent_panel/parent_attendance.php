
<?php
session_start();

require_once '../assets/config.php';

// Vérifier la connexion du parent
if (
    !isset($_SESSION['uid']) ||
    !isset($_SESSION['role']) ||
    strtolower(trim($_SESSION['role'])) !== 'parent'
) {
    header("Location: ../index.php");
    exit();
}

$parent_id = $_SESSION['uid'];

$children = [];
$attendance = [];
$selected_child = null;
$error = "";

// 1. Récupérer les enfants du parent
$sql = "SELECT
            s.id,
            s.fname,
            s.lname,
            s.class,
            s.section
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

while ($row = $result->fetch_assoc()) {
    $children[] = $row;
}

$stmt->close();

// 2. Sélectionner un enfant autorisé
if (count($children) > 0) {

    $requested_id = $_GET['student_id'] ?? $children[0]['id'];

    foreach ($children as $child) {
        if ($child['id'] === $requested_id) {
            $selected_child = $child;
            break;
        }
    }

    if ($selected_child === null) {
        $error = "Vous n'êtes pas autorisé à consulter cet élève.";
    }
}

// 3. Récupérer les présences et absences
if ($selected_child !== null) {

    $sql = "SELECT
                attendence,
                class,
                section,
                date,
                annee_scolaire
            FROM attendence
            WHERE student_id = ?
            ORDER BY date DESC";

    $stmt = $conn->prepare($sql);

    if (!$stmt) {
        die("Erreur SQL : " . htmlspecialchars($conn->error));
    }

    $student_id = $selected_child['id'];

    $stmt->bind_param("s", $student_id);
    $stmt->execute();

    $result = $stmt->get_result();

    while ($row = $result->fetch_assoc()) {
        $attendance[] = $row;
    }

    $stmt->close();
}

// 4. Calcul des statistiques
$total_records = count($attendance);
$total_present = 0;
$total_absent = 0;
$total_late = 0;

foreach ($attendance as $record) {

    $status = strtolower(trim($record['attendence']));

    if (in_array($status, ['present', 'présent', 'presente', 'présente'])) {
        $total_present++;
    } elseif (in_array($status, ['absent', 'absence'])) {
        $total_absent++;
    } elseif (in_array($status, ['late', 'retard', 'en retard'])) {
        $total_late++;
    }
}

// Fonction de protection HTML
function e($value) {
    return htmlspecialchars((string)($value ?? ''), ENT_QUOTES, 'UTF-8');
}

?>

<!DOCTYPE html>
<html lang="fr">

<head>

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title>Présences et absences - Espace Parent</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
          rel="stylesheet">

    <style>

        body {
            background: #f4f6f9;
            font-family: Arial, sans-serif;
        }

        .main-container {
            padding: 30px;
        }

        .page-title {
            color: #24344d;
            font-weight: bold;
        }

        .stat-card {
            background: white;
            border-radius: 12px;
            padding: 22px;
            box-shadow: 0 3px 12px rgba(0,0,0,.05);
            height: 100%;
        }

        .stat-number {
            font-size: 30px;
            font-weight: bold;
        }

        .table-container {
            background: white;
            padding: 22px;
            border-radius: 12px;
            margin-top: 25px;
            box-shadow: 0 3px 12px rgba(0,0,0,.05);
        }

    </style>

</head>

<body>

<nav class="navbar navbar-dark bg-primary px-4">

    <a href="dashboard_parent.php"
       class="navbar-brand text-decoration-none">
        <i class="bi bi-arrow-left"></i>
        Espace Parent
    </a>

    <a href="logout.php" class="btn btn-light btn-sm">
        Déconnexion
    </a>

</nav>

<div class="container-fluid main-container">

    <h2 class="page-title">
        <i class="bi bi-calendar-check"></i>
        Présences et absences
    </h2>

    <p class="text-muted">
        Consultez l'historique des présences et absences de vos enfants.
    </p>

    <?php if (count($children) === 0): ?>

        <div class="alert alert-info">
            Aucun enfant associé à votre compte.
        </div>

    <?php else: ?>

        <!-- Sélection de l'enfant -->

        <div class="card border-0 shadow-sm p-3 mt-4">

            <form method="GET">

                <label class="form-label fw-bold">
                    Sélectionner un enfant
                </label>

                <select name="student_id"
                        class="form-select"
                        onchange="this.form.submit()">

                    <?php foreach ($children as $child): ?>

                        <option value="<?= e($child['id']) ?>"
                            <?= ($selected_child &&
                                $selected_child['id'] === $child['id'])
                                ? 'selected' : '' ?>>

                            <?= e($child['fname'] . ' ' . $child['lname']) ?>

                        </option>

                    <?php endforeach; ?>

                </select>

            </form>

        </div>

        <?php if ($error !== ""): ?>

            <div class="alert alert-danger mt-3">
                <?= e($error) ?>
            </div>

        <?php elseif ($selected_child !== null): ?>

            <div class="mt-4">

                <h5>
                    Élève :
                    <?= e($selected_child['fname'] . ' ' . $selected_child['lname']) ?>
                </h5>

                <p class="text-muted">
                    Classe : <?= e($selected_child['class']) ?>
                    | Section : <?= e($selected_child['section']) ?>
                </p>

            </div>

            <!-- Statistiques -->

            <div class="row g-3 mt-2">

                <div class="col-md-3">
                    <div class="stat-card">
                        <i class="bi bi-calendar-event fs-2 text-primary"></i>
                        <h6 class="mt-2">Total des enregistrements</h6>
                        <div class="stat-number text-primary">
                            <?= $total_records ?>
                        </div>
                    </div>
                </div>

                <div class="col-md-3">
                    <div class="stat-card">
                        <i class="bi bi-check-circle fs-2 text-success"></i>
                        <h6 class="mt-2">Présences</h6>
                        <div class="stat-number text-success">
                            <?= $total_present ?>
                        </div>
                    </div>
                </div>

                <div class="col-md-3">
                    <div class="stat-card">
                        <i class="bi bi-x-circle fs-2 text-danger"></i>
                        <h6 class="mt-2">Absences</h6>
                        <div class="stat-number text-danger">
                            <?= $total_absent ?>
                        </div>
                    </div>
                </div>

                <div class="col-md-3">
                    <div class="stat-card">
                        <i class="bi bi-clock fs-2 text-warning"></i>
                        <h6 class="mt-2">Retards</h6>
                        <div class="stat-number text-warning">
                            <?= $total_late ?>
                        </div>
                    </div>
                </div>

            </div>

            <!-- Tableau historique -->

            <div class="table-container">

                <h5 class="mb-3">
                    Historique des présences
                </h5>

                <?php if ($total_records > 0): ?>

                    <div class="table-responsive">

                        <table class="table table-hover align-middle">

                            <thead class="table-light">

                                <tr>
                                    <th>Date</th>
                                    <th>Classe</th>
                                    <th>Section</th>
                                    <th>Statut</th>
                                    <th>Année scolaire</th>
                                </tr>

                            </thead>

                            <tbody>

                            <?php foreach ($attendance as $record): ?>

                                <?php
                                $status = strtolower(trim($record['attendence']));

                                if (in_array($status, ['present', 'présent', 'presente', 'présente'])) {
                                    $badge = 'success';
                                    $label = 'Présent';
                                } elseif (in_array($status, ['absent', 'absence'])) {
                                    $badge = 'danger';
                                    $label = 'Absent';
                                } elseif (in_array($status, ['late', 'retard', 'en retard'])) {
                                    $badge = 'warning';
                                    $label = 'En retard';
                                } else {
                                    $badge = 'secondary';
                                    $label = $record['attendence'];
                                }

                                $date = strtotime($record['date']);
                                ?>

                                <tr>

                                    <td>
                                        <?= $date ? date('d/m/Y H:i', $date) : e($record['date']) ?>
                                    </td>

                                    <td><?= e($record['class']) ?></td>

                                    <td><?= e($record['section']) ?></td>

                                    <td>
                                        <span class="badge bg-<?= $badge ?>">
                                            <?= e($label) ?>
                                        </span>
                                    </td>

                                    <td>
                                        <?= e($record['annee_scolaire']) ?>
                                    </td>

                                </tr>

                            <?php endforeach; ?>

                            </tbody>

                        </table>

                    </div>

                <?php else: ?>

                    <div class="alert alert-info">
                        Aucun enregistrement de présence ou d'absence
                        disponible pour cet enfant.
                    </div>

                <?php endif; ?>

            </div>

        <?php endif; ?>

    <?php endif; ?>

</div>

</body>
</html>
