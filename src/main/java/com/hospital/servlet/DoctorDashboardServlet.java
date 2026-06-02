package com.hospital.servlet;

import com.hospital.service.AppointmentService;
import com.hospital.service.DoctorService;
import com.hospital.service.PrescriptionService;
import com.hospital.util.SessionUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * DoctorDashboardServlet - Doctor's main dashboard
 * URL: /doctor/dashboard
 *
 * @author BCA Group Project Team
 */
@WebServlet("/doctor/dashboard")
public class DoctorDashboardServlet extends HttpServlet {

    private final AppointmentService  appointmentService  = new AppointmentService();
    private final DoctorService       doctorService       = new DoctorService();
    private final PrescriptionService prescriptionService = new PrescriptionService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (!SessionUtil.isDoctorLoggedIn(request)) {
            response.sendRedirect(request.getContextPath() + "/doctor/login");
            return;
        }

        int doctorId = SessionUtil.getDoctorId(request);

        // Load doctor's appointments
        request.setAttribute("appointments",   appointmentService.getDoctorAppointments(doctorId));
        request.setAttribute("prescriptions",  prescriptionService.getDoctorPrescriptions(doctorId));
        request.setAttribute("doctor",         doctorService.getDoctorById(doctorId));

        // Count stats
        long total     = appointmentService.getDoctorAppointments(doctorId).size();
        long pending   = appointmentService.getDoctorAppointments(doctorId).stream()
                            .filter(a -> "Pending".equals(a.getStatus())).count();
        long completed = appointmentService.getDoctorAppointments(doctorId).stream()
                            .filter(a -> "Completed".equals(a.getStatus())).count();

        request.setAttribute("totalAppointments",    total);
        request.setAttribute("pendingAppointments",  pending);
        request.setAttribute("completedAppointments",completed);

        request.getRequestDispatcher("/WEB-INF/views/doctor/dashboard.jsp").forward(request, response);
    }
}
