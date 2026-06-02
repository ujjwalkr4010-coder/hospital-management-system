<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Update Doctor - Admin</title>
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
        <a class="nav-link active" href="${pageContext.request.contextPath}/admin/doctors"><i class="bi bi-person-badge"></i>Doctors</a>
        <a class="nav-link" href="${pageContext.request.contextPath}/admin/patients"><i class="bi bi-people"></i>Patients</a>
        <a class="nav-link" href="${pageContext.request.contextPath}/admin/appointments"><i class="bi bi-calendar-check"></i>Appointments</a>
        <a class="nav-link" href="${pageContext.request.contextPath}/billing"><i class="bi bi-receipt"></i>Billing</a>
        <a class="nav-link" href="${pageContext.request.contextPath}/logout"><i class="bi bi-box-arrow-right"></i>Logout</a>
    </nav>
</div>

<div class="main-content">
    <div class="mb-4">
        <h4 class="fw-bold mb-1">Update Doctor</h4>
        <p class="text-muted mb-0">Edit details for ${doctor.fullName}</p>
    </div>

    <div class="content-card card">
        <div class="card-header"><i class="bi bi-pencil me-2"></i>Edit Doctor Information</div>
        <div class="card-body">
            <form action="${pageContext.request.contextPath}/admin/update-doctor" method="post">
                <!-- Hidden doctor ID -->
                <input type="hidden" name="doctorId" value="${doctor.doctorId}">

                <div class="row g-3">
                    <div class="col-md-6">
                        <label class="form-label">Full Name <span class="text-danger">*</span></label>
                        <input type="text" name="fullName" class="form-control"
                               value="${doctor.fullName}" required>
                    </div>
                    <div class="col-md-6">
                        <label class="form-label">Phone Number</label>
                        <input type="tel" name="phone" class="form-control"
                               value="${doctor.phone}">
                    </div>
                    <div class="col-md-6">
                        <label class="form-label">Specialization</label>
                        <input type="text" name="specialization" class="form-control"
                               value="${doctor.specialization}">
                    </div>
                    <div class="col-md-6">
                        <label class="form-label">Qualification</label>
                        <input type="text" name="qualification" class="form-control"
                               value="${doctor.qualification}">
                    </div>
                    <div class="col-md-4">
                        <label class="form-label">Experience (Years)</label>
                        <input type="number" name="experience" class="form-control"
                               value="${doctor.experience}" min="0">
                    </div>
                    <div class="col-md-4">
                        <label class="form-label">Consultation Fee (₹)</label>
                        <input type="number" name="consultationFee" class="form-control"
                               value="${doctor.consultationFee}" min="0" step="50">
                    </div>
                    <div class="col-md-4">
                        <label class="form-label">Gender</label>
                        <select name="gender" class="form-select">
                            <option value="Male"   ${doctor.gender == 'Male'   ? 'selected' : ''}>Male</option>
                            <option value="Female" ${doctor.gender == 'Female' ? 'selected' : ''}>Female</option>
                            <option value="Other"  ${doctor.gender == 'Other'  ? 'selected' : ''}>Other</option>
                        </select>
                    </div>
                    <div class="col-md-6">
                        <label class="form-label">Department</label>
                        <select name="deptId" class="form-select">
                            <option value="0">-- Select Department --</option>
                            <c:forEach var="dept" items="${departments}">
                                <option value="${dept.deptId}"
                                    ${doctor.department != null && doctor.department.deptId == dept.deptId ? 'selected' : ''}>
                                    ${dept.deptName}
                                </option>
                            </c:forEach>
                        </select>
                    </div>
                    <div class="col-md-6">
                        <label class="form-label">Status</label>
                        <select name="status" class="form-select">
                            <option value="Active"   ${doctor.status == 'Active'   ? 'selected' : ''}>Active</option>
                            <option value="Inactive" ${doctor.status == 'Inactive' ? 'selected' : ''}>Inactive</option>
                        </select>
                    </div>
                </div>

                <hr class="my-4">
                <div class="d-flex gap-2">
                    <button type="submit" class="btn btn-primary px-4">
                        <i class="bi bi-check-circle me-2"></i>Update Doctor
                    </button>
                    <a href="${pageContext.request.contextPath}/admin/doctors" class="btn btn-outline-secondary px-4">
                        <i class="bi bi-x-circle me-2"></i>Cancel
                    </a>
                </div>
            </form>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
