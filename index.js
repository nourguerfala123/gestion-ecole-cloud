
// ==========================================
// 1. RECUPERATION DES ELEMENTS HTML
// ==========================================

const togglePassword = document.getElementById("togglePassword");
const password = document.getElementById("password");

const loginForm = document.getElementById("login-form");
const errorBox = document.querySelector(".alert-box");
const errorMsg = document.getElementById("error-msg");

const emailInput = document.getElementById("loginEmail");
const schoolCodeInput = document.getElementById("schoolCode");

// ==========================================
// 2. AFFICHER / MASQUER LE MOT DE PASSE
// ==========================================

if (togglePassword && password) {

    togglePassword.addEventListener("click", function () {

        password.type =
            password.type === "password" ? "text" : "password";

        this.classList.toggle("bi-eye-slash-fill");
    });
}

// ==========================================
// 3. GESTION DES ERREURS
// ==========================================

function clearError() {

    if (errorBox) errorBox.style.display = "none";

    if (errorMsg) errorMsg.textContent = "";
}

function showError(message) {

    if (errorMsg && errorBox) {

        errorMsg.classList.remove("alert-success");
        errorMsg.classList.add("alert-danger");

        errorMsg.textContent = message;
        errorBox.style.display = "block";
    }
}

[emailInput, password, schoolCodeInput].forEach(input => {

    if (input) {
        input.addEventListener("input", clearError);
    }
});

// ==========================================
// 4. CONNEXION UTILISATEUR
// ==========================================

if (loginForm) {

    loginForm.addEventListener("submit", async function (event) {

        event.preventDefault();

        clearError();

        const formData = new FormData(loginForm);

        try {

            const response = await fetch("login-backend.php", {
                method: "POST",
                body: formData,
                credentials: "same-origin"
            });

            const responseText = await response.text();

            let data;

            try {
                data = JSON.parse(responseText);
            } catch (error) {

                console.error("Réponse PHP non JSON :", responseText);

                throw new Error(
                    "Le serveur a retourné une réponse invalide. Vérifiez les logs PHP."
                );
            }

            if (!response.ok) {
                throw new Error(data.message || "Erreur serveur.");
            }

            if (data.status === "success") {

                const role = (data.role || "").trim().toLowerCase();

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

        } catch (error) {

            console.error("Erreur de connexion :", error);

            showError(error.message);
        }

    });
}
