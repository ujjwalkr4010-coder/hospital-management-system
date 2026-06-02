<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Patient Dashboard - Hospital Management System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/css/style.css" rel="stylesheet">
</head>
<body>

<nav class="navbar navbar-dark fixed-top px-3" style="background:#1a2035;">
    <span class="navbar-brand mb-0 h1"><i class="bi bi-hospital me-2"></i>City Hospital</span>
    <div class="d-flex align-items-center gap-3">
        <span class="text-white-50 small"><i class="bi bi-person me-1"></i>${sessionScope.patientName}</span>
        <a href="${pageContext.request.contextPath}/logout" class="btn btn-outline-light btn-sm">Logout</a>
    </div>
</nav>

<div class="sidebar" style="background:#1a2035;">
    <div class="px-3 mb-3 pt-2">
        <div class="d-flex align-items-center gap-2 py-2">
            <div class="avatar" style="background:#6f42c1;">P</div>
            <div>
                <div class="text-white small fw-semibold">${sessionScope.patientName}</div>
                <div style="color:#6c757d;font-size:0.75rem;">Patient</div>
            </div>
        </div>
    </div>
    <div class="sidebar-heading">Menu</div>
    <nav class="nav flex-column">
        <a class="nav-link active" href="${pageContext.request.contextPath}/patient/dashboard">
            <i class="bi bi-speedometer2"></i>Dashboard
        </a>
        <a class="nav-link" href="${pageContext.request.contextPath}/patient/book-appointment">
            <i class="bi bi-calendar-plus"></i>Book Appointment
        </a>
        <a class="nav-link" href="${pageContext.request.contextPath}/patient/appointments">
            <i class="bi bi-calendar-check"></i>My Appointments
        </a>
        <a class="nav-link" href="${pageContext.request.contextPath}/prescription">
            <i class="bi bi-file-medical"></i>Prescriptions
        </a>
        <a class="nav-link" href="${pageContext.request.contextPath}/billing?action=patient">
            <i class="bi bi-receipt"></i>My Bills
        </a>
        <a class="nav-link" href="${pageContext.request.contextPath}/logout">
            <i class="bi bi-box-arrow-right"></i>Logout
        </a>
    </nav>
</div>

<div class="main-content">
    <div class="mb-4">
        <h4 class="fw-bold mb-1">Patient Dashboard</h4>
        <p class="text-muted mb-0">Welcome back, ${sessionScope.patientName}!</p>
    </div>

    <!-- Stats -->
    <div class="row g-4 mb-4">
        <div class="col-sm-4">
            <div class="stat-card card">
                <div class="card-body d-flex align-items-center gap-3">
                    <div class="stat-icon bg-primary bg-opacity-10 text-primary">
                        <i class="bi bi-calendar-check"></i>
                    </div>
                    <div>
                        <div class="stat-number text-primary">${totalAppointments}</div>
                        <div class="stat-label">Total Appointments</div>
                    </div>
                </div>
            </div>
        </div>
        <div class="col-sm-4">
            <div class="stat-card card">
                <div class="card-body d-flex align-items-center gap-3">
                    <div class="stat-icon bg-warning bg-opacity-10 text-warning">
                        <i class="bi bi-clock"></i>
                    </div>
                    <div>
                        <div class="stat-number text-warning">${pendingAppointments}</div>
                        <div class="stat-label">Pending</div>
                    </div>
                </div>
            </div>
        </div>
        <div class="col-sm-4">
            <div class="stat-card card">
                <div class="card-body d-flex align-items-center gap-3">
                    <div class="stat-icon bg-success bg-opacity-10 text-success">
                        <i class="bi bi-check-circle"></i>
                    </div>
                    <div>
                        <div class="stat-number text-success">${completedAppointments}</div>
                        <div class="stat-label">Completed</div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Quick Actions -->
    <div class="row g-3 mb-4">
        <div class="col-md-4">
            <a href="${pageContext.request.contextPath}/patient/book-appointment"
               class="btn btn-primary w-100 py-3">
                <i class="bi bi-calendar-plus fs-4 d-block mb-1"></i>
                Book Appointment
            </a>
        </div>
        <div class="col-md-4">
            <a href="${pageContext.request.contextPath}/prescription"
               class="btn btn-success w-100 py-3">
                <i class="bi bi-file-medical fs-4 d-block mb-1"></i>
                View Prescriptions
            </a>
        </div>
        <div class="col-md-4">
            <a href="${pageContext.request.contextPath}/billing?action=patient"
               class="btn btn-warning w-100 py-3">
                <i class="bi bi-receipt fs-4 d-block mb-1"></i>
                View Bills
            </a>
        </div>
    </div>

    <!-- Recent Appointments -->
    <div class="content-card card">
        <div class="card-header d-flex justify-content-between align-items-center">
            <span><i class="bi bi-calendar-check me-2"></i>Recent Appointments</span>
            <a href="${pageContext.request.contextPath}/patient/appointments" class="btn btn-sm btn-outline-primary">View All</a>
        </div>
        <div class="card-body p-0">
            <div class="table-responsive">
                <table class="table table-custom mb-0">
                    <thead>
                        <tr>
                            <th>Doctor</th>
                            <th>Specialization</th>
                            <th>Date</th>
                            <th>Time</th>
                            <th>Status</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:choose>
                            <c:when test="${empty appointments}">
                                <tr>
                                    <td colspan="5" class="text-center text-muted py-4">
                                        <i class="bi bi-calendar-x fs-3 d-block mb-2"></i>
                                        No appointments yet.
                                        <a href="${pageContext.request.contextPath}/patient/book-appointment">Book one now</a>
                                    </td>
                                </tr>
                            </c:when>
                            <c:otherwise>
                                <c:forEach var="appt" items="${appointments}" varStatus="loop">
                                    <c:if test="${loop.index < 5}">
                                    <tr>
                                        <td>${appt.doctor.fullName}</td>
                                        <td>${appt.doctor.specialization}</td>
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
                                    </c:if>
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
