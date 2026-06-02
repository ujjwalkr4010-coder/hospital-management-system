<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Invoice #${bill.billId} - Hospital Management System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/css/style.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container py-4">
    <!-- Print / Back buttons -->
    <div class="d-flex justify-content-between mb-3 no-print">
        <a href="javascript:history.back()" class="btn btn-outline-secondary">
            <i class="bi bi-arrow-left me-2"></i>Back
        </a>
        <button onclick="window.print()" class="btn btn-primary">
            <i class="bi bi-printer me-2"></i>Print Invoice
        </button>
    </div>

    <c:choose>
        <c:when test="${bill != null}">
        <div class="invoice-box">
            <!-- Invoice Header -->
            <div class="invoice-header d-flex justify-content-between align-items-start">
                <div>
                    <h3 class="fw-bold text-primary mb-1">
                        <i class="bi bi-hospital me-2"></i>City Hospital
                    </h3>
                    <p class="text-muted mb-0 small">123 Medical Street, Health City</p>
                    <p class="text-muted mb-0 small">Phone: +91-9999999999 | Email: info@cityhospital.com</p>
                </div>
                <div class="text-end">
                    <h4 class="fw-bold">INVOICE</h4>
                    <p class="mb-0"><strong>Bill #:</strong> ${bill.billId}</p>
                    <p class="mb-0"><strong>Date:</strong>
                        <fmt:formatDate value="${bill.createdAt}" pattern="dd MMM yyyy"/>
                    </p>
                    <span class="badge-status ${bill.paymentStatus == 'Paid' ? 'badge-paid' : 'badge-pending'} mt-1 d-inline-block">
                        ${bill.paymentStatus}
                    </span>
                </div>
            </div>

            <!-- Patient & Doctor Info -->
            <div class="row mb-4">
                <div class="col-md-6">
                    <h6 class="text-muted text-uppercase small fw-bold mb-2">Bill To</h6>
                    <p class="mb-1 fw-semibold">${bill.patient.fullName}</p>
                    <p class="mb-1 text-muted small">${bill.patient.email}</p>
                    <p class="mb-0 text-muted small">${bill.patient.phone}</p>
                </div>
                <div class="col-md-6">
                    <h6 class="text-muted text-uppercase small fw-bold mb-2">Doctor</h6>
                    <p class="mb-1 fw-semibold">${bill.appointment.doctor.fullName}</p>
                    <p class="mb-1 text-muted small">${bill.appointment.doctor.specialization}</p>
                    <p class="mb-0 text-muted small">
                        Appointment:
                        <fmt:formatDate value="${bill.appointment.appointmentDate}" pattern="dd MMM yyyy"/>
                        at ${bill.appointment.timeSlot}
                    </p>
                </div>
            </div>

            <!-- Charges Table -->
            <table class="table table-bordered mb-4">
                <thead class="table-light">
                    <tr>
                        <th>Description</th>
                        <th class="text-end">Amount (₹)</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td>Consultation Fee — ${bill.appointment.doctor.fullName}</td>
                        <td class="text-end">₹<fmt:formatNumber value="${bill.consultationFee}" maxFractionDigits="2"/></td>
                    </tr>
                    <c:if test="${bill.medicineCharges > 0}">
                    <tr>
                        <td>Medicine Charges</td>
                        <td class="text-end">₹<fmt:formatNumber value="${bill.medicineCharges}" maxFractionDigits="2"/></td>
                    </tr>
                    </c:if>
                    <c:if test="${bill.testCharges > 0}">
                    <tr>
                        <td>Diagnostic / Test Charges</td>
                        <td class="text-end">₹<fmt:formatNumber value="${bill.testCharges}" maxFractionDigits="2"/></td>
                    </tr>
                    </c:if>
                    <c:if test="${bill.otherCharges > 0}">
                    <tr>
                        <td>Other Charges</td>
                        <td class="text-end">₹<fmt:formatNumber value="${bill.otherCharges}" maxFractionDigits="2"/></td>
                    </tr>
                    </c:if>
                </tbody>
                <tfoot>
                    <tr class="table-primary">
                        <th class="fs-5">Total Amount</th>
                        <th class="text-end fs-5">₹<fmt:formatNumber value="${bill.totalAmount}" maxFractionDigits="2"/></th>
                    </tr>
                </tfoot>
            </table>

            <!-- Payment Status -->
            <div class="d-flex justify-content-between align-items-center">
                <div>
                    <c:if test="${bill.paymentStatus == 'Paid' && bill.paymentDate != null}">
                        <p class="text-success mb-0">
                            <i class="bi bi-check-circle me-2"></i>
                            Paid on <fmt:formatDate value="${bill.paymentDate}" pattern="dd MMM yyyy"/>
                        </p>
                    </c:if>
                    <c:if test="${bill.paymentStatus == 'Pending'}">
                        <p class="text-warning mb-0">
                            <i class="bi bi-clock me-2"></i>Payment Pending
                        </p>
                    </c:if>
                </div>
                <div class="text-end text-muted small">
                    <p class="mb-0">Thank you for choosing City Hospital</p>
                    <p class="mb-0">Get well soon!</p>
                </div>
            </div>
        </div>
        </c:when>
        <c:otherwise>
            <div class="alert alert-danger">Bill not found.</div>
        </c:otherwise>
    </c:choose>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
