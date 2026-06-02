<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>My Prescriptions - Patient</title>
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
        <a class="nav-link" href="${pageContext.request.contextPath}/patient/appointments"><i class="bi bi-calendar-check"></i>My Appointments</a>
        <a class="nav-link active" href="${pageContext.request.contextPath}/prescription"><i class="bi bi-file-medical"></i>Prescriptions</a>
        <a class="nav-link" href="${pageContext.request.contextPath}/billing?action=patient"><i class="bi bi-receipt"></i>My Bills</a>
        <a class="nav-link" href="${pageContext.request.contextPath}/logout"><i class="bi bi-box-arrow-right"></i>Logout</a>
    </nav>
</div>

<div class="main-content">
    <div class="mb-4">
        <h4 class="fw-bold mb-1">My Prescriptions</h4>
        <p class="text-muted mb-0">View all prescriptions from your doctors</p>
    </div>

    <c:choose>
        <c:when test="${empty prescriptions}">
            <div class="content-card card">
                <div class="card-body text-center py-5">
                    <i class="bi bi-file-medical fs-1 text-muted d-block mb-3"></i>
                    <h5 class="text-muted">No prescriptions yet</h5>
                    <p class="text-muted">Your prescriptions will appear here after your doctor completes a consultation.</p>
                    <a href="${pageContext.request.contextPath}/patient/book-appointment" class="btn btn-primary">
                        Book an Appointment
                    </a>
                </div>
            </div>
        </c:when>
        <c:otherwise>
            <c:forEach var="rx" items="${prescriptions}">
            <div class="content-card card mb-4">
                <div class="card-header d-flex justify-content-between align-items-center">
                    <span>
                        <i class="bi bi-file-medical me-2 text-success"></i>
                        Prescription #${rx.prescriptionId}
                    </span>
                    <small class="text-muted">
                        <fmt:formatDate value="${rx.createdAt}" pattern="dd MMM yyyy"/>
                    </small>
                </div>
                <div class="card-body">
                    <div class="row mb-3">
                        <div class="col-md-4">
                            <small class="text-muted d-block">Doctor</small>
                            <strong>${rx.doctor.fullName}</strong>
                            <div class="text-muted small">${rx.doctor.specialization}</div>
                        </div>
                        <div class="col-md-4">
                            <small class="text-muted d-block">Appointment Date</small>
                            <strong>
                                <fmt:formatDate value="${rx.appointment.appointmentDate}" pattern="dd MMM yyyy"/>
                            </strong>
                        </div>
                        <c:if test="${rx.followUpDate != null}">
                        <div class="col-md-4">
                            <small class="text-muted d-block">Follow-up Date</small>
                            <strong class="text-warning">
                                <fmt:formatDate value="${rx.followUpDate}" pattern="dd MMM yyyy"/>
                            </strong>
                        </div>
                        </c:if>
                    </div>

                    <div class="mb-3">
                        <small class="text-muted d-block mb-1">Diagnosis</small>
                        <div class="p-3 bg-light rounded">${rx.diagnosis}</div>
                    </div>

                    <c:if test="${not empty rx.medicines}">
                    <div class="mb-3">
                        <small class="text-muted d-block mb-1">Medicines / Prescription</small>
                        <div class="p-3 bg-light rounded" style="white-space: pre-line;">${rx.medicines}</div>
                    </div>
                    </c:if>

                    <c:if test="${not empty rx.instructions}">
                    <div>
                        <small class="text-muted d-block mb-1">Instructions</small>
                        <div class="p-3 bg-light rounded">${rx.instructions}</div>
                    </div>
                    </c:if>
                </div>
            </div>
            </c:forEach>
        </c:otherwise>
    </c:choose>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
