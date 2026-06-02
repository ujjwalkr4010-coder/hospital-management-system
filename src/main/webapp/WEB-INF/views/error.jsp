<%@ page contentType="text/html;charset=UTF-8" language="java" isErrorPage="true" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Error - Hospital Management System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
</head>
<body class="bg-light">
<div class="container d-flex align-items-center justify-content-center" style="min-height:100vh;">
    <div class="text-center">
        <i class="bi bi-exclamation-triangle-fill text-danger" style="font-size:5rem;"></i>
        <h1 class="display-4 fw-bold mt-3">
            <%= request.getAttribute("javax.servlet.error.status_code") != null
                ? request.getAttribute("javax.servlet.error.status_code")
                : "Error" %>
        </h1>
        <h4 class="text-muted mb-4">
            <%= request.getAttribute("javax.servlet.error.status_code") != null
                && request.getAttribute("javax.servlet.error.status_code").equals(404)
                ? "Page Not Found"
                : "Something went wrong" %>
        </h4>
        <p class="text-muted mb-4">
            The page you're looking for doesn't exist or an error occurred.
        </p>
        <a href="${pageContext.request.contextPath}/" class="btn btn-primary btn-lg">
            <i class="bi bi-house me-2"></i>Go to Home
        </a>
    </div>
</div>
</body>
</html>
