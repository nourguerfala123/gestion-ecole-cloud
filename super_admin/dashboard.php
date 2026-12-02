<?php
// ------------------------------------------------------------------
//  Panneau SUPER ADMIN : gestion globale de la plateforme
//  (créer / activer / désactiver des écoles, réinitialiser le mot de passe de leur admin)
// ------------------------------------------------------------------
include('../assets/config.php');   // ouvre la session

// 1) Accès réservé au super admin
$uid = $_SESSION['uid'] ?? null;
$role = null;
if ($uid) {
    $st = mysqli_prepare($conn, "SELECT role FROM users WHERE id=?");
    mysqli_stmt_bind_param($st, "s", $uid);
    mysqli_stmt_execute($st);
    $r = mysqli_fetch_assoc(mysqli_stmt_get_result($st));
    $role = $r['role'] ?? null;
}
if ($role !== 'super_admin') {
    header("Location: ../login.php");
    exit();
}

// 2) Jeton CSRF
if (empty($_SESSION['csrf'])) { $_SESSION['csrf'] = bin2hex(random_bytes(16)); }
function h($v) { return htmlspecialchars((string)$v, ENT_QUOTES, 'UTF-8'); }

$flash = ['type' => '', 'msg' => ''];

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    if (!hash_equals($_SESSION['csrf'], $_POST['csrf'] ?? '')) {
        $flash = ['danger', 'Invalid request (CSRF).'];
    } else {
        $action = $_POST['action'] ?? '';

        if ($action === 'create_school') {
            $name    = trim($_POST['name'] ?? '');
            $code    = strtoupper(trim($_POST['school_code'] ?? ''));
            $email   = trim($_POST['email'] ?? '');
            $phone   = trim($_POST['phone'] ?? '');
            $address = trim($_POST['address'] ?? '');
            $pass    = $_POST['admin_password'] ?? '';

            if ($name === '' || !preg_match('/^[A-Z0-9_-]{3,30}$/', $code) || !filter_var($email, FILTER_VALIDATE_EMAIL) || strlen($pass) < 8) {
                $flash = ['danger', 'Check the fields: name required, code 3-30 chars (A-Z, 0-9, - _), valid email, password of 8+ characters.'];
            } else {
                // code et e-mail doivent être uniques sur la plateforme
                $st = mysqli_prepare($conn, "SELECT (SELECT COUNT(*) FROM schools WHERE school_code=?) + (SELECT COUNT(*) FROM users WHERE email=?) + (SELECT COUNT(*) FROM schools WHERE email=?)");
                mysqli_stmt_bind_param($st, "sss", $code, $email, $email);
                mysqli_stmt_execute($st);
                mysqli_stmt_bind_result($st, $dup);
                mysqli_stmt_fetch($st);
                mysqli_stmt_close($st);

                if ($dup > 0) {
                    $flash = ['danger', 'This school code or email is already used.'];
                } else {
                    mysqli_begin_transaction($conn);
                    try {
                        $st = mysqli_prepare($conn, "INSERT INTO schools (school_code, name, email, phone, address, status) VALUES (?, ?, ?, ?, ?, 'active')");
                        mysqli_stmt_bind_param($st, "sssss", $code, $name, $email, $phone, $address);
                        mysqli_stmt_execute($st);
                        $newSchoolId = mysqli_insert_id($conn);
                        mysqli_stmt_close($st);

                        // premier Admin de l'école : il se connecte avec l'e-mail de l'école
                        $adminId = "A" . time() . mt_rand(100, 999);
                        $hash = password_hash($pass, PASSWORD_DEFAULT);
                        $st = mysqli_prepare($conn, "INSERT INTO users (id, email, password_hash, role, theme, school_id) VALUES (?, ?, ?, 'admin', 'light', ?)");
                        mysqli_stmt_bind_param($st, "sssi", $adminId, $email, $hash, $newSchoolId);
                        mysqli_stmt_execute($st);
                        mysqli_stmt_close($st);

                        $lname = mb_substr($name, 0, 90);
                        $st = mysqli_prepare($conn, "INSERT INTO admins (id, fname, lname, dob, phone, gender, address, school_id) VALUES (?, 'Admin', ?, '', ?, '', ?, ?)");
                        mysqli_stmt_bind_param($st, "ssssi", $adminId, $lname, $phone, $address, $newSchoolId);
                        mysqli_stmt_execute($st);
                        mysqli_stmt_close($st);

                        mysqli_commit($conn);
                        $flash = ['success', "School created. Code: $code - Admin login: $email"];
                    } catch (Throwable $e) {
                        mysqli_rollback($conn);
                        $flash = ['danger', 'Unable to create the school.'];
                    }
                }
            }
        } elseif ($action === 'toggle_status') {
            $sid = (int)($_POST['school_id'] ?? 0);
            $st = mysqli_prepare($conn, "UPDATE schools SET status = IF(status='active','inactive','active') WHERE id=?");
            mysqli_stmt_bind_param($st, "i", $sid);
            mysqli_stmt_execute($st);
            $flash = ['success', 'School status updated.'];
        } elseif ($action === 'reset_admin_password') {
            $sid  = (int)($_POST['school_id'] ?? 0);
            $pass = $_POST['new_password'] ?? '';
            if (strlen($pass) < 8) {
                $flash = ['danger', 'Password must have at least 8 characters.'];
            } else {
                $hash = password_hash($pass, PASSWORD_DEFAULT);
                $st = mysqli_prepare($conn, "UPDATE users SET password_hash=? WHERE school_id=? AND role='admin'");
                mysqli_stmt_bind_param($st, "si", $hash, $sid);
                mysqli_stmt_execute($st);
                $flash = ['success', 'Admin password reset.'];
            }
        } elseif ($action === 'change_my_password') {
            $pass = $_POST['my_password'] ?? '';
            if (strlen($pass) < 8) {
                $flash = ['danger', 'Password must have at least 8 characters.'];
            } else {
                $hash = password_hash($pass, PASSWORD_DEFAULT);
                $st = mysqli_prepare($conn, "UPDATE users SET password_hash=? WHERE id=? AND role='super_admin'");
                mysqli_stmt_bind_param($st, "ss", $hash, $uid);
                mysqli_stmt_execute($st);
                $flash = ['success', 'Your password has been changed.'];
            }
        }
    }
}

