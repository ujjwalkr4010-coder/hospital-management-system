package com.hospital.servlet;

import com.hospital.dao.AdminDAO;
import com.hospital.entity.Admin;
import com.hospital.util.PasswordUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * SetupServlet - One-time Super Admin registration
 * URL: /setup
 *
 * This page is ONLY accessible when NO admin exists in the database.
 * Once the first admin is created, this page redirects to admin login.
 * This prevents unauthorized admin account creation.
 *
 * @author BCA Group Project Team
 */
@WebServlet("/setup")
public class SetupServlet extends HttpServlet {

    private final AdminDAO adminDAO = new AdminDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Check if any admin already exists
        if (adminDAO.countAdmins() > 0) {
            // System already set up — block access
            request.setAttribute("error",
                "System is already configured. Only existing admins can create new admins.");
            response.sendRedirect(request.getContextPath() + "/admin/login?msg=System+already+setup");
            return;
        }

        // No admin exists yet — show setup form
        request.getRequestDispatcher("/WEB-INF/views/setup.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Double-check: block if admin already exists
        if (adminDAO.countAdmins() > 0) {
            response.sendRedirect(request.getContextPath() + "/admin/login?msg=System+already+setup");
            return;
        }

        String fullName  = request.getParameter("fullName");
        String username  = request.getParameter("username");
        String email     = request.getParameter("email");
        String phone     = request.getParameter("phone");
        String password  = request.getParameter("password");
        String confirm   = request.getParameter("confirmPassword");
        String setupKey  = request.getParameter("setupKey");

        // Validate setup secret key (hardcoded — change before deployment)
        if (!"HOSPITAL_SETUP_2024".equals(setupKey)) {
            request.setAttribute("error", "Invalid setup key. Contact your system administrator.");
            request.getRequestDispatcher("/WEB-INF/views/setup.jsp").forward(request, response);
            return;
        }

        // Validate required fields
        if (fullName == null || username == null || email == null ||
            password == null || fullName.trim().isEmpty() || username.trim().isEmpty()) {
            request.setAttribute("error", "All fields are required.");
            request.getRequestDispatcher("/WEB-INF/views/setup.jsp").forward(request, response);
            return;
        }

        // Password match check
        if (!password.equals(confirm)) {
            request.setAttribute("error", "Passwords do not match.");
            request.getRequestDispatcher("/WEB-INF/views/setup.jsp").forward(request, response);
            return;
        }

        if (password.length() < 8) {
            request.setAttribute("error", "Password must be at least 8 characters.");
            request.getRequestDispatcher("/WEB-INF/views/setup.jsp").forward(request, response);
            return;
        }

        // Create the Super Admin
        Admin admin = new Admin();
        admin.setFullName(fullName.trim());
        admin.setUsername(username.trim().toLowerCase());
        admin.setEmail(email.trim().toLowerCase());
        admin.setPhone(phone);
        admin.setPassword(PasswordUtil.hashPassword(password));

        boolean success = adminDAO.save(admin);

        if (success) {
            response.sendRedirect(request.getContextPath() +
                "/admin/login?msg=Super+Admin+created+successfully.+Please+login.");
        } else {
            request.setAttribute("error", "Failed to create admin. Username or email may already exist.");
            request.getRequestDispatcher("/WEB-INF/views/setup.jsp").forward(request, response);
        }
    }
}
