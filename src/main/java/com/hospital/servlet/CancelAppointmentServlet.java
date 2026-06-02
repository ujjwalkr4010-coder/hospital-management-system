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
 * CancelAppointmentServlet - Patient cancels an appointment
 * URL: /patient/cancel-appointment
 *
 * @author BCA Group Project Team
 */
@WebServlet("/patient/cancel-appointment")
public class CancelAppointmentServlet extends HttpServlet {

    private final AppointmentService appointmentService = new AppointmentService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (!SessionUtil.isPatientLoggedIn(request)) {
            response.sendRedirect(request.getContextPath() + "/patient/login");
            return;
        }

        String idStr = request.getParameter("id");
        int appointmentId;
        try {
            appointmentId = Integer.parseInt(idStr);
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/patient/appointments?error=Invalid+appointment");
            return;
        }

        int patientId = SessionUtil.getPatientId(request);
        boolean success = appointmentService.cancelAppointment(appointmentId, patientId);

        if (success) {
            response.sendRedirect(request.getContextPath() + "/patient/appointments?success=Appointment+cancelled");
        } else {
            response.sendRedirect(request.getContextPath() + "/patient/appointments?error=Cannot+cancel+this+appointment");
        }
    }
}