// 3) Liste des écoles + statistiques (comptées par école)
$schools = [];
$res = mysqli_query($conn, "SELECT s.*,
        (SELECT COUNT(*) FROM students t WHERE t.school_id = s.id) AS nb_students,
        (SELECT COUNT(*) FROM teachers t WHERE t.school_id = s.id) AS nb_teachers
    FROM schools s ORDER BY s.id DESC");
while ($row = mysqli_fetch_assoc($res)) { $schools[] = $row; }
$totalStudents = array_sum(array_column($schools, 'nb_students'));
$totalTeachers = array_sum(array_column($schools, 'nb_teachers'));
?>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Super Admin - Schools platform</title>
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
</head>
<body class="bg-light">
<nav class="navbar navbar-dark bg-dark mb-4">
  <div class="container">
    <span class="navbar-brand">Super Admin - Schools platform</span>
    <a href="logout.php" class="btn btn-outline-light btn-sm">Logout</a>
  </div>
</nav>

<div class="container pb-5">
  <?php if ($flash[0]): ?>
    <div class="alert alert-<?= h($flash[0]) ?>"><?= h($flash[1]) ?></div>
  <?php endif; ?>

  <div class="row g-3 mb-4">
    <div class="col-md-4"><div class="card text-center"><div class="card-body"><div class="fs-2"><?= count($schools) ?></div>Schools</div></div></div>
    <div class="col-md-4"><div class="card text-center"><div class="card-body"><div class="fs-2"><?= (int)$totalStudents ?></div>Students (all schools)</div></div></div>
    <div class="col-md-4"><div class="card text-center"><div class="card-body"><div class="fs-2"><?= (int)$totalTeachers ?></div>Teachers (all schools)</div></div></div>
  </div>

  <div class="card mb-4">
    <div class="card-header fw-bold">Create a school</div>
    <div class="card-body">
      <form method="post" class="row g-3">
        <input type="hidden" name="csrf" value="<?= h($_SESSION['csrf']) ?>">
        <input type="hidden" name="action" value="create_school">
        <div class="col-md-4"><label class="form-label">School name</label><input name="name" class="form-control" required></div>
        <div class="col-md-2"><label class="form-label">School code</label><input name="school_code" class="form-control text-uppercase" placeholder="ECOLE002" required></div>
        <div class="col-md-3"><label class="form-label">School email (admin login)</label><input type="email" name="email" class="form-control" required></div>
        <div class="col-md-3"><label class="form-label">Admin password</label><input type="password" name="admin_password" class="form-control" minlength="8" required></div>
        <div class="col-md-4"><label class="form-label">Phone</label><input name="phone" class="form-control"></div>
        <div class="col-md-8"><label class="form-label">Address</label><input name="address" class="form-control"></div>
        <div class="col-12"><button class="btn btn-primary">Create school</button></div>
      </form>
    </div>
  </div>

  <div class="card mb-4">
    <div class="card-header fw-bold">Schools</div>
    <div class="table-responsive">
      <table class="table table-hover align-middle mb-0">
        <thead><tr><th>#</th><th>Name</th><th>Code</th><th>Email</th><th>Students</th><th>Teachers</th><th>Status</th><th>Actions</th></tr></thead>
        <tbody>
        <?php foreach ($schools as $s): ?>
          <tr>
            <td><?= (int)$s['id'] ?></td>
            <td><?= h($s['name']) ?></td>
            <td><code><?= h($s['school_code']) ?></code></td>
            <td><?= h($s['email']) ?></td>
            <td><?= (int)$s['nb_students'] ?></td>
            <td><?= (int)$s['nb_teachers'] ?></td>
            <td><span class="badge bg-<?= $s['status'] === 'active' ? 'success' : 'secondary' ?>"><?= h($s['status']) ?></span></td>
            <td>
              <form method="post" class="d-inline">
                <input type="hidden" name="csrf" value="<?= h($_SESSION['csrf']) ?>">
                <input type="hidden" name="action" value="toggle_status">
                <input type="hidden" name="school_id" value="<?= (int)$s['id'] ?>">
                <button class="btn btn-sm btn-outline-<?= $s['status'] === 'active' ? 'danger' : 'success' ?>"><?= $s['status'] === 'active' ? 'Disable' : 'Enable' ?></button>
              </form>
              <form method="post" class="d-inline-flex gap-1 ms-1">
                <input type="hidden" name="csrf" value="<?= h($_SESSION['csrf']) ?>">
                <input type="hidden" name="action" value="reset_admin_password">
                <input type="hidden" name="school_id" value="<?= (int)$s['id'] ?>">
                <input type="password" name="new_password" class="form-control form-control-sm" style="width:150px" placeholder="New admin password" minlength="8" required>
                <button class="btn btn-sm btn-outline-primary">Reset</button>
              </form>
            </td>
          </tr>
        <?php endforeach; ?>
        </tbody>
      </table>
    </div>
  </div>

  <div class="card">
    <div class="card-header fw-bold">My password</div>
    <div class="card-body">
      <form method="post" class="row g-2">
        <input type="hidden" name="csrf" value="<?= h($_SESSION['csrf']) ?>">
        <input type="hidden" name="action" value="change_my_password">
        <div class="col-md-4"><input type="password" name="my_password" class="form-control" placeholder="New password (8+ chars)" minlength="8" required></div>
        <div class="col-auto"><button class="btn btn-dark">Change</button></div>
      </form>
    </div>
  </div>
</div>
</body>
</html>
