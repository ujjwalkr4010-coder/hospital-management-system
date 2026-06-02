<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Add Prescription - Doctor</title>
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
        <a class="nav-link" href="${pageContext.request.contextPath}/doctor/dashboard">
            <i class="bi bi-speedometer2"></i>Dashboard
        </a>
        <a class="nav-link" href="${pageContext.request.contextPath}/logout">
            <i class="bi bi-box-arrow-right"></i>Logout
        </a>
    </nav>
</div>

<div class="main-content">
    <div class="mb-4">
        <h4 class="fw-bold mb-1">Add Prescription</h4>
        <p class="text-muted mb-0">Write diagnosis and prescription for the patient</p>
    </div>

    <!-- Patient Info Card -->
    <c:if test="${appointment != null}">
    <div class="content-card card mb-4">
        <div class="card-header"><i class="bi bi-person me-2"></i>Patient Information</div>
        <div class="card-body">
            <div class="row">
                <div class="col-md-3">
                    <small class="text-muted d-block">Patient Name</small>
                    <strong>${appointment.patient.fullName}</strong>
                </div>
                <div class="col-md-3">
                    <small class="text-muted d-block">Phone</small>
                    <strong>${appointment.patient.phone}</strong>
                </div>
                <div class="col-md-3">
                    <small class="text-muted d-block">Appointment Date</small>
                    <strong><fmt:formatDate value="${appointment.appointmentDate}" pattern="dd MMM yyyy"/></strong>
                </div>
                <div class="col-md-3">
                    <small class="text-muted d-block">Time Slot</small>
                    <strong>${appointment.timeSlot}</strong>
                </div>
            </div>
            <c:if test="${not empty appointment.reason}">
            <div class="mt-3">
                <small class="text-muted d-block">Reason for Visit</small>
                <strong>${appointment.reason}</strong>
            </div>
            </c:if>
        </div>
    </div>

    <!-- Prescription Form -->
    <div class="content-card card">
        <div class="card-header"><i class="bi bi-file-medical me-2"></i>Prescription Details</div>
        <div class="card-body">
            <form action="${pageContext.request.contextPath}/prescription" method="post">
                <!-- Hidden fields -->
                <input type="hidden" name="appointmentId" value="${appointment.appointmentId}">
                <input type="hidden" name="patientId"     value="${appointment.patient.patientId}">

                <div class="row g-3">
                    <div class="col-12">
                        <label class="form-label">Diagnosis <span class="text-danger">*</span></label>
                        <textarea name="diagnosis" class="form-control" rows="3"
                                  placeholder="Enter diagnosis details..." required></textarea>
                    </div>
                    <div class="col-12">
                        <label class="form-label">Medicines / Prescription</label>
                        <textarea name="medicines" class="form-control" rows="4"
                                  placeholder="e.g. Paracetamol 500mg - 3 times daily after meals&#10;Amoxicillin 250mg - 2 times daily&#10;Vitamin C - Once daily"></textarea>
                        <small class="text-muted">Enter each medicine on a new line</small>
                    </div>
                    <div class="col-12">
                        <label class="form-label">Instructions / Advice</label>
                        <textarea name="instructions" class="form-control" rows="3"
                                  placeholder="e.g. Rest for 3 days, drink plenty of water, avoid spicy food..."></textarea>
                    </div>
                    <div class="col-md-4">
                        <label class="form-label">Follow-up Date</label>
                        <input type="date" name="followUpDate" class="form-control"
                               min="<%= new java.text.SimpleDateFormat("yyyy-MM-dd").format(new java.util.Date()) %>">
                    </div>
                </div>

                <hr class="my-4">
                <div class="d-flex gap-2">
                    <button type="submit" class="btn btn-success px-4">
                        <i class="bi bi-check-circle me-2"></i>Save Prescription
                    </button>
                    <a href="${pageContext.request.contextPath}/doctor/dashboard" class="btn btn-outline-secondary px-4">
                        <i class="bi bi-arrow-left me-2"></i>Back
                    </a>
                </div>
            </form>
        </div>
    </div>
    </c:if>

    <c:if test="${appointment == null}">
        <div class="alert alert-danger">Appointment not found.</div>
    </c:if>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
