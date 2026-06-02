package com.hospital.servlet;

import com.hospital.entity.Patient;
import com.hospital.service.PatientService;
import com.hospital.util.SessionUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

/**
 * PatientLoginServlet - Handles patient login
 * URL: /patient/login
 *
 * @author BCA Group Project Team
 */
@WebServlet("/patient/login")
public class PatientLoginServlet extends HttpServlet {

    private final PatientService patientService = new PatientService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (SessionUtil.isPatientLoggedIn(request)) {
            response.sendRedirect(request.getContextPath() + "/patient/dashboard");
            return;
        }
        request.getRequestDispatcher("/WEB-INF/views/patient/login.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email    = request.getParameter("email");
        String password = request.getParameter("password");

        if (email == null || password == null || email.trim().isEmpty()) {
            request.setAttribute("error", "Email and password are required.");
            request.getRequestDispatcher("/WEB-INF/views/patient/login.jsp").forward(request, response);
            return;
        }

        Patient patient = patientService.login(email.trim(), password);

        if (patient != null) {
            HttpSession session = request.getSession(true);
            session.setAttribute(SessionUtil.SESSION_PATIENT_ID,   patient.getPatientId());
            session.setAttribute(SessionUtil.SESSION_PATIENT_NAME, patient.getFullName());
            session.setAttribute(SessionUtil.SESSION_USER_ROLE,    SessionUtil.ROLE_PATIENT);
            session.setMaxInactiveInterval(30 * 60);

            response.sendRedirect(request.getContextPath() + "/patient/dashboard");
        } else {
            request.setAttribute("error", "Invalid email or password.");
            request.getRequestDispatcher("/WEB-INF/views/patient/login.jsp").forward(request, response);
        }
    }
}
