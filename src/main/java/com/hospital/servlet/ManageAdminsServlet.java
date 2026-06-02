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
 * ManageAdminsServlet - Admin views all admin accounts
 * URL: /admin/manage-admins
 *
 * @author BCA Group Project Team
 */
@WebServlet("/admin/manage-admins")
public class ManageAdminsServlet extends HttpServlet {

    private final AdminDAO adminDAO = new AdminDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (!SessionUtil.isAdminLoggedIn(request)) {
            response.sendRedirect(request.getContextPath() + "/admin/login");
            return;
        }

        request.setAttribute("admins", adminDAO.findAll());
        request.getRequestDispatcher("/WEB-INF/views/admin/manage-admins.jsp").forward(request, response);
    }
}
