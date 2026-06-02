package com.hospital.servlet;

import com.hospital.entity.Doctor;
import com.hospital.service.DoctorService;
import com.hospital.util.SessionUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

/**
 * DoctorLoginServlet - Handles doctor login
 * URL: /doctor/login
 *
 * @author BCA Group Project Team
 */
@WebServlet("/doctor/login")
public class DoctorLoginServlet extends HttpServlet {

    private final DoctorService doctorService = new DoctorService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (SessionUtil.isDoctorLoggedIn(request)) {
            response.sendRedirect(request.getContextPath() + "/doctor/dashboard");
            return;
        }
        request.getRequestDispatcher("/WEB-INF/views/doctor/login.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email    = request.getParameter("email");
        String password = request.getParameter("password");

        if (email == null || password == null || email.trim().isEmpty()) {
            request.setAttribute("error", "Email and password are required.");
            request.getRequestDispatcher("/WEB-INF/views/doctor/login.jsp").forward(request, response);
            return;
        }

        Doctor doctor = doctorService.login(email.trim(), password);

        if (doctor != null) {
            HttpSession session = request.getSession(true);
            session.setAttribute(SessionUtil.SESSION_DOCTOR_ID,   doctor.getDoctorId());
            session.setAttribute(SessionUtil.SESSION_DOCTOR_NAME, doctor.getFullName());
            session.setAttribute(SessionUtil.SESSION_USER_ROLE,   SessionUtil.ROLE_DOCTOR);
            session.setMaxInactiveInterval(30 * 60);

            response.sendRedirect(request.getContextPath() + "/doctor/dashboard");
        } else {
            request.setAttribute("error", "Invalid email or password.");
            request.getRequestDispatcher("/WEB-INF/views/doctor/login.jsp").forward(request, response);
        }
    }
}
