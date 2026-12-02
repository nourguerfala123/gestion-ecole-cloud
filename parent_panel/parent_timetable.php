
<?php
session_start();

require_once '../assets/config.php';

// Vérification de la connexion Parent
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
$timetable = [];
$selected_child = null;
$error = "";

// 1. Récupérer les enfants associés au parent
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

// 3. Récupérer l'emploi du temps de la classe et section
if ($selected_child !== null) {

    $sql = "SELECT
                start_time,
                end_time,
                mon,
                tue,
                wed,
                thu,
                fri,
                sat
            FROM time_table
            WHERE class = ?
            AND section = ?
            ORDER BY start_time ASC";

    $stmt = $conn->prepare($sql);

    if (!$stmt) {
        die("Erreur SQL : " . htmlspecialchars($conn->error));
    }

    $student_class = $selected_child['class'];
    $student_section = $selected_child['section'];

    $stmt->bind_param("ss", $student_class, $student_section);
    $stmt->execute();

    $result = $stmt->get_result();

    while ($row = $result->fetch_assoc()) {
        $timetable[] = $row;
    }

    $stmt->close();
}

// 4. Fonction de protection HTML
function e($value) {
    return htmlspecialchars(
        (string)($value ?? ''),
        ENT_QUOTES,
        'UTF-8'
    );
}

// 5. Définition des jours
$days = [
    'mon' => 'Lundi',
    'tue' => 'Mardi',
    'wed' => 'Mercredi',
    'thu' => 'Jeudi',
    'fri' => 'Vendredi',
    'sat' => 'Samedi'
];

?>

<!DOCTYPE html>
<html lang="fr">

<head>

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title>Emploi du temps - Espace Parent</title>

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

        .student-card {
            background: white;
            padding: 20px;
            border-radius: 12px;
            box-shadow: 0 3px 12px rgba(0,0,0,.05);
        }

        .timetable-card {
            background: white;
            padding: 22px;
            border-radius: 12px;
            margin-top: 25px;
            box-shadow: 0 3px 12px rgba(0,0,0,.05);
        }

        .table th {
            background: #eaf0fa;
            color: #24344d;
            text-align: center;
            white-space: nowrap;
        }

        .table td {
            text-align: center;
            vertical-align: middle;
            min-width: 110px;
        }

        .subject {
            background: #edf4ff;
            color: #2456a6;
            padding: 8px;
            border-radius: 7px;
            font-weight: 600;
        }

        .empty {
            color: #aaa;
        }

    </style>

</head>

<body>

<!-- Navigation -->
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

        <i class="bi bi-calendar-week"></i>
        Emploi du temps

    </h2>

    <p class="text-muted">
        Consultez le programme scolaire hebdomadaire de vos enfants.
    </p>


    <?php if (count($children) === 0): ?>

        <div class="alert alert-info">
            Aucun enfant associé à votre compte.
        </div>

    <?php else: ?>


        <!-- Sélection de l'enfant -->

        <div class="student-card mt-4">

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


            <!-- Informations de l'enfant -->

            <div class="mt-4">

                <h5>
                    Élève :
                    <?= e($selected_child['fname'] . ' ' . $selected_child['lname']) ?>
                </h5>

                <p class="text-muted">

                    Classe :
                    <?= e($selected_child['class']) ?>

                    |

                    Section :
                    <?= e($selected_child['section']) ?>

                </p>

            </div>


            <!-- Tableau de l'emploi du temps -->

            <div class="timetable-card">

                <h5 class="mb-4">
                    <i class="bi bi-calendar3"></i>
                    Programme hebdomadaire
                </h5>


                <?php if (count($timetable) > 0): ?>

                    <div class="table-responsive">

                        <table class="table table-bordered table-hover">

                            <thead>

                                <tr>
                                    <th>Horaire</th>

                                    <?php foreach ($days as $day): ?>

                                        <th><?= e($day) ?></th>

                                    <?php endforeach; ?>

                                </tr>

                            </thead>

                            <tbody>

                            <?php foreach ($timetable as $slot): ?>

                                <tr>

                                    <td class="fw-bold">

                                        <?= e($slot['start_time']) ?>

                                        <br>

                                        <small class="text-muted">
                                            à <?= e($slot['end_time']) ?>
                                        </small>

                                    </td>


                                    <?php foreach ($days as $day_key => $day_name): ?>

                                        <td>

                                            <?php if (!empty(trim($slot[$day_key]))): ?>

                                                <div class="subject">
                                                    <?= e($slot[$day_key]) ?>
                                                </div>

                                            <?php else: ?>

                                                <span class="empty">-</span>

                                            <?php endif; ?>

                                        </td>

                                    <?php endforeach; ?>

                                </tr>

                            <?php endforeach; ?>

                            </tbody>

                        </table>

                    </div>

                <?php else: ?>

                    <div class="alert alert-info">

                        Aucun emploi du temps disponible pour la classe
                        <?= e($selected_child['class']) ?>
                        et la section
                        <?= e($selected_child['section']) ?>.

                    </div>

                <?php endif; ?>

            </div>

        <?php endif; ?>

    <?php endif; ?>

</div>

</body>
</html>
