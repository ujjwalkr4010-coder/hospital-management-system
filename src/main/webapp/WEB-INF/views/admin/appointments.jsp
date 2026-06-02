<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>All Appointments - Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/css/style.css" rel="stylesheet">
</head>
<body>

<nav class="navbar navbar-dark bg-dark fixed-top px-3">
    <span class="navbar-brand mb-0 h1"><i class="bi bi-hospital me-2"></i>City Hospital</span>
    <a href="${pageContext.request.contextPath}/logout" class="btn btn-outline-light btn-sm">Logout</a>
</nav>

<div class="sidebar">
    <div class="sidebar-heading">Main Menu</div>
    <nav class="nav flex-column">
        <a class="nav-link" href="${pageContext.request.contextPath}/admin/dashboard"><i class="bi bi-speedometer2"></i>Dashboard</a>
        <a class="nav-link" href="${pageContext.request.contextPath}/admin/doctors"><i class="bi bi-person-badge"></i>Doctors</a>
        <a class="nav-link" href="${pageContext.request.contextPath}/admin/patients"><i class="bi bi-people"></i>Patients</a>
        <a class="nav-link active" href="${pageContext.request.contextPath}/admin/appointments"><i class="bi bi-calendar-check"></i>Appointments</a>
        <a class="nav-link" href="${pageContext.request.contextPath}/billing"><i class="bi bi-receipt"></i>Billing</a>
        <a class="nav-link" href="${pageContext.request.contextPath}/logout"><i class="bi bi-box-arrow-right"></i>Logout</a>
    </nav>
</div>

<div class="main-content">
    <div class="mb-4">
        <h4 class="fw-bold mb-1">All Appointments</h4>
        <p class="text-muted mb-0">Manage and update appointment statuses</p>
    </div>

    <c:if test="${param.success != null}">
        <div class="alert alert-success alert-dismissible fade show">
            <i class="bi bi-check-circle me-2"></i>${param.success}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>

    <div class="content-card card">
        <div class="card-header">
            <i class="bi bi-calendar-check me-2"></i>Appointments
            <span class="badge bg-primary ms-2">${appointments.size()}</span>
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
                            <th>Reason</th>
                            <th>Status</th>
                            <th>Update Status</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:choose>
                            <c:when test="${empty appointments}">
                                <tr>
                                    <td colspan="8" class="text-center text-muted py-5">
                                        <i class="bi bi-calendar-x fs-2 d-block mb-2"></i>No appointments found
                                    </td>
                                </tr>
                            </c:when>
                            <c:otherwise>
                                <c:forEach var="appt" items="${appointments}" varStatus="loop">
                                <tr>
                                    <td>${loop.count}</td>
                                    <td>${appt.patient.fullName}</td>
                                    <td>${appt.doctor.fullName}</td>
                                    <td><fmt:formatDate value="${appt.appointmentDate}" pattern="dd MMM yyyy"/></td>
                                    <td>${appt.timeSlot}</td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${not empty appt.reason}">
                                                <span title="${appt.reason}">
                                                    ${appt.reason.length() > 20 ? appt.reason.substring(0,20).concat('...') : appt.reason}
                                                </span>
                                            </c:when>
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
                                        <div class="d-flex gap-1">
                                            <a href="${pageContext.request.contextPath}/admin/appointments?action=updateStatus&id=${appt.appointmentId}&status=Confirmed"
                                               class="btn btn-sm btn-outline-info" title="Confirm">
                                                <i class="bi bi-check"></i>
                                            </a>
                                            <a href="${pageContext.request.contextPath}/admin/appointments?action=updateStatus&id=${appt.appointmentId}&status=Completed"
                                               class="btn btn-sm btn-outline-success" title="Complete">
                                                <i class="bi bi-check-all"></i>
                                            </a>
                                            <a href="${pageContext.request.contextPath}/admin/appointments?action=updateStatus&id=${appt.appointmentId}&status=Cancelled"
                                               class="btn btn-sm btn-outline-danger" title="Cancel"
                                               onclick="return confirm('Cancel this appointment?')">
                                                <i class="bi bi-x"></i>
                                            </a>
                                        </div>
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
