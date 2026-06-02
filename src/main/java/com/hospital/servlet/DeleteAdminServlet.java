package com.hospital.servlet;

import com.hospital.dao.AdminDAO;
import com.hospital.util.SessionUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * DeleteAdminServlet - Admin deletes another admin account
 * URL: /admin/delete-admin
 *
 * SECURITY: Cannot delete your own account.
 *
 * @author BCA Group Project Team
 */
@WebServlet("/admin/delete-admin")
public class DeleteAdminServlet extends HttpServlet {

    private final AdminDAO adminDAO = new AdminDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (!SessionUtil.isAdminLoggedIn(request)) {
            response.sendRedirect(request.getContextPath() + "/admin/login");
            return;
        }

        String idStr = request.getParameter("id");
        int targetId;
        try {
            targetId = Integer.parseInt(idStr);
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/admin/manage-admins?error=Invalid+ID");
            return;
        }

        // Prevent self-deletion
        int currentAdminId = (int) request.getSession().getAttribute(SessionUtil.SESSION_ADMIN_ID);
        if (targetId == currentAdminId) {
            response.sendRedirect(request.getContextPath() +
                "/admin/manage-admins?error=You+cannot+delete+your+own+account");
            return;
        }

        boolean success = adminDAO.delete(targetId);
        if (success) {
            response.sendRedirect(request.getContextPath() +
                "/admin/manage-admins?success=Admin+account+deleted");
        } else {
            response.sendRedirect(request.getContextPath() +
                "/admin/manage-admins?error=Failed+to+delete+admin");
        }
    }
}
