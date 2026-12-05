<?php
// Démarrer la session avant tout affichage
if (session_status() === PHP_SESSION_NONE) {
    session_start();
}

// Vérifier si l'utilisateur est déjà connecté
if (!empty($_SESSION['uid']) && !empty($_SESSION['role'])) {

    $dashboards = [
        'super_admin' => 'superAdmin/dashboard_Super_Admin.php',
        'admin'       => 'admin_panel/dashboard.php',
        'owner'       => 'owner_panel/index.php',
        'teacher'     => 'teacher_panel/dashboard.php',
        'student'     => 'student_panel/index.php',
        'parent'      => 'parent_panel/dashboard_parent.php',
    ];

    if (isset($dashboards[$_SESSION['role']])) {
        header('Location: ' . $dashboards[$_SESSION['role']]);
        exit();
    }
}
?>

<!DOCTYPE html>
<html lang="en" dir="ltr">

<head>
    <meta charset="UTF-8">
    <title>School Management</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

   
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.3/css/all.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.3/css/all.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.3.0/font/bootstrap-icons.css">
    <link rel="stylesheet" href="login-form-style.css">
    <link rel="icon" type="image/x-icon" href="images/1.png">
</head>

<body>

<div class="container">

    <input type="checkbox" id="flip">

    <div class="cover">
        <div class="front">
            <img src="images/loginimage.jpg" alt="School">
            <div class="text">
                <span class="text-1">SCHOOL MANAGEMENT SYSTEM<br></span>
                <span class="text-2">Plan serve program</span>
            </div>
        </div>
    </div>

    <div class="forms">
        <div class="form-content">
            <div class="login-form">

                <div class="title" id="board-title">Login</div>

                <div class="alert-box" style="display:none;">
                    <div class="alert alert-danger text-center mt-3"
                         role="alert" id="error-msg"></div>
                </div>

                <form action="login-backend.php" id="login-form" method="post">
                    <div class="input-boxes">

                        <div class="input-box">
                            <i class="fas fa-envelope"></i>
                            <input type="email" name="email"
                                   placeholder="Enter your email"
                                   id="loginEmail" required>
                        </div>

                        <div class="input-box">
                            <i class="fas fa-school"></i>
                            <input type="text" name="school_code"
                                   placeholder="Enter your school code"
                                   id="schoolCode">
                        </div>

                        <div class="input-box">
                            <i class="fas fa-lock"></i>
                            <input type="password" name="password"
                                   placeholder="Enter your password"
                                   id="password" required>
                            <i class="bi bi-eye-fill"
                               style="margin-left:auto;margin-right:6px;"
                               id="togglePassword"></i>
                        </div>

                        <div class="button input-box">
                            <button type="submit" class="btn">Submit</button>
                        </div>

                    </div>
                </form>

            </div>
        </div>
    </div>
</div>


<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script src="index.js"></script>

</body>
</html>