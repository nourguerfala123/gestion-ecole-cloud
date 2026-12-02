
<?php
session_start();
require_once '../assets/config.php';

// ==========================================
// 1. SECURITE : VERIFICATION SUPER ADMIN
// ==========================================

if (!isset($_SESSION['uid'])) {
    header("Location: ../index.php");
    exit();
}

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

// ==========================================
// 2. PROTECTION CSRF
// ==========================================

if (empty($_SESSION['csrf_token'])) {
    $_SESSION['csrf_token'] = bin2hex(random_bytes(32));
}

$message = "";
$messageType = "success";

// ==========================================
// 3. AJOUT / MODIFICATION / SUPPRESSION
// ==========================================

if ($_SERVER['REQUEST_METHOD'] === 'POST') {

    if (
        !isset($_POST['csrf_token']) ||
        !hash_equals($_SESSION['csrf_token'], $_POST['csrf_token'])
    ) {
        die("Requête invalide. Veuillez actualiser la page.");
    }

    $action = $_POST['action'] ?? '';

    // ---------- AJOUTER UNE ECOLE ----------

    if ($action === 'add') {

        $school_code = trim($_POST['school_code'] ?? '');
        $name = trim($_POST['name'] ?? '');
        $email = trim($_POST['email'] ?? '');
        $phone = trim($_POST['phone'] ?? '');
        $address = trim($_POST['address'] ?? '');
        $status = $_POST['status'] ?? 'active';

        if (
            $school_code === '' ||
            $name === '' ||
            !in_array($status, ['active', 'inactive'], true) ||
            ($email !== '' && !filter_var($email, FILTER_VALIDATE_EMAIL))
        ) {
            $message = "Veuillez vérifier les informations saisies.";
            $messageType = "danger";
        } else {

            $stmt = mysqli_prepare($conn,
                "INSERT INTO schools
                (school_code, name, email, phone, address, status)
                VALUES (?, ?, NULLIF(?, ''), NULLIF(?, ''), NULLIF(?, ''), ?)"
            );

            mysqli_stmt_bind_param(
                $stmt,
                "ssssss",
                $school_code,
                $name,
                $email,
                $phone,
                $address,
                $status
            );

            if (mysqli_stmt_execute($stmt)) {
                $message = "École ajoutée avec succès.";
            } else {
                $message = "Erreur : code école déjà utilisé ou insertion impossible.";
                $messageType = "danger";
            }

            mysqli_stmt_close($stmt);
        }
    }

    // ---------- MODIFIER UNE ECOLE ----------

    elseif ($action === 'update') {

        $id = (int)($_POST['id'] ?? 0);
        $school_code = trim($_POST['school_code'] ?? '');
        $name = trim($_POST['name'] ?? '');
        $email = trim($_POST['email'] ?? '');
        $phone = trim($_POST['phone'] ?? '');
        $address = trim($_POST['address'] ?? '');
        $status = $_POST['status'] ?? 'active';

        if (
            $id <= 0 ||
            $school_code === '' ||
            $name === '' ||
            !in_array($status, ['active', 'inactive'], true) ||
            ($email !== '' && !filter_var($email, FILTER_VALIDATE_EMAIL))
        ) {
            $message = "Veuillez vérifier les informations saisies.";
            $messageType = "danger";
        } else {

            $stmt = mysqli_prepare($conn,
                "UPDATE schools
                 SET school_code = ?,
                     name = ?,
                     email = NULLIF(?, ''),
                     phone = NULLIF(?, ''),
                     address = NULLIF(?, ''),
                     status = ?
                 WHERE id = ?"
            );

            mysqli_stmt_bind_param(
                $stmt,
                "ssssssi",
                $school_code,
                $name,
                $email,
                $phone,
                $address,
                $status,
                $id
            );

            if (mysqli_stmt_execute($stmt)) {
                $message = "École modifiée avec succès.";
            } else {
                $message = "Erreur lors de la modification. Vérifiez le code.";
                $messageType = "danger";
            }

            mysqli_stmt_close($stmt);
        }
    }

    // ---------- SUPPRIMER UNE ECOLE ----------

    elseif ($action === 'delete') {

        $id = (int)($_POST['id'] ?? 0);

        if ($id <= 0) {
            $message = "Identifiant invalide.";
            $messageType = "danger";
        } else {

            $stmt = mysqli_prepare($conn,
                "DELETE FROM schools WHERE id = ?"
            );

            mysqli_stmt_bind_param($stmt, "i", $id);

            if (mysqli_stmt_execute($stmt)) {
                if (mysqli_stmt_affected_rows($stmt) > 0) {
                    $message = "École supprimée avec succès.";
                } else {
                    $message = "École introuvable.";
                    $messageType = "warning";
                }
            } else {
                $message = "Suppression impossible. Cette école possède peut-être des données associées.";
                $messageType = "danger";
            }

            mysqli_stmt_close($stmt);
        }
    }

    // Nouveau token après traitement
    $_SESSION['csrf_token'] = bin2hex(random_bytes(32));
}

