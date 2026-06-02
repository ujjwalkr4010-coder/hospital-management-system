<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Doctor Login - Hospital Management System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/css/style.css" rel="stylesheet">
</head>
<body>
<div class="auth-wrapper" style="background: linear-gradient(135deg, #1a2035 0%, #198754 100%);">
    <div class="auth-card">
        <div class="auth-logo">
            <i class="bi bi-person-badge-fill text-success" style="font-size:3rem;"></i>
        </div>
        <h2>Doctor Login</h2>
        <p class="subtitle">Hospital Management System</p>

        <% if (request.getAttribute("error") != null) { %>
        <div class="alert alert-danger">
            <i class="bi bi-exclamation-circle me-2"></i><%= request.getAttribute("error") %>
        </div>
        <% } %>
        <% if (request.getParameter("msg") != null) { %>
        <div class="alert alert-success">
            <i class="bi bi-check-circle me-2"></i><%= request.getParameter("msg") %>
        </div>
        <% } %>

        <form action="${pageContext.request.contextPath}/doctor/login" method="post" novalidate>
            <div class="mb-3">
                <label class="form-label">Email Address</label>
                <div class="input-group">
                    <span class="input-group-text"><i class="bi bi-envelope"></i></span>
                    <input type="email" name="email" class="form-control"
                           placeholder="doctor@hospital.com" required>
                </div>
            </div>
            <div class="mb-4">
                <label class="form-label">Password</label>
                <div class="input-group">
                    <span class="input-group-text"><i class="bi bi-lock"></i></span>
                    <input type="password" name="password" id="docPassword"
                           class="form-control" placeholder="Enter password" required>
                    <button class="btn btn-outline-secondary" type="button"
                            onclick="togglePassword('docPassword', this)">
                        <i class="bi bi-eye"></i>
                    </button>
                </div>
            </div>
            <button type="submit" class="btn btn-success w-100 py-2">
                <i class="bi bi-box-arrow-in-right me-2"></i>Login as Doctor
            </button>
        </form>

        <hr class="my-4">
        <div class="text-center">
            <small class="text-muted">
                <a href="${pageContext.request.contextPath}/" class="text-decoration-none">
                    <i class="bi bi-arrow-left me-1"></i>Back to Home
                </a>
            </small>
        </div>
        <div class="text-center mt-2">
            <small class="text-muted">Sample: <strong>rajesh@hospital.com</strong> / <strong>admin123</strong></small>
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
