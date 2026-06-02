<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>System Setup - Hospital Management System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/css/style.css" rel="stylesheet">
</head>
<body>
<div class="auth-wrapper" style="background: linear-gradient(135deg, #1a2035 0%, #dc3545 100%); align-items: flex-start; padding: 40px 20px;">
    <div class="auth-card" style="max-width:520px;">

        <!-- Header -->
        <div class="auth-logo">
            <i class="bi bi-shield-lock-fill text-danger" style="font-size:3rem;"></i>
        </div>
        <h2>System Setup</h2>
        <p class="subtitle">Create the Super Admin account</p>

        <!-- Security Notice -->
        <div class="alert alert-warning">
            <i class="bi bi-exclamation-triangle-fill me-2"></i>
            <strong>One-time setup only.</strong> This page is automatically disabled after the first admin is created.
        </div>

        <% if (request.getAttribute("error") != null) { %>
        <div class="alert alert-danger">
            <i class="bi bi-x-circle me-2"></i><%= request.getAttribute("error") %>
        </div>
        <% } %>

        <form action="${pageContext.request.contextPath}/setup" method="post" novalidate id="setupForm">
            <div class="row g-3">

                <!-- Setup Secret Key -->
                <div class="col-12">
                    <label class="form-label fw-bold text-danger">
                        Setup Secret Key <span class="text-danger">*</span>
                    </label>
                    <div class="input-group">
                        <span class="input-group-text bg-danger text-white"><i class="bi bi-key-fill"></i></span>
                        <input type="password" name="setupKey" id="setupKey" class="form-control"
                               placeholder="Enter setup secret key" required>
                        <button class="btn btn-outline-secondary" type="button"
                                onclick="toggleField('setupKey', this)">
                            <i class="bi bi-eye"></i>
                        </button>
                    </div>
                    <small class="text-muted">Default key: <code>HOSPITAL_SETUP_2024</code> — change in SetupServlet.java before deployment</small>
                </div>

                <hr class="my-1">

                <!-- Full Name -->
                <div class="col-12">
                    <label class="form-label">Full Name <span class="text-danger">*</span></label>
                    <input type="text" name="fullName" class="form-control"
                           placeholder="e.g. Dr. Ramesh Gupta" required>
                </div>

                <!-- Username -->
                <div class="col-md-6">
                    <label class="form-label">Username <span class="text-danger">*</span></label>
                    <input type="text" name="username" class="form-control"
                           placeholder="e.g. superadmin" required>
                </div>

                <!-- Phone -->
                <div class="col-md-6">
                    <label class="form-label">Phone</label>
                    <input type="tel" name="phone" class="form-control"
                           placeholder="10-digit number">
                </div>

                <!-- Email -->
                <div class="col-12">
                    <label class="form-label">Email Address <span class="text-danger">*</span></label>
                    <input type="email" name="email" class="form-control"
                           placeholder="admin@hospital.com" required>
                </div>

                <!-- Password -->
                <div class="col-md-6">
                    <label class="form-label">Password <span class="text-danger">*</span></label>
                    <div class="input-group">
                        <input type="password" name="password" id="pwd" class="form-control"
                               placeholder="Min 8 characters" required minlength="8">
                        <button class="btn btn-outline-secondary" type="button"
                                onclick="toggleField('pwd', this)">
                            <i class="bi bi-eye"></i>
                        </button>
                    </div>
                </div>

                <!-- Confirm Password -->
                <div class="col-md-6">
                    <label class="form-label">Confirm Password <span class="text-danger">*</span></label>
                    <div class="input-group">
                        <input type="password" name="confirmPassword" id="cpwd" class="form-control"
                               placeholder="Re-enter password" required>
                        <button class="btn btn-outline-secondary" type="button"
                                onclick="toggleField('cpwd', this)">
                            <i class="bi bi-eye"></i>
                        </button>
                    </div>
                </div>
            </div>

            <div class="mt-4">
                <button type="submit" class="btn btn-danger w-100 py-2">
                    <i class="bi bi-shield-check me-2"></i>Create Super Admin Account
                </button>
            </div>
        </form>

        <hr class="my-3">
        <div class="text-center">
            <a href="${pageContext.request.contextPath}/admin/login" class="text-muted small text-decoration-none">
                <i class="bi bi-arrow-left me-1"></i>Already have an account? Login
            </a>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
function toggleField(id, btn) {
    const f = document.getElementById(id);
    const i = btn.querySelector('i');
    f.type = f.type === 'password' ? 'text' : 'password';
    i.className = f.type === 'password' ? 'bi bi-eye' : 'bi bi-eye-slash';
}
document.getElementById('setupForm').addEventListener('submit', function(e) {
    const p = document.getElementById('pwd').value;
    const c = document.getElementById('cpwd').value;
    if (p !== c) { e.preventDefault(); alert('Passwords do not match!'); }
});
</script>
</body>
</html>
