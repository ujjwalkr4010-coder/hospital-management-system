<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Patient Login - Hospital Management System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/css/style.css" rel="stylesheet">
</head>
<body>
<div class="auth-wrapper" style="background: linear-gradient(135deg, #1a2035 0%, #6f42c1 100%);">
    <div class="auth-card">
        <div class="auth-logo">
            <i class="bi bi-person-circle text-primary" style="font-size:3rem;"></i>
        </div>
        <h2>Patient Login</h2>
        <p class="subtitle">Hospital Management System</p>

        <% if (request.getAttribute("error") != null) { %>
        <div class="alert alert-danger">
            <i class="bi bi-exclamation-circle me-2"></i><%= request.getAttribute("error") %>
        </div>
        <% } %>
        <% if (request.getAttribute("success") != null) { %>
        <div class="alert alert-success">
            <i class="bi bi-check-circle me-2"></i><%= request.getAttribute("success") %>
        </div>
        <% } %>
        <% if (request.getParameter("msg") != null) { %>
        <div class="alert alert-info">
            <i class="bi bi-info-circle me-2"></i><%= request.getParameter("msg") %>
        </div>
        <% } %>

        <form action="${pageContext.request.contextPath}/patient/login" method="post" novalidate>
            <div class="mb-3">
                <label class="form-label">Email Address</label>
                <div class="input-group">
                    <span class="input-group-text"><i class="bi bi-envelope"></i></span>
                    <input type="email" name="email" class="form-control"
                           placeholder="your@email.com" required>
                </div>
            </div>
            <div class="mb-4">
                <label class="form-label">Password</label>
                <div class="input-group">
                    <span class="input-group-text"><i class="bi bi-lock"></i></span>
                    <input type="password" name="password" id="patPassword"
                           class="form-control" placeholder="Enter password" required>
                    <button class="btn btn-outline-secondary" type="button"
                            onclick="togglePassword('patPassword', this)">
                        <i class="bi bi-eye"></i>
                    </button>
                </div>
            </div>
            <button type="submit" class="btn btn-primary w-100 py-2">
                <i class="bi bi-box-arrow-in-right me-2"></i>Login
            </button>
        </form>

        <hr class="my-4">
        <div class="text-center">
            <p class="mb-2 text-muted small">Don't have an account?</p>
            <a href="${pageContext.request.contextPath}/register" class="btn btn-outline-primary w-100">
                <i class="bi bi-person-plus me-2"></i>Register as Patient
            </a>
        </div>
        <div class="text-center mt-3">
            <a href="${pageContext.request.contextPath}/" class="text-muted small text-decoration-none">
                <i class="bi bi-arrow-left me-1"></i>Back to Home
            </a>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
function togglePassword(fieldId, btn) {
    const field = document.getElementById(fieldId);
    const icon  = btn.querySelector('i');
    field.type  = field.type === 'password' ? 'text' : 'password';
    icon.className = field.type === 'password' ? 'bi bi-eye' : 'bi bi-eye-slash';
}
</script>
</body>
</html>
