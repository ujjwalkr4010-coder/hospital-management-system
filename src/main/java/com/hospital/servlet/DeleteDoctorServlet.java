package com.hospital.servlet;

import com.hospital.service.DoctorService;
import com.hospital.util.SessionUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * DeleteDoctorServlet - Admin deletes a doctor
 * URL: /admin/delete-doctor
 *
 * @author BCA Group Project Team
 */
@WebServlet("/admin/delete-doctor")
public class DeleteDoctorServlet extends HttpServlet {

    private final DoctorService doctorService = new DoctorService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (!SessionUtil.isAdminLoggedIn(request)) {
            response.sendRedirect(request.getContextPath() + "/admin/login");
            return;
        }

        String idStr = request.getParameter("id");
        int doctorId;
        try {
            doctorId = Integer.parseInt(idStr);
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/admin/doctors?error=Invalid+doctor+ID");
            return;
        }

        boolean success = doctorService.deleteDoctor(doctorId);

        if (success) {
            response.sendRedirect(request.getContextPath() + "/admin/doctors?success=Doctor+deleted+successfully");
        } else {
            response.sendRedirect(request.getContextPath() + "/admin/doctors?error=Failed+to+delete+doctor");
        }
    }
}
