// ===== FoodFusion Authentication JavaScript =====
// Handles login, registration, and account lockout

document.addEventListener('DOMContentLoaded', function () {

    const MAX_ATTEMPTS = 3;
    const LOCKOUT_TIME = 3 * 60 * 1000; // 3 minutes in milliseconds

    function getApiEndpoint(fileName) {
        return window.location.pathname.includes('/Html/') ? `../api/${fileName}` : `api/${fileName}`;
    }

    // ===== LOGIN FORM =====
    const loginForm = document.getElementById('loginForm');
    if (loginForm) {
        const emailInput = document.getElementById('loginEmail');
        const passwordInput = document.getElementById('loginPassword');
        const errorMsg = document.getElementById('loginError');
        const lockoutTimer = document.getElementById('lockoutTimer');
        const submitBtn = loginForm.querySelector('button[type="submit"]');

        // Check if account is locked
        checkLockout();

        loginForm.addEventListener('submit', function (e) {
            e.preventDefault();

            // Check lockout first
            if (isLockedOut()) {
                showLockoutMessage();
                return;
            }

            const email = emailInput.value.trim();
            const password = passwordInput.value;

            if (!email || !password) {
                showError('Please enter both email and password.');
                return;
            }

            hideError();

            fetch(getApiEndpoint('login.php'), {
                method: 'POST',
                headers: { 'Content-Type': 'application/x-www-form-urlencoded;charset=UTF-8' },
                body: new URLSearchParams({ email, password })
            })
                .then(response => response.json())
                .then(result => {
                    if (result.success) {
                        localStorage.setItem('foodfusion_current_user', JSON.stringify(result.user));
                        window.location.href = window.location.pathname.includes('/Html/') ? '../index.html' : 'index.html';
                    } else {
                        incrementAttempts();
                        if (getAttempts() >= MAX_ATTEMPTS) {
                            lockAccount();
                        }
                        showError(result.message || 'Unable to sign in.');
                    }
                })
                .catch(() => {
                    showError('Unable to reach the server right now.');
                });
        });

        function showError(msg) {
            if (errorMsg) {
                errorMsg.textContent = msg;
                errorMsg.classList.add('show');
            }
        }

        function hideError() {
            if (errorMsg) errorMsg.classList.remove('show');
        }

        function checkLockout() {
            const lockoutEnd = localStorage.getItem('foodfusion_lockout');
            if (lockoutEnd) {
                const now = Date.now();
                if (now < parseInt(lockoutEnd)) {
                    showLockoutMessage();
                    startLockoutCountdown(parseInt(lockoutEnd));
                } else {
                    // Lockout expired
                    localStorage.removeItem('foodfusion_lockout');
                    resetAttempts();
                }
            }
        }

        function isLockedOut() {
            const lockoutEnd = localStorage.getItem('foodfusion_lockout');
            if (lockoutEnd) {
                return Date.now() < parseInt(lockoutEnd);
            }
            return false;
        }

        function lockAccount() {
            const lockoutEnd = Date.now() + LOCKOUT_TIME;
            localStorage.setItem('foodfusion_lockout', lockoutEnd.toString());
            startLockoutCountdown(lockoutEnd);
        }

        function startLockoutCountdown(endTime) {
            if (submitBtn) submitBtn.disabled = true;
            if (emailInput) emailInput.disabled = true;
            if (passwordInput) passwordInput.disabled = true;

            function updateTimer() {
                const remaining = endTime - Date.now();
                if (remaining <= 0) {
                    // Lockout expired
                    localStorage.removeItem('foodfusion_lockout');
                    resetAttempts();
                    if (submitBtn) submitBtn.disabled = false;
                    if (emailInput) emailInput.disabled = false;
                    if (passwordInput) passwordInput.disabled = false;
                    if (lockoutTimer) lockoutTimer.classList.remove('show');
                    hideError();
                    return;
                }

                const minutes = Math.floor(remaining / 60000);
                const seconds = Math.floor((remaining % 60000) / 1000);
                if (lockoutTimer) {
                    lockoutTimer.textContent = `Account locked. Try again in ${minutes}:${seconds.toString().padStart(2, '0')}`;
                    lockoutTimer.classList.add('show');
                }
                showError('Too many failed attempts. Please wait.');

                setTimeout(updateTimer, 1000);
            }

            updateTimer();
        }

        function showLockoutMessage() {
            const lockoutEnd = localStorage.getItem('foodfusion_lockout');
            if (lockoutEnd) {
                startLockoutCountdown(parseInt(lockoutEnd));
            }
        }

        function getAttempts() {
            return parseInt(localStorage.getItem('foodfusion_login_attempts') || '0');
        }

        function incrementAttempts() {
            let attempts = getAttempts() + 1;
            localStorage.setItem('foodfusion_login_attempts', attempts.toString());
        }

        function resetAttempts() {
            localStorage.setItem('foodfusion_login_attempts', '0');
        }
    }

    // ===== FORGOT PASSWORD =====
    const forgotVerifyForm = document.getElementById('forgotVerifyForm');
    const forgotResetForm = document.getElementById('forgotResetForm');

    if (forgotVerifyForm && forgotResetForm) {
        const forgotEmailInput = document.getElementById('forgotEmail');
        const forgotNewPasswordInput = document.getElementById('forgotNewPassword');
        const forgotConfirmPasswordInput = document.getElementById('forgotConfirmPassword');
        const forgotErrorMsg = document.getElementById('forgotError');
        const forgotSuccessMsg = document.getElementById('forgotSuccess');
        const forgotWelcome = document.getElementById('forgotWelcome');
        let verifiedEmail = '';

        function showForgotError(msg) {
            if (forgotErrorMsg) {
                forgotErrorMsg.textContent = msg;
                forgotErrorMsg.classList.add('show');
            }
            if (forgotSuccessMsg) forgotSuccessMsg.classList.remove('show');
        }

        function showForgotSuccess(msg) {
            if (forgotSuccessMsg) {
                forgotSuccessMsg.textContent = msg;
                forgotSuccessMsg.classList.add('show');
            }
            if (forgotErrorMsg) forgotErrorMsg.classList.remove('show');
        }

        function hideForgotMessages() {
            if (forgotErrorMsg) forgotErrorMsg.classList.remove('show');
            if (forgotSuccessMsg) forgotSuccessMsg.classList.remove('show');
        }

        // Step 1: Verify email
        forgotVerifyForm.addEventListener('submit', function (e) {
            e.preventDefault();
            hideForgotMessages();

            const email = forgotEmailInput.value.trim();
            if (!email) {
                showForgotError('Please enter your email address.');
                return;
            }

            fetch(getApiEndpoint('forgot_password.php'), {
                method: 'POST',
                headers: { 'Content-Type': 'application/x-www-form-urlencoded;charset=UTF-8' },
                body: new URLSearchParams({ action: 'verify', email: email })
            })
                .then(response => response.json())
                .then(result => {
                    if (result.success) {
                        verifiedEmail = email;
                        forgotWelcome.textContent = 'Hi ' + result.firstName + '! Enter your new password below.';
                        forgotVerifyForm.style.display = 'none';
                        forgotResetForm.style.display = 'block';
                        hideForgotMessages();
                    } else {
                        showForgotError(result.message || 'Unable to verify email.');
                    }
                })
                .catch(() => {
                    showForgotError('Unable to reach the server right now.');
                });
        });

        // Step 2: Reset password
        forgotResetForm.addEventListener('submit', function (e) {
            e.preventDefault();
            hideForgotMessages();

            const newPassword = forgotNewPasswordInput.value;
            const confirmPassword = forgotConfirmPasswordInput.value;

            if (!newPassword || !confirmPassword) {
                showForgotError('Please fill in both password fields.');
                return;
            }

            if (newPassword.length < 6) {
                showForgotError('Password must be at least 6 characters long.');
                return;
            }

            if (newPassword !== confirmPassword) {
                showForgotError('Passwords do not match.');
                return;
            }

            fetch(getApiEndpoint('forgot_password.php'), {
                method: 'POST',
                headers: { 'Content-Type': 'application/x-www-form-urlencoded;charset=UTF-8' },
                body: new URLSearchParams({ action: 'reset', email: verifiedEmail, password: newPassword })
            })
                .then(response => response.json())
                .then(result => {
                    if (result.success) {
                        showForgotSuccess(result.message + ' Redirecting to login...');
                        forgotResetForm.style.display = 'none';
                        setTimeout(function () {
                            window.location.href = window.location.pathname.includes('/Html/') ? 'login.html' : 'Html/login.html';
                        }, 2000);
                    } else {
                        showForgotError(result.message || 'Unable to reset password.');
                    }
                })
                .catch(() => {
                    showForgotError('Unable to reach the server right now.');
                });
        });
    }

    // ===== REGISTRATION FORM =====
    const registerForm = document.getElementById('registerForm');
    if (registerForm) {
        const firstNameInput = document.getElementById('regFirstName');
        const lastNameInput = document.getElementById('regLastName');
        const emailInput = document.getElementById('regEmail');
        const passwordInput = document.getElementById('regPassword');
        const confirmPasswordInput = document.getElementById('regConfirmPassword');
        const errorMsg = document.getElementById('registerError');
        const successMsg = document.getElementById('registerSuccess');
        const strengthBar = document.querySelector('.password-strength-bar');

        // Password strength indicator
        if (passwordInput && strengthBar) {
            passwordInput.addEventListener('input', function () {
                const val = this.value;
                let strength = 0;

                if (val.length >= 6) strength++;
                if (val.length >= 10) strength++;
                if (/[A-Z]/.test(val) && /[0-9]/.test(val)) strength++;
                if (/[^A-Za-z0-9]/.test(val)) strength++;

                strengthBar.className = 'password-strength-bar';
                if (val.length === 0) {
                    strengthBar.style.width = '0';
                } else if (strength <= 1) {
                    strengthBar.classList.add('strength-weak');
                } else if (strength <= 2) {
                    strengthBar.classList.add('strength-medium');
                } else {
                    strengthBar.classList.add('strength-strong');
                }
            });
        }

        registerForm.addEventListener('submit', function (e) {
            e.preventDefault();

            const firstName = firstNameInput.value.trim();
            const lastName = lastNameInput.value.trim();
            const email = emailInput.value.trim();
            const password = passwordInput.value;
            const confirmPassword = confirmPasswordInput.value;
            hideMessages();

            // Validation
            if (!firstName || !lastName || !email || !password || !confirmPassword) {
                showError('Please fill in all fields.');
                return;
            }

            if (!isValidEmail(email)) {
                showError('Please enter a valid email address.');
                return;
            }

            if (password.length < 6) {
                showError('Password must be at least 6 characters long.');
                return;
            }

            if (password !== confirmPassword) {
                showError('Passwords do not match.');
                return;
            }

            fetch(getApiEndpoint('register.php'), {
                method: 'POST',
                headers: { 'Content-Type': 'application/x-www-form-urlencoded;charset=UTF-8' },
                body: new URLSearchParams({ firstName, lastName, email, password })
            })
                .then(response => response.json())
                .then(result => {
                    if (result.success) {
                        showSuccess('Account created successfully! Redirecting to login...');
                        registerForm.reset();
                        if (strengthBar) strengthBar.className = 'password-strength-bar';

                        setTimeout(() => {
                            window.location.href = window.location.pathname.includes('/Html/') ? 'login.html' : 'Html/login.html';
                        }, 2000);
                    } else {
                        showError(result.message || 'Unable to create account.');
                    }
                })
                .catch(() => {
                    showError('Unable to create account right now.');
                });
        });

        function showError(msg) {
            if (errorMsg) {
                errorMsg.textContent = msg;
                errorMsg.classList.add('show');
            }
        }

        function showSuccess(msg) {
            if (successMsg) {
                successMsg.textContent = msg;
                successMsg.classList.add('show');
            }
        }

        function hideMessages() {
            if (errorMsg) errorMsg.classList.remove('show');
            if (successMsg) successMsg.classList.remove('show');
        }
    }

    // ===== HELPER FUNCTIONS =====
    function isValidEmail(email) {
        return /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email);
    }

    // ===== UPDATE NAVBAR FOR LOGGED-IN USERS =====
    updateNavAuth();

    function updateNavAuth() {
        const user = JSON.parse(localStorage.getItem('foodfusion_current_user') || 'null');
        const authContainer = document.querySelector('.nav-auth');

        if (authContainer && user) {
            authContainer.innerHTML = `
                <span style="color:var(--primary);font-weight:600;font-size:0.9rem;">Hi, ${user.firstName}!</span>
                <button class="btn btn-outline" onclick="logout()" style="padding:8px 20px;font-size:0.85rem;">Logout</button>
            `;
        }
    }

});

// ===== LOGOUT =====
function logout() {
    localStorage.removeItem('foodfusion_current_user');
    window.location.href = window.location.pathname.includes('/Html/') ? '../index.html' : 'index.html';
}
