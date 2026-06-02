<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Doctor Dashboard - Hospital Management System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/css/style.css" rel="stylesheet">
</head>
<body>

<nav class="navbar navbar-dark fixed-top px-3" style="background:#1a2035;">
    <span class="navbar-brand mb-0 h1"><i class="bi bi-hospital me-2"></i>City Hospital</span>
    <div class="d-flex align-items-center gap-3">
        <span class="text-white-50 small"><i class="bi bi-person-badge me-1"></i>${sessionScope.doctorName}</span>
        <a href="${pageContext.request.contextPath}/logout" class="btn btn-outline-light btn-sm">Logout</a>
    </div>
</nav>

<div class="sidebar" style="background:#1a2035;">
    <div class="px-3 mb-3 pt-2">
        <div class="d-flex align-items-center gap-2 py-2">
            <div class="avatar" style="background:#198754;">D</div>
            <div>
                <div class="text-white small fw-semibold">${sessionScope.doctorName}</div>
                <div style="color:#6c757d;font-size:0.75rem;">
                    <c:if test="${doctor != null}">${doctor.specialization}</c:if>
                </div>
            </div>
        </div>
    </div>
    <div class="sidebar-heading">Menu</div>
    <nav class="nav flex-column">
        <a class="nav-link active" href="${pageContext.request.contextPath}/doctor/dashboard">
            <i class="bi bi-speedometer2"></i>Dashboard
        </a>
        <a class="nav-link" href="${pageContext.request.contextPath}/logout">
            <i class="bi bi-box-arrow-right"></i>Logout
        </a>
    </nav>
</div>

<div class="main-content">
    <div class="mb-4">
        <h4 class="fw-bold mb-1">Doctor Dashboard</h4>
        <p class="text-muted mb-0">Welcome, ${sessionScope.doctorName}!</p>
    </div>

    <c:if test="${param.success != null}">
        <div class="alert alert-success alert-dismissible fade show">
            <i class="bi bi-check-circle me-2"></i>${param.success}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>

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

    <!-- Appointments Table -->
    <div class="content-card card">
        <div class="card-header"><i class="bi bi-calendar-check me-2"></i>My Appointments</div>
        <div class="card-body p-0">
            <div class="table-responsive">
                <table class="table table-custom mb-0">
                    <thead>
                        <tr>
                            <th>#</th>
                            <th>Patient</th>
                            <th>Date</th>
                            <th>Time</th>
                            <th>Reason</th>
                            <th>Status</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:choose>
                            <c:when test="${empty appointments}">
                                <tr>
                                    <td colspan="7" class="text-center text-muted py-5">
                                        <i class="bi bi-calendar-x fs-2 d-block mb-2"></i>No appointments assigned
                                    </td>
                                </tr>
                            </c:when>
                            <c:otherwise>
                                <c:forEach var="appt" items="${appointments}" varStatus="loop">
                                <tr>
                                    <td>${loop.count}</td>
                                    <td>
                                        <div class="fw-semibold">${appt.patient.fullName}</div>
                                        <small class="text-muted">${appt.patient.phone}</small>
                                    </td>
                                    <td><fmt:formatDate value="${appt.appointmentDate}" pattern="dd MMM yyyy"/></td>
                                    <td>${appt.timeSlot}</td>
                                    <td>${appt.reason}</td>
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
                                    <td>
                                        <c:if test="${appt.status == 'Pending' || appt.status == 'Confirmed'}">
                                            <a href="${pageContext.request.contextPath}/prescription?action=add&appointmentId=${appt.appointmentId}"
                                               class="btn btn-sm btn-success">
                                                <i class="bi bi-file-medical me-1"></i>Prescribe
                                            </a>
                                        </c:if>
                                        <c:if test="${appt.status == 'Completed'}">
                                            <span class="text-muted small">Done</span>
                                        </c:if>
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
