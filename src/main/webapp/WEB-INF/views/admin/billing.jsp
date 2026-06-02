<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Billing - Admin</title>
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
        <a class="nav-link" href="${pageContext.request.contextPath}/admin/appointments"><i class="bi bi-calendar-check"></i>Appointments</a>
        <a class="nav-link active" href="${pageContext.request.contextPath}/billing"><i class="bi bi-receipt"></i>Billing</a>
        <a class="nav-link" href="${pageContext.request.contextPath}/logout"><i class="bi bi-box-arrow-right"></i>Logout</a>
    </nav>
</div>

<div class="main-content">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h4 class="fw-bold mb-1">Billing Management</h4>
            <p class="text-muted mb-0">View and manage all patient bills</p>
        </div>
        <div class="bg-success text-white rounded-3 px-4 py-2 text-center">
            <div class="small">Total Revenue</div>
            <div class="fw-bold fs-5">₹<fmt:formatNumber value="${totalRevenue}" maxFractionDigits="2"/></div>
        </div>
    </div>

    <c:if test="${param.success != null}">
        <div class="alert alert-success alert-dismissible fade show">
            <i class="bi bi-check-circle me-2"></i>${param.success}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>

    <div class="content-card card">
        <div class="card-header">
            <i class="bi bi-receipt me-2"></i>All Bills
            <span class="badge bg-primary ms-2">${bills.size()}</span>
        </div>
        <div class="card-body p-0">
            <div class="table-responsive">
                <table class="table table-custom mb-0">
                    <thead>
                        <tr>
                            <th>Bill #</th>
                            <th>Patient</th>
                            <th>Consult Fee</th>
                            <th>Medicine</th>
                            <th>Tests</th>
                            <th>Total</th>
                            <th>Status</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:choose>
                            <c:when test="${empty bills}">
                                <tr>
                                    <td colspan="8" class="text-center text-muted py-5">
                                        <i class="bi bi-receipt fs-2 d-block mb-2"></i>No bills found
                                    </td>
                                </tr>
                            </c:when>
                            <c:otherwise>
                                <c:forEach var="bill" items="${bills}">
                                <tr>
                                    <td><strong>#${bill.billId}</strong></td>
                                    <td>${bill.patient.fullName}</td>
                                    <td>₹${bill.consultationFee}</td>
                                    <td>₹${bill.medicineCharges}</td>
                                    <td>₹${bill.testCharges}</td>
                                    <td><strong>₹${bill.totalAmount}</strong></td>
                                    <td>
                                        <span class="badge-status ${bill.paymentStatus == 'Paid' ? 'badge-paid' : bill.paymentStatus == 'Cancelled' ? 'badge-cancelled' : 'badge-pending'}">
                                            ${bill.paymentStatus}
                                        </span>
                                    </td>
                                    <td>
                                        <a href="${pageContext.request.contextPath}/billing?action=view&billId=${bill.billId}"
                                           class="btn btn-sm btn-outline-primary me-1">
                                            <i class="bi bi-eye"></i>
                                        </a>
                                        <c:if test="${bill.paymentStatus == 'Pending'}">
                                            <a href="${pageContext.request.contextPath}/billing?action=pay&billId=${bill.billId}"
                                               class="btn btn-sm btn-outline-success"
                                               onclick="return confirm('Mark this bill as paid?')">
                                                <i class="bi bi-check-circle"></i>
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
