<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Add Admin - Hospital Management System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/css/style.css" rel="stylesheet">
</head>
<body>

<nav class="navbar navbar-dark bg-dark fixed-top px-3">
    <span class="navbar-brand mb-0 h1"><i class="bi bi-hospital me-2"></i>City Hospital</span>
    <div class="d-flex gap-2 align-items-center">
        <span class="text-white-50 small">${sessionScope.adminName}</span>
        <a href="${pageContext.request.contextPath}/logout" class="btn btn-outline-light btn-sm">Logout</a>
    </div>
</nav>

<!-- Sidebar -->
<div class="sidebar">
    <div class="sidebar-heading">Main Menu</div>
    <nav class="nav flex-column">
        <a class="nav-link" href="${pageContext.request.contextPath}/admin/dashboard"><i class="bi bi-speedometer2"></i>Dashboard</a>
        <a class="nav-link" href="${pageContext.request.contextPath}/admin/doctors"><i class="bi bi-person-badge"></i>Doctors</a>
        <a class="nav-link" href="${pageContext.request.contextPath}/admin/patients"><i class="bi bi-people"></i>Patients</a>
        <a class="nav-link" href="${pageContext.request.contextPath}/admin/appointments"><i class="bi bi-calendar-check"></i>Appointments</a>
        <a class="nav-link" href="${pageContext.request.contextPath}/billing"><i class="bi bi-receipt"></i>Billing</a>
        <div class="sidebar-heading">Admin Management</div>
        <a class="nav-link" href="${pageContext.request.contextPath}/admin/add-doctor"><i class="bi bi-person-plus"></i>Add Doctor</a>
        <a class="nav-link active" href="${pageContext.request.contextPath}/admin/add-admin"><i class="bi bi-shield-plus"></i>Add Admin</a>
        <a class="nav-link" href="${pageContext.request.contextPath}/admin/manage-admins"><i class="bi bi-shield-check"></i>Manage Admins</a>
        <a class="nav-link" href="${pageContext.request.contextPath}/logout"><i class="bi bi-box-arrow-right"></i>Logout</a>
    </nav>
</div>

<div class="main-content">
    <div class="mb-4">
        <h4 class="fw-bold mb-1">Add New Admin</h4>
        <p class="text-muted mb-0">Only trusted admins can create new admin accounts</p>
    </div>

    <!-- Security Notice -->
    <div class="alert alert-info mb-4">
        <i class="bi bi-shield-lock me-2"></i>
        <strong>Restricted Action:</strong> You are creating a new admin account.
        Admin accounts have full system access. Only create accounts for trusted staff.
    </div>

    <c:if test="${error != null}">
        <div class="alert alert-danger alert-dismissible fade show">
            <i class="bi bi-x-circle me-2"></i>${error}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>

    <div class="content-card card">
        <div class="card-header">
            <i class="bi bi-shield-plus me-2"></i>New Admin Account Details
        </div>
        <div class="card-body">
            <form action="${pageContext.request.contextPath}/admin/add-admin" method="post"
                  novalidate id="addAdminForm">
                <div class="row g-3">

                    <div class="col-md-6">
                        <label class="form-label">Full Name <span class="text-danger">*</span></label>
                        <input type="text" name="fullName" class="form-control"
                               placeholder="e.g. Priya Sharma" required>
                    </div>

                    <div class="col-md-6">
                        <label class="form-label">Username <span class="text-danger">*</span></label>
                        <input type="text" name="username" class="form-control"
                               placeholder="e.g. admin2" required>
                        <small class="text-muted">Must be unique. Lowercase letters and numbers only.</small>
                    </div>

                    <div class="col-md-6">
                        <label class="form-label">Email Address <span class="text-danger">*</span></label>
                        <input type="email" name="email" class="form-control"
                               placeholder="admin2@hospital.com" required>
                    </div>

                    <div class="col-md-6">
                        <label class="form-label">Phone Number</label>
                        <input type="tel" name="phone" class="form-control"
                               placeholder="10-digit mobile number">
                    </div>

                    <div class="col-md-6">
                        <label class="form-label">Password <span class="text-danger">*</span></label>
                        <div class="input-group">
                            <input type="password" name="password" id="adminPwd"
                                   class="form-control" placeholder="Min 8 characters"
                                   required minlength="8">
                            <button class="btn btn-outline-secondary" type="button"
                                    onclick="toggleField('adminPwd', this)">
                                <i class="bi bi-eye"></i>
                            </button>
                        </div>
                    </div>

                    <div class="col-md-6">
                        <label class="form-label">Confirm Password <span class="text-danger">*</span></label>
                        <div class="input-group">
                            <input type="password" name="confirmPassword" id="adminCpwd"
                                   class="form-control" placeholder="Re-enter password" required>
                            <button class="btn btn-outline-secondary" type="button"
                                    onclick="toggleField('adminCpwd', this)">
                                <i class="bi bi-eye"></i>
                            </button>
                        </div>
                    </div>

                </div>

                <hr class="my-4">
                <div class="d-flex gap-2">
                    <button type="submit" class="btn btn-danger px-4">
                        <i class="bi bi-shield-check me-2"></i>Create Admin Account
                    </button>
                    <a href="${pageContext.request.contextPath}/admin/manage-admins"
                       class="btn btn-outline-secondary px-4">
                        <i class="bi bi-x-circle me-2"></i>Cancel
                    </a>
                </div>
            </form>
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
document.getElementById('addAdminForm').addEventListener('submit', function(e) {
    const p = document.getElementById('adminPwd').value;
    const c = document.getElementById('adminCpwd').value;
    if (p !== c) {
        e.preventDefault();
        alert('Passwords do not match!');
    }
});
</script>
</body>
</html>
