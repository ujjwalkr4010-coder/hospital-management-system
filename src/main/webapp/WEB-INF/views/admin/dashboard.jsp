<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - Hospital Management System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/css/style.css" rel="stylesheet">
</head>
<body>

<!-- ===== TOP NAVBAR ===== -->
<nav class="navbar navbar-dark bg-dark fixed-top px-3">
    <span class="navbar-brand mb-0 h1">
        <i class="bi bi-hospital me-2"></i>City Hospital
    </span>
    <div class="d-flex align-items-center gap-3">
        <span class="text-white-50 small">
            <i class="bi bi-person-circle me-1"></i>
            ${sessionScope.adminName}
        </span>
        <a href="${pageContext.request.contextPath}/logout" class="btn btn-outline-light btn-sm">
            <i class="bi bi-box-arrow-right me-1"></i>Logout
        </a>
    </div>
</nav>

<!-- ===== SIDEBAR ===== -->
<div class="sidebar">
    <div class="px-3 mb-3">
        <div class="d-flex align-items-center gap-2 py-2">
            <div class="avatar">A</div>
            <div>
                <div class="text-white small fw-semibold">${sessionScope.adminName}</div>
                <div style="color:#6c757d;font-size:0.75rem;">Administrator</div>
            </div>
        </div>
    </div>

    <div class="sidebar-heading">Main Menu</div>
    <nav class="nav flex-column">
        <a class="nav-link active" href="${pageContext.request.contextPath}/admin/dashboard">
            <i class="bi bi-speedometer2"></i>Dashboard
        </a>
        <a class="nav-link" href="${pageContext.request.contextPath}/admin/doctors">
            <i class="bi bi-person-badge"></i>Doctors
        </a>
        <a class="nav-link" href="${pageContext.request.contextPath}/admin/patients">
            <i class="bi bi-people"></i>Patients
        </a>
        <a class="nav-link" href="${pageContext.request.contextPath}/admin/appointments">
            <i class="bi bi-calendar-check"></i>Appointments
        </a>
        <a class="nav-link" href="${pageContext.request.contextPath}/billing">
            <i class="bi bi-receipt"></i>Billing
        </a>
        <div class="sidebar-heading">Management</div>
        <a class="nav-link" href="${pageContext.request.contextPath}/admin/add-doctor">
            <i class="bi bi-person-plus"></i>Add Doctor
        </a>
        <a class="nav-link" href="${pageContext.request.contextPath}/admin/add-admin">
            <i class="bi bi-shield-plus"></i>Add Admin
        </a>
        <a class="nav-link" href="${pageContext.request.contextPath}/admin/manage-admins">
            <i class="bi bi-shield-check"></i>Manage Admins
        </a>
        <a class="nav-link" href="${pageContext.request.contextPath}/logout">
            <i class="bi bi-box-arrow-right"></i>Logout
        </a>
    </nav>
</div>

<!-- ===== MAIN CONTENT ===== -->
<div class="main-content">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h4 class="fw-bold mb-1">Admin Dashboard</h4>
            <p class="text-muted mb-0">Welcome back, ${sessionScope.adminName}!</p>
        </div>
        <div class="text-muted small">
            <i class="bi bi-calendar3 me-1"></i>
            <jsp:useBean id="now" class="java.util.Date"/>
            <fmt:formatDate value="${now}" pattern="dd MMM yyyy"/>
        </div>
    </div>

    <!-- ===== STAT CARDS ===== -->
    <div class="row g-4 mb-4">
        <div class="col-sm-6 col-xl-3">
            <div class="stat-card card">
                <div class="card-body d-flex align-items-center gap-3">
                    <div class="stat-icon bg-primary bg-opacity-10 text-primary">
                        <i class="bi bi-person-badge"></i>
                    </div>
                    <div>
                        <div class="stat-number text-primary">${totalDoctors}</div>
                        <div class="stat-label">Total Doctors</div>
                    </div>
                </div>
            </div>
        </div>
        <div class="col-sm-6 col-xl-3">
            <div class="stat-card card">
                <div class="card-body d-flex align-items-center gap-3">
                    <div class="stat-icon bg-success bg-opacity-10 text-success">
                        <i class="bi bi-people"></i>
                    </div>
                    <div>
                        <div class="stat-number text-success">${totalPatients}</div>
                        <div class="stat-label">Total Patients</div>
                    </div>
                </div>
            </div>
        </div>
        <div class="col-sm-6 col-xl-3">
            <div class="stat-card card">
                <div class="card-body d-flex align-items-center gap-3">
                    <div class="stat-icon bg-warning bg-opacity-10 text-warning">
                        <i class="bi bi-calendar-check"></i>
                    </div>
                    <div>
                        <div class="stat-number text-warning">${totalAppointments}</div>
                        <div class="stat-label">Total Appointments</div>
                    </div>
                </div>
            </div>
        </div>
        <div class="col-sm-6 col-xl-3">
            <div class="stat-card card">
                <div class="card-body d-flex align-items-center gap-3">
                    <div class="stat-icon bg-info bg-opacity-10 text-info">
                        <i class="bi bi-currency-rupee"></i>
                    </div>
                    <div>
                        <div class="stat-number text-info">
                            ₹<fmt:formatNumber value="${totalRevenue}" maxFractionDigits="0"/>
                        </div>
                        <div class="stat-label">Total Revenue</div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- ===== RECENT APPOINTMENTS TABLE ===== -->
    <div class="content-card card">
        <div class="card-header d-flex justify-content-between align-items-center">
            <span><i class="bi bi-calendar-check me-2"></i>Recent Appointments</span>
            <a href="${pageContext.request.contextPath}/admin/appointments" class="btn btn-sm btn-outline-primary">
                View All
            </a>
        </div>
        <div class="card-body p-0">
            <div class="table-responsive">
                <table class="table table-custom mb-0">
                    <thead>
                        <tr>
                            <th>#</th>
                            <th>Patient</th>
                            <th>Doctor</th>
                            <th>Date</th>
                            <th>Time</th>
                            <th>Status</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:choose>
                            <c:when test="${empty recentAppointments}">
                                <tr>
                                    <td colspan="6" class="text-center text-muted py-4">
                                        <i class="bi bi-calendar-x fs-3 d-block mb-2"></i>
                                        No appointments found
                                    </td>
                                </tr>
                            </c:when>
                            <c:otherwise>
                                <c:forEach var="appt" items="${recentAppointments}" varStatus="loop">
                                <tr>
                                    <td>${loop.count}</td>
                                    <td>
                                        <div class="d-flex align-items-center gap-2">
                                            <div class="avatar" style="width:30px;height:30px;font-size:0.75rem;">
                                                ${appt.patient.fullName.charAt(0)}
                                            </div>
                                            ${appt.patient.fullName}
                                        </div>
                                    </td>
                                    <td>${appt.doctor.fullName}</td>
                                    <td><fmt:formatDate value="${appt.appointmentDate}" pattern="dd MMM yyyy"/></td>
                                    <td>${appt.timeSlot}</td>
                                    <td>
                                        <span class="badge-status
                                            <c:choose>
                                                <c:when test="${appt.status == 'Pending'}">badge-pending</c:when>
                                                <c:when test="${appt.status == 'Confirmed'}">badge-confirmed</c:when>
                                                <c:when test="${appt.status == 'Completed'}">badge-completed</c:when>
                                                <c:otherwise>badge-cancelled</c:otherwise>
                                            </c:choose>">
                                            ${appt.status}
                                        </span>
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
