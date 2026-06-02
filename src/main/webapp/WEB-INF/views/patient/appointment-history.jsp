<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>My Appointments - Patient</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/css/style.css" rel="stylesheet">
</head>
<body>

<nav class="navbar navbar-dark fixed-top px-3" style="background:#1a2035;">
    <span class="navbar-brand mb-0 h1"><i class="bi bi-hospital me-2"></i>City Hospital</span>
    <a href="${pageContext.request.contextPath}/logout" class="btn btn-outline-light btn-sm">Logout</a>
</nav>

<div class="sidebar" style="background:#1a2035;">
    <div class="sidebar-heading">Menu</div>
    <nav class="nav flex-column">
        <a class="nav-link" href="${pageContext.request.contextPath}/patient/dashboard"><i class="bi bi-speedometer2"></i>Dashboard</a>
        <a class="nav-link" href="${pageContext.request.contextPath}/patient/book-appointment"><i class="bi bi-calendar-plus"></i>Book Appointment</a>
        <a class="nav-link active" href="${pageContext.request.contextPath}/patient/appointments"><i class="bi bi-calendar-check"></i>My Appointments</a>
        <a class="nav-link" href="${pageContext.request.contextPath}/prescription"><i class="bi bi-file-medical"></i>Prescriptions</a>
        <a class="nav-link" href="${pageContext.request.contextPath}/billing?action=patient"><i class="bi bi-receipt"></i>My Bills</a>
        <a class="nav-link" href="${pageContext.request.contextPath}/logout"><i class="bi bi-box-arrow-right"></i>Logout</a>
    </nav>
</div>

<div class="main-content">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h4 class="fw-bold mb-1">My Appointments</h4>
            <p class="text-muted mb-0">View and manage your appointment history</p>
        </div>
        <a href="${pageContext.request.contextPath}/patient/book-appointment" class="btn btn-primary">
            <i class="bi bi-calendar-plus me-2"></i>Book New
        </a>
    </div>

    <c:if test="${param.success != null}">
        <div class="alert alert-success alert-dismissible fade show">
            <i class="bi bi-check-circle me-2"></i>${param.success}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>
    <c:if test="${param.error != null}">
        <div class="alert alert-danger alert-dismissible fade show">
            <i class="bi bi-exclamation-circle me-2"></i>${param.error}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>

    <div class="content-card card">
        <div class="card-header">
            <i class="bi bi-calendar-check me-2"></i>Appointment History
            <span class="badge bg-primary ms-2">${appointments.size()}</span>
        </div>
        <div class="card-body p-0">
            <div class="table-responsive">
                <table class="table table-custom mb-0">
                    <thead>
                        <tr>
                            <th>#</th>
                            <th>Doctor</th>
                            <th>Specialization</th>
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
                                    <td colspan="8" class="text-center text-muted py-5">
                                        <i class="bi bi-calendar-x fs-2 d-block mb-2"></i>
                                        No appointments found.
                                        <a href="${pageContext.request.contextPath}/patient/book-appointment">Book your first appointment</a>
                                    </td>
                                </tr>
                            </c:when>
                            <c:otherwise>
                                <c:forEach var="appt" items="${appointments}" varStatus="loop">
                                <tr>
                                    <td>${loop.count}</td>
                                    <td>
                                        <div class="fw-semibold">${appt.doctor.fullName}</div>
                                        <small class="text-muted">₹${appt.doctor.consultationFee}</small>
                                    </td>
                                    <td>${appt.doctor.specialization}</td>
                                    <td><fmt:formatDate value="${appt.appointmentDate}" pattern="dd MMM yyyy"/></td>
                                    <td>${appt.timeSlot}</td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${not empty appt.reason}">${appt.reason}</c:when>
                                            <c:otherwise><span class="text-muted">—</span></c:otherwise>
                                        </c:choose>
                                    </td>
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
                                            <a href="${pageContext.request.contextPath}/patient/cancel-appointment?id=${appt.appointmentId}"
                                               class="btn btn-sm btn-outline-danger"
                                               onclick="return confirm('Cancel this appointment?')">
                                                <i class="bi bi-x-circle me-1"></i>Cancel
                                            </a>
                                        </c:if>
                                        <c:if test="${appt.status == 'Completed'}">
                                            <a href="${pageContext.request.contextPath}/prescription?appointmentId=${appt.appointmentId}"
                                               class="btn btn-sm btn-outline-success">
                                                <i class="bi bi-file-medical me-1"></i>Rx
                                            </a>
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