// ==========================================
// 4. RECUPERER L'ECOLE A MODIFIER
// ==========================================

$editSchool = null;

if (isset($_GET['edit'])) {

    $id = (int)$_GET['edit'];

    $stmt = mysqli_prepare($conn,
        "SELECT * FROM schools WHERE id = ?"
    );

    mysqli_stmt_bind_param($stmt, "i", $id);
    mysqli_stmt_execute($stmt);

    $result = mysqli_stmt_get_result($stmt);
    $editSchool = mysqli_fetch_assoc($result);

    mysqli_stmt_close($stmt);
}

// ==========================================
// 5. CONSULTER TOUTES LES ECOLES
// ==========================================

$schools = mysqli_query($conn,
    "SELECT * FROM schools ORDER BY created_at DESC"
);

if (!$schools) {
    die("Erreur de récupération des écoles.");
}

?>

<!DOCTYPE html>
<html lang="fr">

<head>

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Gestion des écoles - Super Admin</title>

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
            text-align: center;
            margin-bottom: 35px;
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

        .content-card {
            background: white;
            border: none;
            border-radius: 12px;
            padding: 25px;
            box-shadow: 0 3px 12px rgba(0,0,0,.05);
        }

        .table th {
            background: #172554;
            color: white;
            white-space: nowrap;
        }

        .table td {
            vertical-align: middle;
        }

        @media(max-width: 768px) {
            .sidebar {
                position: relative;
                width: 100%;
                min-height: auto;
            }

            .main {
                margin-left: 0;
                padding: 15px;
            }
        }

    </style>

</head>

<body>

<!-- ==================================
     SIDEBAR
=================================== -->

<div class="sidebar">

    <h4>
        <i class="bi bi-mortarboard"></i>
        School Cloud
    </h4>

    <a href="dashboard_Super_Admin.php">
        <i class="bi bi-speedometer2"></i>
        Dashboard
    </a>

    <a href="schools.php" class="active">
        <i class="bi bi-building"></i>
        Gestion des écoles
    </a>

    <hr>

<a href="../owner_panel/logout.php">
    <i class="bi bi-box-arrow-right"></i>
    Déconnexion
</a>

</div>

<!-- ==================================
     MAIN CONTENT
=================================== -->

