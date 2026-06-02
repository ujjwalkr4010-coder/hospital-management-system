<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Hospital Management System</title>
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
    <!-- Custom CSS -->
    <link href="${pageContext.request.contextPath}/css/style.css" rel="stylesheet">
</head>
<body>

<!-- ===== NAVBAR ===== -->
<nav class="navbar navbar-expand-lg navbar-dark bg-dark fixed-top">
    <div class="container">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/">
            <i class="bi bi-hospital me-2"></i>
            City<span>Hospital</span>
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navMenu">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navMenu">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item">
                    <a class="nav-link" href="#features">Features</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="#departments">Departments</a>
                </li>
                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle" href="#" data-bs-toggle="dropdown">Login</a>
                    <ul class="dropdown-menu">
                        <li><a class="dropdown-item" href="${pageContext.request.contextPath}/admin/login">
                            <i class="bi bi-shield-lock me-2"></i>Admin Login</a></li>
                        <li><a class="dropdown-item" href="${pageContext.request.contextPath}/doctor/login">
                            <i class="bi bi-person-badge me-2"></i>Doctor Login</a></li>
                        <li><a class="dropdown-item" href="${pageContext.request.contextPath}/patient/login">
                            <i class="bi bi-person me-2"></i>Patient Login</a></li>
                    </ul>
                </li>
                <li class="nav-item">
                    <a class="btn btn-primary ms-2" href="${pageContext.request.contextPath}/register">
                        <i class="bi bi-person-plus me-1"></i>Register
                    </a>
                </li>
            </ul>
        </div>
    </div>
</nav>

<!-- ===== HERO SECTION ===== -->
<section class="hero-section">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-lg-8">
                <i class="bi bi-hospital display-1 mb-4 d-block"></i>
                <h1>City Hospital Management System</h1>
                <p>A complete digital solution for managing doctors, patients, appointments, prescriptions, and billing — all in one place.</p>
                <div class="d-flex gap-3 justify-content-center flex-wrap">
                    <a href="${pageContext.request.contextPath}/register" class="btn btn-light btn-lg px-4">
                        <i class="bi bi-person-plus me-2"></i>Register as Patient
                    </a>
                    <a href="${pageContext.request.contextPath}/patient/login" class="btn btn-outline-light btn-lg px-4">
                        <i class="bi bi-box-arrow-in-right me-2"></i>Patient Login
                    </a>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- ===== FEATURES SECTION ===== -->
<section id="features" class="py-5 bg-light">
    <div class="container">
        <div class="text-center mb-5">
            <h2 class="fw-bold">System Features</h2>
            <p class="text-muted">Everything you need to manage a modern hospital</p>
        </div>
        <div class="row g-4">
            <div class="col-md-4">
                <div class="feature-card">
                    <div class="feature-icon bg-primary bg-opacity-10 text-primary">
                        <i class="bi bi-calendar-check"></i>
                    </div>
                    <h5 class="fw-bold">Appointment Booking</h5>
                    <p class="text-muted">Patients can easily book, view, and cancel appointments with their preferred doctors.</p>
                </div>
            </div>
            <div class="col-md-4">
                <div class="feature-card">
                    <div class="feature-icon bg-success bg-opacity-10 text-success">
                        <i class="bi bi-file-medical"></i>
                    </div>
                    <h5 class="fw-bold">Digital Prescriptions</h5>
                    <p class="text-muted">Doctors can add diagnoses and prescriptions digitally, accessible anytime by patients.</p>
                </div>
            </div>
            <div class="col-md-4">
                <div class="feature-card">
                    <div class="feature-icon bg-warning bg-opacity-10 text-warning">
                        <i class="bi bi-receipt"></i>
                    </div>
                    <h5 class="fw-bold">Billing & Invoices</h5>
                    <p class="text-muted">Auto-generated bills with consultation fees, medicine charges, and printable invoices.</p>
                </div>
            </div>
            <div class="col-md-4">
                <div class="feature-card">
                    <div class="feature-icon bg-info bg-opacity-10 text-info">
                        <i class="bi bi-people"></i>
                    </div>
                    <h5 class="fw-bold">Doctor Management</h5>
                    <p class="text-muted">Admin can add, update, and manage doctors across all departments.</p>
                </div>
            </div>
            <div class="col-md-4">
                <div class="feature-card">
                    <div class="feature-icon bg-danger bg-opacity-10 text-danger">
                        <i class="bi bi-shield-check"></i>
                    </div>
                    <h5 class="fw-bold">Secure Access</h5>
                    <p class="text-muted">Role-based access control for Admin, Doctor, and Patient with BCrypt password security.</p>
                </div>
            </div>
            <div class="col-md-4">
                <div class="feature-card">
                    <div class="feature-icon bg-secondary bg-opacity-10 text-secondary">
                        <i class="bi bi-graph-up"></i>
                    </div>
                    <h5 class="fw-bold">Admin Reports</h5>
                    <p class="text-muted">Comprehensive dashboard with statistics on patients, appointments, and revenue.</p>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- ===== DEPARTMENTS SECTION ===== -->
<section id="departments" class="py-5">
    <div class="container">
        <div class="text-center mb-5">
            <h2 class="fw-bold">Our Departments</h2>
            <p class="text-muted">Specialized care across all medical fields</p>
        </div>
        <div class="row g-3 justify-content-center">
            <% String[] depts = {"Cardiology","Neurology","Orthopedics","Pediatrics","General Medicine","Dermatology","Gynecology"};
               String[] icons = {"bi-heart-pulse","bi-brain","bi-bandaid","bi-emoji-smile","bi-clipboard2-pulse","bi-person","bi-gender-female"};
               String[] colors = {"danger","primary","warning","success","info","secondary","pink"};
               for (int i = 0; i < depts.length; i++) { %>
            <div class="col-6 col-md-3 col-lg-2">
                <div class="text-center p-3 bg-white rounded-3 shadow-sm h-100">
                    <i class="bi <%= icons[i] %> fs-2 text-primary mb-2 d-block"></i>
                    <small class="fw-semibold"><%= depts[i] %></small>
                </div>
            </div>
            <% } %>
        </div>
    </div>
</section>

<!-- ===== QUICK LOGIN SECTION ===== -->
<section class="py-5 bg-primary text-white">
    <div class="container text-center">
        <h3 class="fw-bold mb-3">Get Started Today</h3>
        <p class="mb-4 opacity-75">Choose your role to access the system</p>
        <div class="d-flex gap-3 justify-content-center flex-wrap">
            <a href="${pageContext.request.contextPath}/admin/login" class="btn btn-light btn-lg">
                <i class="bi bi-shield-lock me-2"></i>Admin Portal
            </a>
            <a href="${pageContext.request.contextPath}/doctor/login" class="btn btn-outline-light btn-lg">
                <i class="bi bi-person-badge me-2"></i>Doctor Portal
            </a>
            <a href="${pageContext.request.contextPath}/patient/login" class="btn btn-outline-light btn-lg">
                <i class="bi bi-person me-2"></i>Patient Portal
            </a>
        </div>
    </div>
</section>

<!-- ===== FOOTER ===== -->
<footer class="bg-dark text-white py-4">
    <div class="container text-center">
        <p class="mb-1"><i class="bi bi-hospital me-2"></i><strong>City Hospital Management System</strong></p>
        <p class="text-muted small mb-0">BCA Group Project | Advanced Java | Servlets + JSP + Hibernate + MySQL</p>
    </div>
</footer>

<!-- Bootstrap 5 JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
