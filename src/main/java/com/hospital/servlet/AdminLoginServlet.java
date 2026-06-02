package com.hospital.servlet;

import com.hospital.entity.Admin;
import com.hospital.service.AdminService;
import com.hospital.util.SessionUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

/**
 * AdminLoginServlet - Handles admin login and logout
 * URL: /admin/login
 *
 * @author BCA Group Project Team
 */
@WebServlet("/admin/login")
public class AdminLoginServlet extends HttpServlet {

    private final AdminService adminService = new AdminService();

    /**
     * GET - Show the admin login page
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // If already logged in, redirect to dashboard
        if (SessionUtil.isAdminLoggedIn(request)) {
            response.sendRedirect(request.getContextPath() + "/admin/dashboard");
            return;
        }

        request.getRequestDispatcher("/WEB-INF/views/admin/login.jsp").forward(request, response);
    }

    /**
     * POST - Process admin login form submission
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        // Basic input validation
        if (username == null || username.trim().isEmpty() ||
            password == null || password.trim().isEmpty()) {
            request.setAttribute("error", "Username and password are required.");
            request.getRequestDispatcher("/WEB-INF/views/admin/login.jsp").forward(request, response);
            return;
        }

        // Authenticate via service layer
        Admin admin = adminService.login(username.trim(), password);

        if (admin != null) {
            // Create session and store admin info
            HttpSession session = request.getSession(true);
            session.setAttribute(SessionUtil.SESSION_ADMIN_ID,   admin.getAdminId());
            session.setAttribute(SessionUtil.SESSION_ADMIN_NAME, admin.getFullName());
            session.setAttribute(SessionUtil.SESSION_USER_ROLE,  SessionUtil.ROLE_ADMIN);
            session.setAttribute("adminId",                      admin.getAdminId()); // for self-delete check
            session.setMaxInactiveInterval(30 * 60);   // 30 minutes timeout

            response.sendRedirect(request.getContextPath() + "/admin/dashboard");
        } else {
            // Login failed
            request.setAttribute("error", "Invalid username or password.");
            request.getRequestDispatcher("/WEB-INF/views/admin/login.jsp").forward(request, response);
        }
    }
}
