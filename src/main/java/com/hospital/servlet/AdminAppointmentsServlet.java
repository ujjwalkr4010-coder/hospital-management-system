package com.hospital.servlet;

import com.hospital.service.AppointmentService;
import com.hospital.util.SessionUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * AdminAppointmentsServlet - Admin views and manages all appointments
 * URL: /admin/appointments
 *
 * @author BCA Group Project Team
 */
@WebServlet("/admin/appointments")
public class AdminAppointmentsServlet extends HttpServlet {

    private final AppointmentService appointmentService = new AppointmentService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (!SessionUtil.isAdminLoggedIn(request)) {
            response.sendRedirect(request.getContextPath() + "/admin/login");
            return;
        }

        // Handle status update action
        String action = request.getParameter("action");
        if ("updateStatus".equals(action)) {
            int    apptId = Integer.parseInt(request.getParameter("id"));
            String status = request.getParameter("status");
            appointmentService.updateStatus(apptId, status);
            response.sendRedirect(request.getContextPath() + "/admin/appointments?success=Status+updated");
            return;
        }

        request.setAttribute("appointments", appointmentService.getAllAppointments());
        request.getRequestDispatcher("/WEB-INF/views/admin/appointments.jsp").forward(request, response);
    }
}
