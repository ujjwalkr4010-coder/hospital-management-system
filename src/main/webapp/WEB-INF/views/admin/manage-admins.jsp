<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Manage Admins - Hospital Management System</title>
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
        <a class="nav-link" href="${pageContext.request.contextPath}/admin/add-admin"><i class="bi bi-shield-plus"></i>Add Admin</a>
        <a class="nav-link active" href="${pageContext.request.contextPath}/admin/manage-admins"><i class="bi bi-shield-check"></i>Manage Admins</a>
        <a class="nav-link" href="${pageContext.request.contextPath}/logout"><i class="bi bi-box-arrow-right"></i>Logout</a>
    </nav>
</div>

<div class="main-content">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h4 class="fw-bold mb-1">Manage Admin Accounts</h4>
            <p class="text-muted mb-0">View all admin accounts in the system</p>
        </div>
        <a href="${pageContext.request.contextPath}/admin/add-admin" class="btn btn-danger">
            <i class="bi bi-shield-plus me-2"></i>Add New Admin
        </a>
    </div>

    <c:if test="${param.success != null}">
        <div class="alert alert-success alert-dismissible fade show">
            <i class="bi bi-check-circle me-2"></i>${param.success}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>

    <!-- Security Info Box -->
    <div class="alert alert-warning mb-4">
        <i class="bi bi-shield-exclamation me-2"></i>
        <strong>Security Notice:</strong> Admin accounts have full system access.
        Only create accounts for trusted hospital staff. Admin accounts can only be
        created by existing logged-in admins — never publicly.
    </div>

    <div class="content-card card">
        <div class="card-header">
            <i class="bi bi-shield-check me-2"></i>All Admin Accounts
            <span class="badge bg-danger ms-2">${admins.size()}</span>
        </div>
        <div class="card-body p-0">
            <div class="table-responsive">
                <table class="table table-custom mb-0">
                    <thead>
                        <tr>
                            <th>#</th>
                            <th>Name</th>
                            <th>Username</th>
                            <th>Email</th>
                            <th>Phone</th>
                            <th>Created On</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:choose>
                            <c:when test="${empty admins}">
                                <tr>
                                    <td colspan="7" class="text-center text-muted py-5">
                                        No admin accounts found.
                                    </td>
                                </tr>
                            </c:when>
                            <c:otherwise>
                                <c:forEach var="a" items="${admins}" varStatus="loop">
                                <tr>
                                    <td>${loop.count}</td>
                                    <td>
                                        <div class="d-flex align-items-center gap-2">
                                            <div class="avatar" style="background:#dc3545;width:32px;height:32px;font-size:0.75rem;">
                                                ${a.fullName.charAt(0)}
                                            </div>
                                            <div>
                                                <div class="fw-semibold">${a.fullName}</div>
                                                <%-- Mark current logged-in admin --%>
                                                <c:if test="${a.adminId == sessionScope.adminId}">
                                                    <small class="badge bg-success">You</small>
                                                </c:if>
                                            </div>
                                        </div>
                                    </td>
                                    <td><code>${a.username}</code></td>
                                    <td>${a.email}</td>
                                    <td>${a.phone}</td>
                                    <td><fmt:formatDate value="${a.createdAt}" pattern="dd MMM yyyy"/></td>
                                    <td>
                                        <%-- Cannot delete yourself --%>
                                        <c:choose>
                                            <c:when test="${a.adminId == sessionScope.adminId}">
                                                <span class="text-muted small">Current Session</span>
                                            </c:when>
                                            <c:otherwise>
                                                <a href="${pageContext.request.contextPath}/admin/delete-admin?id=${a.adminId}"
                                                   class="btn btn-sm btn-outline-danger"
                                                   onclick="return confirm('Delete admin account for ${a.fullName}? This cannot be undone.')">
                                                    <i class="bi bi-trash"></i>
                                                </a>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                </tr>
                                </c:forEach>
                            </c:otherwise>
                        </c:choose>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
