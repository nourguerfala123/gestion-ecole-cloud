
<?php
session_start();

require_once '../assets/config.php';

// 1. Vérification de la session
if (!isset($_SESSION['uid']) || !isset($_SESSION['role'])) {
    header("Location: ../login.php");
    exit();
}

$role = strtolower(trim($_SESSION['role']));

if (!in_array($role, ['parent', 'parents'])) {
    header("Location: ../index.php");
    exit();
}

$parent_id = $_SESSION['uid'];

$children = [];
$marks = [];
$selected_child = null;
$error = "";

// 2. Récupérer uniquement les enfants de ce parent
$sql_children = "
    SELECT s.id, s.fname, s.lname, s.class, s.section
    FROM parent_students ps
    INNER JOIN students s ON s.id = ps.student_id
    WHERE ps.parent_id = ?
    ORDER BY s.fname ASC
";

$stmt = $conn->prepare($sql_children);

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

// 3. Sélectionner un enfant autorisé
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

// 4. Récupérer les notes de l'enfant sélectionné
if ($selected_child !== null) {

    $sql_marks = "
        SELECT
            m.exam_id,
            m.subject,
            m.marks,
            e.exam_title,
            e.total_marks,
            e.passing_marks,
            e.periode,
            e.annee_scolaire,
            e.timestamp
        FROM marks m
        INNER JOIN exams e
            ON e.exam_id = m.exam_id
        WHERE m.student_id = ?
        ORDER BY e.timestamp DESC
    ";

    $stmt = $conn->prepare($sql_marks);

    if (!$stmt) {
        die("Erreur SQL : " . htmlspecialchars($conn->error));
    }

    $student_id = $selected_child['id'];

    $stmt->bind_param("s", $student_id);
    $stmt->execute();

    $result = $stmt->get_result();

    while ($row = $result->fetch_assoc()) {
        $marks[] = $row;
    }

    $stmt->close();
}

// 5. Fonction de sécurité
function e($value) {
    return htmlspecialchars((string)($value ?? ''), ENT_QUOTES, 'UTF-8');
}

// 6. Calcul des statistiques
$total_marks = count($marks);
$success_count = 0;

foreach ($marks as $mark) {
    if (
        is_numeric($mark['marks']) &&
        is_numeric($mark['passing_marks']) &&
        (float)$mark['marks'] >= (float)$mark['passing_marks']
    ) {
        $success_count++;
    }
}
?>

<!DOCTYPE html>
<html lang="fr">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title>Notes et résultats - Espace Parent</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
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
            padding: 22px;
            border-radius: 12px;
            box-shadow: 0 3px 12px rgba(0,0,0,.05);
            height: 100%;
        }

        .stat-number {
            font-size: 28px;
            font-weight: bold;
            color: #2563eb;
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

<div class="container-fluid main-container">

    <h2 class="page-title">Notes et résultats scolaires</h2>

    <p class="text-muted">
        Consultez les résultats scolaires de vos enfants.
    </p>

    <?php if (count($children) === 0): ?>

        <div class="alert alert-info">
            Aucun enfant n'est associé à votre compte.
            Veuillez contacter l'administration.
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

                <div class="col-md-6">
                    <div class="stat-card">
                        <div class="text-muted">Nombre de résultats</div>
                        <div class="stat-number">
                            <?= $total_marks ?>
                        </div>
                    </div>
                </div>

                <div class="col-md-6">
                    <div class="stat-card">
                        <div class="text-muted">Examens réussis</div>
                        <div class="stat-number text-success">
                            <?= $success_count ?>
                        </div>
                    </div>
                </div>

            </div>

            <!-- Tableau des notes -->
            <div class="table-container">

                <h5 class="mb-3">Historique des résultats</h5>

                <?php if ($total_marks > 0): ?>

                    <div class="table-responsive">

                        <table class="table table-hover align-middle">

                            <thead class="table-light">
                                <tr>
                                    <th>Examen</th>
                                    <th>Matière</th>
                                    <th>Note obtenue</th>
                                    <th>Note maximale</th>
                                    <th>Seuil de réussite</th>
                                    <th>Résultat</th>
                                    <th>Année scolaire</th>
                                </tr>
                            </thead>

                            <tbody>

                            <?php foreach ($marks as $mark): ?>

                                <?php
                                $valid_marks =
                                    is_numeric($mark['marks']) &&
                                    is_numeric($mark['passing_marks']);

                                $passed = $valid_marks &&
                                    (float)$mark['marks'] >=
                                    (float)$mark['passing_marks'];
                                ?>

                                <tr>

                                    <td>
                                        <?= e($mark['exam_title']) ?>
                                    </td>

                                    <td>
                                        <?= e($mark['subject']) ?>
                                    </td>

                                    <td class="fw-bold">
                                        <?= e($mark['marks']) ?>
                                    </td>

                                    <td>
                                        <?= e($mark['total_marks']) ?>
                                    </td>

                                    <td>
                                        <?= e($mark['passing_marks']) ?>
                                    </td>

                                    <td>
                                        <?php if (!$valid_marks): ?>

                                            <span class="badge bg-secondary">
                                                Non évalué
                                            </span>

                                        <?php elseif ($passed): ?>

                                            <span class="badge bg-success">
                                                Réussi
                                            </span>

                                        <?php else: ?>

                                            <span class="badge bg-danger">
                                                Non réussi
                                            </span>

                                        <?php endif; ?>
                                    </td>

                                    <td>
                                        <?= e($mark['annee_scolaire']) ?>
                                    </td>

                                </tr>

                            <?php endforeach; ?>

                            </tbody>

                        </table>

                    </div>

                <?php else: ?>

                    <div class="alert alert-info">
                        Aucun résultat disponible pour cet enfant.
                    </div>

                <?php endif; ?>

            </div>

        <?php endif; ?>

    <?php endif; ?>

</div>

</body>
</html>
