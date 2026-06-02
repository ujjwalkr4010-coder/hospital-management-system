package com.hospital.servlet;

import com.hospital.service.PatientService;
import com.hospital.util.SessionUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * RegisterPatientServlet - Handles new patient registration
 * URL: /register
 *
 * @author BCA Group Project Team
 */
@WebServlet("/register")
public class RegisterPatientServlet extends HttpServlet {

    private final PatientService patientService = new PatientService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // If already logged in, redirect to dashboard
        if (SessionUtil.isPatientLoggedIn(request)) {
            response.sendRedirect(request.getContextPath() + "/patient/dashboard");
            return;
        }
        request.getRequestDispatcher("/WEB-INF/views/patient/register.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Read all form fields
        String fullName   = request.getParameter("fullName");
        String email      = request.getParameter("email");
        String password   = request.getParameter("password");
        String confirm    = request.getParameter("confirmPassword");
        String phone      = request.getParameter("phone");
        String dob        = request.getParameter("dob");
        String gender     = request.getParameter("gender");
        String bloodGroup = request.getParameter("bloodGroup");
        String address    = request.getParameter("address");

        // Validate required fields
        if (fullName == null || email == null || password == null ||
            fullName.trim().isEmpty() || email.trim().isEmpty() || password.isEmpty()) {
            request.setAttribute("error", "All required fields must be filled.");
            request.getRequestDispatcher("/WEB-INF/views/patient/register.jsp").forward(request, response);
            return;
        }

        // Check password match
        if (!password.equals(confirm)) {
            request.setAttribute("error", "Passwords do not match.");
            request.getRequestDispatcher("/WEB-INF/views/patient/register.jsp").forward(request, response);
            return;
        }

        // Minimum password length
        if (password.length() < 6) {
            request.setAttribute("error", "Password must be at least 6 characters.");
            request.getRequestDispatcher("/WEB-INF/views/patient/register.jsp").forward(request, response);
            return;
        }

        // Register patient via service
        boolean success = patientService.register(
            fullName.trim(), email.trim().toLowerCase(), password,
            phone, dob, gender, bloodGroup, address
        );

        if (success) {
            request.setAttribute("success", "Registration successful! Please login.");
            request.getRequestDispatcher("/WEB-INF/views/patient/login.jsp").forward(request, response);
        } else {
            request.setAttribute("error", "Email already registered. Please use a different email.");
            request.getRequestDispatcher("/WEB-INF/views/patient/register.jsp").forward(request, response);
        }
    }
}
