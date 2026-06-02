<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>My Bills - Patient</title>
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
        <a class="nav-link" href="${pageContext.request.contextPath}/prescription"><i class="bi bi-file-medical"></i>Prescriptions</a>
        <a class="nav-link active" href="${pageContext.request.contextPath}/billing?action=patient"><i class="bi bi-receipt"></i>My Bills</a>
        <a class="nav-link" href="${pageContext.request.contextPath}/logout"><i class="bi bi-box-arrow-right"></i>Logout</a>
    </nav>
</div>

<div class="main-content">
    <div class="mb-4">
        <h4 class="fw-bold mb-1">My Bills</h4>
        <p class="text-muted mb-0">View all your billing records</p>
    </div>

    <div class="content-card card">
        <div class="card-header">
            <i class="bi bi-receipt me-2"></i>Billing History
            <span class="badge bg-primary ms-2">${bills.size()}</span>
        </div>
        <div class="card-body p-0">
            <div class="table-responsive">
                <table class="table table-custom mb-0">
                    <thead>
                        <tr>
                            <th>Bill #</th>
                            <th>Doctor</th>
                            <th>Date</th>
                            <th>Consult Fee</th>
                            <th>Medicine</th>
                            <th>Tests</th>
                            <th>Total</th>
                            <th>Status</th>
                            <th>Invoice</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:choose>
                            <c:when test="${empty bills}">
                                <tr>
                                    <td colspan="9" class="text-center text-muted py-5">
                                        <i class="bi bi-receipt fs-2 d-block mb-2"></i>No bills found
                                    </td>
                                </tr>
                            </c:when>
                            <c:otherwise>
                                <c:forEach var="bill" items="${bills}">
                                <tr>
                                    <td><strong>#${bill.billId}</strong></td>
                                    <td>${bill.appointment.doctor.fullName}</td>
                                    <td><fmt:formatDate value="${bill.createdAt}" pattern="dd MMM yyyy"/></td>
                                    <td>₹${bill.consultationFee}</td>
                                    <td>₹${bill.medicineCharges}</td>
                                    <td>₹${bill.testCharges}</td>
                                    <td><strong>₹${bill.totalAmount}</strong></td>
                                    <td>
                                        <span class="badge-status ${bill.paymentStatus == 'Paid' ? 'badge-paid' : 'badge-pending'}">
                                            ${bill.paymentStatus}
                                        </span>
                                    </td>
                                    <td>
                                        <a href="${pageContext.request.contextPath}/billing?action=view&billId=${bill.billId}"
                                           class="btn btn-sm btn-outline-primary">
                                            <i class="bi bi-eye me-1"></i>View
                                        </a>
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
