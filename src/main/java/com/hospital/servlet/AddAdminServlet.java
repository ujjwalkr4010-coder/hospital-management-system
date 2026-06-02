package com.hospital.servlet;

import com.hospital.dao.AdminDAO;
import com.hospital.entity.Admin;
import com.hospital.util.PasswordUtil;
import com.hospital.util.SessionUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * AddAdminServlet - Logged-in Admin creates another Admin account
 * URL: /admin/add-admin
 *
 * SECURITY: Only accessible by an already authenticated admin.
 * This is the ONLY way to create new admin accounts after initial setup.
 *
 * @author BCA Group Project Team
 */
@WebServlet("/admin/add-admin")
public class AddAdminServlet extends HttpServlet {

    private final AdminDAO adminDAO = new AdminDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Must be logged in as admin
        if (!SessionUtil.isAdminLoggedIn(request)) {
            response.sendRedirect(request.getContextPath() + "/admin/login");
            return;
        }

        request.getRequestDispatcher("/WEB-INF/views/admin/add-admin.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Must be logged in as admin
        if (!SessionUtil.isAdminLoggedIn(request)) {
            response.sendRedirect(request.getContextPath() + "/admin/login");
            return;
        }

        String fullName = request.getParameter("fullName");
        String username = request.getParameter("username");
        String email    = request.getParameter("email");
        String phone    = request.getParameter("phone");
        String password = request.getParameter("password");
        String confirm  = request.getParameter("confirmPassword");

        // Validation
        if (fullName == null || username == null || email == null || password == null ||
            fullName.trim().isEmpty() || username.trim().isEmpty() || email.trim().isEmpty()) {
            request.setAttribute("error", "All required fields must be filled.");
            request.getRequestDispatcher("/WEB-INF/views/admin/add-admin.jsp").forward(request, response);
            return;
        }

        if (!password.equals(confirm)) {
            request.setAttribute("error", "Passwords do not match.");
            request.getRequestDispatcher("/WEB-INF/views/admin/add-admin.jsp").forward(request, response);
            return;
        }

        if (password.length() < 8) {
            request.setAttribute("error", "Password must be at least 8 characters.");
            request.getRequestDispatcher("/WEB-INF/views/admin/add-admin.jsp").forward(request, response);
            return;
        }

        // Check duplicate username
        if (adminDAO.findByUsername(username.trim()) != null) {
            request.setAttribute("error", "Username already exists. Choose a different one.");
            request.getRequestDispatcher("/WEB-INF/views/admin/add-admin.jsp").forward(request, response);
            return;
        }

        // Check duplicate email
        if (adminDAO.findByEmail(email.trim()) != null) {
            request.setAttribute("error", "Email already registered.");
            request.getRequestDispatcher("/WEB-INF/views/admin/add-admin.jsp").forward(request, response);
            return;
        }

        // Create new admin
        Admin newAdmin = new Admin();
        newAdmin.setFullName(fullName.trim());
        newAdmin.setUsername(username.trim().toLowerCase());
        newAdmin.setEmail(email.trim().toLowerCase());
        newAdmin.setPhone(phone);
        newAdmin.setPassword(PasswordUtil.hashPassword(password));

        boolean success = adminDAO.save(newAdmin);

        if (success) {
            response.sendRedirect(request.getContextPath() +
                "/admin/manage-admins?success=New+admin+account+created+successfully");
        } else {
            request.setAttribute("error", "Failed to create admin account. Please try again.");
            request.getRequestDispatcher("/WEB-INF/views/admin/add-admin.jsp").forward(request, response);
        }
    }
}
