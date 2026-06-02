package com.hospital.servlet;

import com.hospital.entity.Appointment;
import com.hospital.service.AppointmentService;
import com.hospital.service.PrescriptionService;
import com.hospital.util.SessionUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * PrescriptionServlet - Doctor adds prescription; Patient views prescriptions
 * URL: /prescription
 *
 * @author BCA Group Project Team
 */
@WebServlet("/prescription")
public class PrescriptionServlet extends HttpServlet {

    private final PrescriptionService prescriptionService = new PrescriptionService();
    private final AppointmentService  appointmentService  = new AppointmentService();

    /**
     * GET - Doctor views the prescription form for an appointment
     *       Patient views their prescriptions
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("add".equals(action)) {
            // Doctor adding prescription
            if (!SessionUtil.isDoctorLoggedIn(request)) {
                response.sendRedirect(request.getContextPath() + "/doctor/login");
                return;
            }

            String apptIdStr = request.getParameter("appointmentId");
            int appointmentId = Integer.parseInt(apptIdStr);
            Appointment appt = appointmentService.getAppointmentById(appointmentId);

            request.setAttribute("appointment", appt);
            request.getRequestDispatcher("/WEB-INF/views/doctor/add-prescription.jsp").forward(request, response);

        } else {
            // Patient viewing prescriptions
            if (!SessionUtil.isPatientLoggedIn(request)) {
                response.sendRedirect(request.getContextPath() + "/patient/login");
                return;
            }

            int patientId = SessionUtil.getPatientId(request);
            request.setAttribute("prescriptions", prescriptionService.getPatientPrescriptions(patientId));
            request.getRequestDispatcher("/WEB-INF/views/patient/prescriptions.jsp").forward(request, response);
        }
    }

    /**
     * POST - Doctor submits prescription form
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (!SessionUtil.isDoctorLoggedIn(request)) {
            response.sendRedirect(request.getContextPath() + "/doctor/login");
            return;
        }

        int    appointmentId = Integer.parseInt(request.getParameter("appointmentId"));
        int    doctorId      = SessionUtil.getDoctorId(request);
        int    patientId     = Integer.parseInt(request.getParameter("patientId"));
        String diagnosis     = request.getParameter("diagnosis");
        String medicines     = request.getParameter("medicines");
        String instructions  = request.getParameter("instructions");
        String followUpDate  = request.getParameter("followUpDate");

        boolean success = prescriptionService.addPrescription(
            appointmentId, doctorId, patientId,
            diagnosis, medicines, instructions, followUpDate
        );

        if (success) {
            response.sendRedirect(request.getContextPath() + "/doctor/dashboard?success=Prescription+added");
        } else {
            response.sendRedirect(request.getContextPath() + "/doctor/dashboard?error=Failed+to+add+prescription");
        }
    }
}
