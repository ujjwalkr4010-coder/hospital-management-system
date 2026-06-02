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
 * AppointmentHistoryServlet - Patient views appointment history
 * URL: /patient/appointments
 *
 * @author BCA Group Project Team
 */
@WebServlet("/patient/appointments")
public class AppointmentHistoryServlet extends HttpServlet {

    private final AppointmentService appointmentService = new AppointmentService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (!SessionUtil.isPatientLoggedIn(request)) {
            response.sendRedirect(request.getContextPath() + "/patient/login");
            return;
        }

        int patientId = SessionUtil.getPatientId(request);
        request.setAttribute("appointments", appointmentService.getPatientAppointments(patientId));
        request.getRequestDispatcher("/WEB-INF/views/patient/appointment-history.jsp").forward(request, response);
    }
}
