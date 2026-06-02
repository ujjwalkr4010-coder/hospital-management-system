<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Book Appointment - Patient</title>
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
        <a class="nav-link active" href="${pageContext.request.contextPath}/patient/book-appointment"><i class="bi bi-calendar-plus"></i>Book Appointment</a>
        <a class="nav-link" href="${pageContext.request.contextPath}/patient/appointments"><i class="bi bi-calendar-check"></i>My Appointments</a>
        <a class="nav-link" href="${pageContext.request.contextPath}/prescription"><i class="bi bi-file-medical"></i>Prescriptions</a>
        <a class="nav-link" href="${pageContext.request.contextPath}/billing?action=patient"><i class="bi bi-receipt"></i>My Bills</a>
        <a class="nav-link" href="${pageContext.request.contextPath}/logout"><i class="bi bi-box-arrow-right"></i>Logout</a>
    </nav>
</div>

<div class="main-content">
    <div class="mb-4">
        <h4 class="fw-bold mb-1">Book an Appointment</h4>
        <p class="text-muted mb-0">Select a doctor and choose your preferred date and time</p>
    </div>

    <c:if test="${error != null}">
        <div class="alert alert-danger"><i class="bi bi-exclamation-circle me-2"></i>${error}</div>
    </c:if>

    <div class="content-card card">
        <div class="card-header"><i class="bi bi-calendar-plus me-2"></i>Appointment Details</div>
        <div class="card-body">
            <form action="${pageContext.request.contextPath}/patient/book-appointment" method="post" novalidate>
                <div class="row g-3">
                    <!-- Doctor Selection -->
                    <div class="col-12">
                        <label class="form-label">Select Doctor <span class="text-danger">*</span></label>
                        <select name="doctorId" class="form-select" required id="doctorSelect">
                            <option value="">-- Choose a Doctor --</option>
                            <c:forEach var="doc" items="${doctors}">
                                <option value="${doc.doctorId}"
                                        data-fee="${doc.consultationFee}"
                                        data-spec="${doc.specialization}">
                                    ${doc.fullName} — ${doc.specialization}
                                    <c:if test="${doc.department != null}"> (${doc.department.deptName})</c:if>
                                    — ₹${doc.consultationFee}
                                </option>
                            </c:forEach>
                        </select>
                    </div>

                    <!-- Doctor Info Preview -->
                    <div class="col-12" id="doctorInfo" style="display:none;">
                        <div class="alert alert-info mb-0">
                            <i class="bi bi-info-circle me-2"></i>
                            <strong id="docSpecText"></strong> |
                            Consultation Fee: <strong id="docFeeText"></strong>
                        </div>
                    </div>

                    <!-- Appointment Date -->
                    <div class="col-md-6">
                        <label class="form-label">Appointment Date <span class="text-danger">*</span></label>
                        <input type="date" name="appointmentDate" class="form-control" required
                               min="<%= new java.text.SimpleDateFormat("yyyy-MM-dd").format(new java.util.Date()) %>">
                    </div>

                    <!-- Time Slot -->
                    <div class="col-md-6">
                        <label class="form-label">Time Slot <span class="text-danger">*</span></label>
                        <select name="timeSlot" class="form-select" required>
                            <option value="">-- Select Time --</option>
                            <c:forEach var="slot" items="${timeSlots}">
                                <option value="${slot}">${slot}</option>
                            </c:forEach>
                        </select>
                    </div>

                    <!-- Reason -->
                    <div class="col-12">
                        <label class="form-label">Reason for Visit</label>
                        <textarea name="reason" class="form-control" rows="3"
                                  placeholder="Briefly describe your symptoms or reason for the appointment..."></textarea>
                    </div>
                </div>

                <hr class="my-4">
                <div class="d-flex gap-2">
                    <button type="submit" class="btn btn-primary px-4">
                        <i class="bi bi-calendar-check me-2"></i>Book Appointment
                    </button>
                    <a href="${pageContext.request.contextPath}/patient/dashboard" class="btn btn-outline-secondary px-4">
                        Cancel
                    </a>
                </div>
            </form>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
// Show doctor info when selected
document.getElementById('doctorSelect').addEventListener('change', function() {
    const selected = this.options[this.selectedIndex];
    const infoDiv  = document.getElementById('doctorInfo');
    if (this.value) {
        document.getElementById('docSpecText').textContent = selected.dataset.spec;
        document.getElementById('docFeeText').textContent  = '₹' + selected.dataset.fee;
        infoDiv.style.display = 'block';
    } else {
        infoDiv.style.display = 'none';
    }
});
</script>
</body>
</html>