<div class="main">

    <div class="mb-4">

        <h2>Gestion des écoles</h2>

        <p class="text-muted">
            Ajouter, modifier, supprimer et consulter les établissements.
        </p>

    </div>

    <!-- MESSAGE -->

    <?php if ($message !== ""): ?>

        <div class="alert alert-<?= htmlspecialchars($messageType) ?> alert-dismissible fade show">

            <?= htmlspecialchars($message) ?>

            <button type="button"
                    class="btn-close"
                    data-bs-dismiss="alert">
            </button>

        </div>

    <?php endif; ?>


    <!-- ==================================
         FORMULAIRE AJOUT / MODIFICATION
    =================================== -->

    <div class="content-card mb-4">

        <h4 class="mb-4">

            <i class="bi bi-building-add"></i>

            <?= $editSchool ? "Modifier une école" : "Ajouter une nouvelle école" ?>

        </h4>

        <form method="POST" action="schools.php">

            <input type="hidden" name="csrf_token"
                   value="<?= htmlspecialchars($_SESSION['csrf_token']) ?>">

            <input type="hidden"
                   name="action"
                   value="<?= $editSchool ? 'update' : 'add' ?>">

            <?php if ($editSchool): ?>

                <input type="hidden"
                       name="id"
                       value="<?= (int)$editSchool['id'] ?>">

            <?php endif; ?>


            <div class="row g-3">

                <!-- SCHOOL CODE -->

                <div class="col-md-6">

                    <label class="form-label">Code de l'école *</label>

                    <input type="text"
                           name="school_code"
                           class="form-control"
                           placeholder="Exemple : ECOLE002"
                           value="<?= htmlspecialchars($editSchool['school_code'] ?? '') ?>"
                           required>

                </div>


                <!-- NAME -->

                <div class="col-md-6">

                    <label class="form-label">Nom de l'école *</label>

                    <input type="text"
                           name="name"
                           class="form-control"
                           placeholder="Nom de l'établissement"
                           value="<?= htmlspecialchars($editSchool['name'] ?? '') ?>"
                           required>

                </div>


                <!-- EMAIL -->

                <div class="col-md-6">

                    <label class="form-label">Email</label>

                    <input type="email"
                           name="email"
                           class="form-control"
                           placeholder="ecole@email.com"
                           value="<?= htmlspecialchars($editSchool['email'] ?? '') ?>">

                </div>


                <!-- PHONE -->

                <div class="col-md-6">

                    <label class="form-label">Téléphone</label>

                    <input type="text"
                           name="phone"
                           class="form-control"
                           placeholder="Numéro de téléphone"
                           value="<?= htmlspecialchars($editSchool['phone'] ?? '') ?>">

                </div>


                <!-- ADDRESS -->

                <div class="col-md-6">

                    <label class="form-label">Adresse</label>

                    <input type="text"
                           name="address"
                           class="form-control"
                           placeholder="Adresse de l'école"
                           value="<?= htmlspecialchars($editSchool['address'] ?? '') ?>">

                </div>


                <!-- STATUS -->

                <div class="col-md-6">

                    <label class="form-label">Statut</label>

                    <select name="status" class="form-select">

                        <option value="active"
                            <?= ($editSchool['status'] ?? 'active') === 'active' ? 'selected' : '' ?>>
                            Active
                        </option>

                        <option value="inactive"
                            <?= ($editSchool['status'] ?? '') === 'inactive' ? 'selected' : '' ?>>
                            Inactive
                        </option>

                    </select>

                </div>


                <!-- BUTTONS -->

                <div class="col-12 mt-4">

                    <button type="submit" class="btn btn-primary">

                        <i class="bi bi-save"></i>

                        <?= $editSchool ? "Enregistrer les modifications" : "Ajouter l'école" ?>

                    </button>

                    <?php if ($editSchool): ?>

                        <a href="schools.php" class="btn btn-secondary">
                            Annuler
                        </a>

                    <?php endif; ?>

                </div>

            </div>

        </form>

    </div>


    <!-- ==================================
         TABLEAU DES ECOLES
    =================================== -->

    <div class="content-card">

        <div class="d-flex justify-content-between align-items-center mb-4">

            <h4>
                <i class="bi bi-list-ul"></i>
                Liste des écoles
            </h4>

            <span class="badge bg-primary">
                <?= mysqli_num_rows($schools) ?> écoles
            </span>

        </div>


        <div class="table-responsive">

            <table class="table table-bordered table-hover">

                <thead>

                    <tr>
                        <th>ID</th>
                        <th>Code</th>
                        <th>Nom</th>
                        <th>Email</th>
                        <th>Téléphone</th>
                        <th>Adresse</th>
                        <th>Statut</th>
                        <th>Date création</th>
                        <th>Actions</th>
                    </tr>

                </thead>

                <tbody>

                    <?php if (mysqli_num_rows($schools) > 0): ?>

                        <?php while ($school = mysqli_fetch_assoc($schools)): ?>

                            <tr>

                                <td><?= (int)$school['id'] ?></td>

                                <td>
                                    <?= htmlspecialchars($school['school_code']) ?>
                                </td>

                                <td>
                                    <?= htmlspecialchars($school['name']) ?>
                                </td>

                                <td>
                                    <?= htmlspecialchars($school['email'] ?? '') ?>
                                </td>

                                <td>
                                    <?= htmlspecialchars($school['phone'] ?? '') ?>
                                </td>

                                <td>
                                    <?= htmlspecialchars($school['address'] ?? '') ?>
                                </td>

                                <td>

                                    <?php if ($school['status'] === 'active'): ?>

                                        <span class="badge bg-success">
                                            Active
                                        </span>

                                    <?php else: ?>

                                        <span class="badge bg-danger">
                                            Inactive
                                        </span>

                                    <?php endif; ?>

                                </td>

                                <td>
                                    <?= htmlspecialchars($school['created_at'] ?? '') ?>
                                </td>

                                <td>

                                    <!-- MODIFIER -->

                                    <a href="schools.php?edit=<?= (int)$school['id'] ?>"
                                       class="btn btn-warning btn-sm"
                                       title="Modifier">

                                        <i class="bi bi-pencil-square"></i>

                                    </a>


                                    <!-- SUPPRIMER -->

                                    <form method="POST"
                                          action="schools.php"
                                          class="d-inline"
                                          onsubmit="return confirm('Voulez-vous vraiment supprimer cette école ?');">

                                        <input type="hidden"
                                               name="csrf_token"
                                               value="<?= htmlspecialchars($_SESSION['csrf_token']) ?>">

                                        <input type="hidden"
                                               name="action"
                                               value="delete">

                                        <input type="hidden"
                                               name="id"
                                               value="<?= (int)$school['id'] ?>">

                                        <button type="submit"
                                                class="btn btn-danger btn-sm"
                                                title="Supprimer">

                                            <i class="bi bi-trash"></i>

                                        </button>

                                    </form>

                                </td>

                            </tr>

                        <?php endwhile; ?>

                    <?php else: ?>

                        <tr>

                            <td colspan="9" class="text-center text-muted">

                                Aucune école enregistrée.

                            </td>

                        </tr>

                    <?php endif; ?>

                </tbody>

            </table>

        </div>

    </div>

</div>


<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
