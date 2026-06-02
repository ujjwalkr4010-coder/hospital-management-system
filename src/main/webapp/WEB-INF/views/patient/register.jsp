<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Patient Registration - Hospital Management System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/css/style.css" rel="stylesheet">
</head>
<body>
<div class="auth-wrapper" style="background: linear-gradient(135deg, #1a2035 0%, #6f42c1 100%); align-items: flex-start; padding: 40px 20px;">
    <div class="auth-card" style="max-width: 600px;">
        <div class="auth-logo">
            <i class="bi bi-person-plus-fill text-primary" style="font-size:2.5rem;"></i>
        </div>
        <h2>Patient Registration</h2>
        <p class="subtitle">Create your account to book appointments</p>

        <% if (request.getAttribute("error") != null) { %>
        <div class="alert alert-danger">
            <i class="bi bi-exclamation-circle me-2"></i><%= request.getAttribute("error") %>
        </div>
        <% } %>

        <form action="${pageContext.request.contextPath}/register" method="post" novalidate id="regForm">
            <div class="row g-3">
                <!-- Full Name -->
                <div class="col-12">
                    <label class="form-label">Full Name <span class="text-danger">*</span></label>
                    <input type="text" name="fullName" class="form-control"
                           placeholder="Enter your full name" required>
                </div>
                <!-- Email -->
                <div class="col-md-6">
                    <label class="form-label">Email Address <span class="text-danger">*</span></label>
                    <input type="email" name="email" class="form-control"
                           placeholder="your@email.com" required>
                </div>
                <!-- Phone -->
                <div class="col-md-6">
                    <label class="form-label">Phone Number <span class="text-danger">*</span></label>
                    <input type="tel" name="phone" class="form-control"
                           placeholder="10-digit mobile" required pattern="[0-9]{10}">
                </div>
                <!-- Password -->
                <div class="col-md-6">
                    <label class="form-label">Password <span class="text-danger">*</span></label>
                    <input type="password" name="password" id="regPassword"
                           class="form-control" placeholder="Min 6 characters" required minlength="6">
                </div>
                <!-- Confirm Password -->
                <div class="col-md-6">
                    <label class="form-label">Confirm Password <span class="text-danger">*</span></label>
                    <input type="password" name="confirmPassword" id="confirmPassword"
                           class="form-control" placeholder="Re-enter password" required>
                </div>
                <!-- Date of Birth -->
                <div class="col-md-4">
                    <label class="form-label">Date of Birth</label>
                    <input type="date" name="dob" class="form-control">
                </div>
                <!-- Gender -->
                <div class="col-md-4">
                    <label class="form-label">Gender</label>
                    <select name="gender" class="form-select">
                        <option value="Male">Male</option>
                        <option value="Female">Female</option>
                        <option value="Other">Other</option>
                    </select>
                </div>
                <!-- Blood Group -->
                <div class="col-md-4">
                    <label class="form-label">Blood Group</label>
                    <select name="bloodGroup" class="form-select">
                        <option value="">-- Select --</option>
                        <option value="A+">A+</option>
                        <option value="A-">A-</option>
                        <option value="B+">B+</option>
                        <option value="B-">B-</option>
                        <option value="O+">O+</option>
                        <option value="O-">O-</option>
                        <option value="AB+">AB+</option>
                        <option value="AB-">AB-</option>
                    </select>
                </div>
                <!-- Address -->
                <div class="col-12">
                    <label class="form-label">Address</label>
                    <textarea name="address" class="form-control" rows="2"
                              placeholder="Enter your full address"></textarea>
                </div>
            </div>

            <div class="mt-4">
                <button type="submit" class="btn btn-primary w-100 py-2" id="submitBtn">
                    <i class="bi bi-person-check me-2"></i>Register Now
                </button>
            </div>
        </form>

        <hr class="my-4">
        <div class="text-center">
            <p class="mb-2 text-muted small">Already have an account?</p>
            <a href="${pageContext.request.contextPath}/patient/login" class="btn btn-outline-primary w-100">
                <i class="bi bi-box-arrow-in-right me-2"></i>Login
            </a>
        </div>
        <div class="text-center mt-3">
            <a href="${pageContext.request.contextPath}/" class="text-muted small text-decoration-none">
                <i class="bi bi-arrow-left me-1"></i>Back to Home
            </a>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
// Client-side password match validation
document.getElementById('regForm').addEventListener('submit', function(e) {
    const pwd     = document.getElementById('regPassword').value;
    const confirm = document.getElementById('confirmPassword').value;
    if (pwd !== confirm) {
        e.preventDefault();
        alert('Passwords do not match!');
    }
});
</script>
</body>
</html>
