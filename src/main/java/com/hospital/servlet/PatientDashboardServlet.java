package com.hospital.servlet;

import com.hospital.service.AppointmentService;
import com.hospital.service.BillingService;
import com.hospital.service.PatientService;
import com.hospital.service.PrescriptionService;
import com.hospital.util.SessionUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * PatientDashboardServlet - Patient's main dashboard
 * URL: /patient/dashboard
 *
 * @author BCA Group Project Team
 */
@WebServlet("/patient/dashboard")
public class PatientDashboardServlet extends HttpServlet {

    private final PatientService     patientService     = new PatientService();
    private final AppointmentService appointmentService = new AppointmentService();
    private final PrescriptionService prescriptionService = new PrescriptionService();
    private final BillingService     billingService     = new BillingService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (!SessionUtil.isPatientLoggedIn(request)) {
            response.sendRedirect(request.getContextPath() + "/patient/login");
            return;
        }

        int patientId = SessionUtil.getPatientId(request);

        request.setAttribute("patient",       patientService.getPatientById(patientId));
        request.setAttribute("appointments",  appointmentService.getPatientAppointments(patientId));
        request.setAttribute("prescriptions", prescriptionService.getPatientPrescriptions(patientId));
        request.setAttribute("bills",         billingService.getPatientBills(patientId));

        // Stats
        long total     = appointmentService.getPatientAppointments(patientId).size();
        long pending   = appointmentService.getPatientAppointments(patientId).stream()
                            .filter(a -> "Pending".equals(a.getStatus())).count();
        long completed = appointmentService.getPatientAppointments(patientId).stream()
                            .filter(a -> "Completed".equals(a.getStatus())).count();

        request.setAttribute("totalAppointments",    total);
        request.setAttribute("pendingAppointments",  pending);
        request.setAttribute("completedAppointments",completed);

        request.getRequestDispatcher("/WEB-INF/views/patient/dashboard.jsp").forward(request, response);
    }
}
