
// ==========================================
// 1. RECUPERATION DES ELEMENTS HTML
// ==========================================

const togglePassword = document.getElementById("togglePassword");
const password = document.getElementById("password");

const loginForm = document.getElementById("login-form");
const errorBox = document.querySelector(".alert-box");
const errorMsg = document.getElementById("error-msg");

// ==========================================
// 2. AFFICHER / MASQUER LE MOT DE PASSE
// ==========================================

if (togglePassword && password) {

    togglePassword.addEventListener("click", function () {

        const type = password.type === "password" ? "text" : "password";

        password.type = type;

        this.classList.toggle("bi-eye-slash-fill");
    });

}

// ==========================================
// 3. MASQUER LE MESSAGE D'ERREUR
// ==========================================

function clearError() {

    if (errorBox) {
        errorBox.style.display = "none";
    }

    if (errorMsg) {
        errorMsg.innerHTML = "";
    }

}

const emailInput = document.getElementById("loginEmail");
const schoolCodeInput = document.getElementById("schoolCode");

if (emailInput) {
    emailInput.addEventListener("keyup", clearError);
}

if (password) {
    password.addEventListener("keyup", clearError);
}

if (schoolCodeInput) {
    schoolCodeInput.addEventListener("keyup", clearError);
}

// ==========================================
// 4. CONNEXION UTILISATEUR
// ==========================================

if (loginForm) {

    loginForm.addEventListener("submit", submitForm);

}

function submitForm(event) {

    event.preventDefault();

    const formData = new FormData(event.target);

    if (errorBox) {
        errorBox.style.display = "none";
    }

    fetch("login-backend.php", {
        method: "POST",
        body: formData
    })

    .then(response => {

        if (!response.ok) {
            throw new Error("Erreur HTTP : " + response.status);
        }

        return response.json();

    })

    .then(data => {

        if (data.status === "success") {

            const role = (data.role || "").trim().toLowerCase();

            // ==========================================
            // 5. REDIRECTION SELON LE ROLE
            // ==========================================

            const dashboards = {

                "super_admin": "superAdmin/dashboard_Super_Admin.php",

                "admin": "admin_panel/dashboard.php",

                "owner": "owner_panel/index.php",

                "teacher": "teacher_panel/dashboard.php",

                "student": "student_panel/index.php",

                "parent": "parent_panel/dashboard_parent.php"

            };

            if (dashboards[role]) {

                window.location.href = dashboards[role];

            } else {

                showError("Rôle utilisateur non reconnu : " + role);

            }

        } else {

            showError(data.message || "Erreur de connexion.");

        }

    })

    .catch(error => {

        console.error("Erreur de connexion :", error);

        showError("Une erreur est survenue : " + error.message);

    });

}

// ==========================================
// 6. AFFICHER LES ERREURS
// ==========================================

function showError(message) {

    if (errorMsg && errorBox) {

        errorMsg.classList.remove("alert-success");
        errorMsg.classList.add("alert-danger");

        errorMsg.textContent = message;

        errorBox.style.display = "block";

    }

}
