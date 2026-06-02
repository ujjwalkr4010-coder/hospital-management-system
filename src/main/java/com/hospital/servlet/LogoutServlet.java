package com.hospital.servlet;

import com.hospital.util.SessionUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * LogoutServlet - Handles logout for all user types
 * URL: /logout
 *
 * Determines which role was logged in and redirects to the appropriate login page.
 *
 * @author BCA Group Project Team
 */
@WebServlet("/logout")
public class LogoutServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Determine which role is logging out (for redirect)
        String role = null;
        javax.servlet.http.HttpSession session = request.getSession(false);
        if (session != null) {
            role = (String) session.getAttribute(SessionUtil.SESSION_USER_ROLE);
        }

        // Invalidate the session
        SessionUtil.invalidateSession(request);

        // Redirect based on role
        if (SessionUtil.ROLE_ADMIN.equals(role)) {
            response.sendRedirect(request.getContextPath() + "/admin/login?msg=Logged+out+successfully");
        } else if (SessionUtil.ROLE_DOCTOR.equals(role)) {
            response.sendRedirect(request.getContextPath() + "/doctor/login?msg=Logged+out+successfully");
        } else {
            response.sendRedirect(request.getContextPath() + "/patient/login?msg=Logged+out+successfully");
        }
    }
}
