
<?php
session_start();
require_once '../assets/config.php';

// 1. Vérifier la connexion du parent
if (
    !isset($_SESSION['uid']) ||
    !isset($_SESSION['role']) ||
    strtolower(trim($_SESSION['role'])) !== 'parent'
) {
    header("Location: ../index.php");
    exit();
}

$parent_id = $_SESSION['uid'];

// 2. Récupérer les enfants de ce parent
$sql_children = "SELECT s.id, s.fname, s.lname, s.`class` AS student_class,
                        s.section
                 FROM parent_students ps
                 INNER JOIN students s ON ps.student_id = s.id
                 WHERE ps.parent_id = ?
                 ORDER BY s.fname ASC";

$stmt_children = $conn->prepare($sql_children);
$stmt_children->bind_param("s", $parent_id);
$stmt_children->execute();

$result_children = $stmt_children->get_result();
$children = [];

while ($row = $result_children->fetch_assoc()) {
    $children[] = $row;
}

$stmt_children->close();

// 3. Vérifier l'enfant sélectionné
$selected_student = null;
$student_id = $_GET['student_id'] ?? '';

foreach ($children as $child) {
    if ($child['id'] === $student_id) {
        $selected_student = $child;
        break;
    }
}

// Si aucun enfant n'est sélectionné, choisir le premier
if ($selected_student === null && !empty($children)) {
    $selected_student = $children[0];
}

$notes = [];
$error = "";

// 4. Récupérer les notes correspondant à la classe de l'enfant
if ($selected_student !== null) {

    $student_class = $selected_student['student_class'];

    $sql_notes = "SELECT title, comment, subject, file, timestamp, class
                  FROM notes
                  WHERE `class` = ?
                  ORDER BY timestamp DESC";

    $stmt_notes = $conn->prepare($sql_notes);
    $stmt_notes->bind_param("s", $student_class);
    $stmt_notes->execute();

    $result_notes = $stmt_notes->get_result();

    while ($row = $result_notes->fetch_assoc()) {
        $notes[] = $row;
    }

    $stmt_notes->close();

} else {
    $error = "Aucun enfant n'est associé à votre compte.";
}
?>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Communications - Espace Parent</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

    <style>
        body {
            background: #f4f6f9;
            font-family: Arial, sans-serif;
        }

        .container {
            margin-top: 35px;
            margin-bottom: 40px;
        }

        .page-title {
            color: #243b55;
            font-weight: bold;
        }

        .note-card {
            background: white;
            border-radius: 12px;
            padding: 22px;
            margin-bottom: 20px;
            box-shadow: 0 3px 12px rgba(0,0,0,0.06);
            border-left: 5px solid #0d6efd;
        }

        .note-title {
            color: #243b55;
            font-weight: bold;
        }

        .note-date {
            color: #777;
            font-size: 13px;
        }

        .note-comment {
            white-space: pre-wrap;
            line-height: 1.6;
        }
    </style>
</head>

<body>

<div class="container">

    <div class="d-flex justify-content-between align-items-center mb-4 flex-wrap gap-2">

        <div>
            <h2 class="page-title">
                <i class="fas fa-bullhorn"></i>
                Communications et annonces
            </h2>

            <p class="text-muted">
                Consultez les annonces concernant votre enfant.
            </p>
        </div>

        <a href="dashboard_parent.php" class="btn btn-secondary">
            <i class="fas fa-arrow-left"></i>
            Retour au dashboard
        </a>

    </div>

    <?php if ($error !== ""): ?>

        <div class="alert alert-warning">
            <?= htmlspecialchars($error) ?>
        </div>

    <?php else: ?>

        <!-- Sélection de l'enfant -->
        <div class="card shadow-sm mb-4">
            <div class="card-body">

                <form method="GET" action="parent_notes.php">

                    <label class="form-label fw-bold">
                        Sélectionner un enfant :
                    </label>

                    <div class="d-flex gap-2 flex-wrap">

                        <select name="student_id"
                                class="form-select"
                                style="max-width: 350px;"
                                onchange="this.form.submit()">

                            <?php foreach ($children as $child): ?>

                                <option
                                    value="<?= htmlspecialchars($child['id']) ?>"
                                    <?= $selected_student['id'] === $child['id'] ? 'selected' : '' ?>>

                                    <?= htmlspecialchars($child['fname'] . ' ' . $child['lname']) ?>

                                </option>

                            <?php endforeach; ?>

                        </select>

                        <noscript>
                            <button type="submit" class="btn btn-primary">
                                Afficher
                            </button>
                        </noscript>

                    </div>

                </form>

                <div class="mt-3 text-muted">
                    <i class="fas fa-graduation-cap"></i>

                    Classe :
                    <strong>
                        <?= htmlspecialchars($selected_student['student_class']) ?>
                        <?= htmlspecialchars($selected_student['section']) ?>
                    </strong>
                </div>

            </div>
        </div>

        <!-- Liste des communications -->
        <h5 class="mb-3">
            <i class="fas fa-envelope-open-text"></i>
            Annonces disponibles
            <span class="badge bg-primary">
                <?= count($notes) ?>
            </span>
        </h5>

        <?php if (empty($notes)): ?>

            <div class="alert alert-info">
                <i class="fas fa-info-circle"></i>
                Aucune communication n'est disponible pour la classe de cet enfant.
            </div>

        <?php else: ?>

            <?php foreach ($notes as $note): ?>

                <div class="note-card">

                    <div class="d-flex justify-content-between flex-wrap gap-2">

                        <h5 class="note-title">
                            <?= htmlspecialchars($note['title'] ?? '') ?>
                        </h5>

                        <span class="note-date">
                            <i class="far fa-calendar-alt"></i>

                            <?php
                            if (!empty($note['timestamp'])) {
                                echo htmlspecialchars(
                                    date('d/m/Y à H:i', strtotime($note['timestamp']))
                                );
                            }
                            ?>
                        </span>

                    </div>

                    <?php if (!empty($note['subject'])): ?>
                        <p class="mb-2">
                            <span class="badge bg-info text-dark">
                                <?= htmlspecialchars($note['subject']) ?>
                            </span>
                        </p>
                    <?php endif; ?>

                    <hr>

                    <div class="note-comment">
                        <?= htmlspecialchars($note['comment'] ?? '') ?>
                    </div>

                    <?php if (!empty($note['file'])): ?>
                        <div class="mt-3">
                            <i class="fas fa-paperclip"></i>

                            Pièce jointe :
                            <strong>
                                <?= htmlspecialchars(basename($note['file'])) ?>
                            </strong>
                        </div>
                    <?php endif; ?>

                </div>

            <?php endforeach; ?>

        <?php endif; ?>

    <?php endif; ?>

    <div class="text-center mt-4">
        <a href="logout.php" class="btn btn-danger">
            <i class="fas fa-sign-out-alt"></i>
            Déconnexion
        </a>
    </div>

</div>

</body>
</html>
