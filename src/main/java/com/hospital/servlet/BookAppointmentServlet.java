package com.hospital.servlet;

import com.hospital.service.AppointmentService;
import com.hospital.service.DoctorService;
import com.hospital.util.SessionUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * BookAppointmentServlet - Patient books an appointment
 * URL: /patient/book-appointment
 *
 * @author BCA Group Project Team
 */
@WebServlet("/patient/book-appointment")
public class BookAppointmentServlet extends HttpServlet {

    private final AppointmentService appointmentService = new AppointmentService();
    private final DoctorService      doctorService      = new DoctorService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (!SessionUtil.isPatientLoggedIn(request)) {
            response.sendRedirect(request.getContextPath() + "/patient/login");
            return;
        }

        // Load active doctors for the booking form
        request.setAttribute("doctors", doctorService.getActiveDoctors());

        // Available time slots
        String[] timeSlots = {
            "09:00 AM", "09:30 AM", "10:00 AM", "10:30 AM",
            "11:00 AM", "11:30 AM", "12:00 PM", "02:00 PM",
            "02:30 PM", "03:00 PM", "03:30 PM", "04:00 PM",
            "04:30 PM", "05:00 PM"
        };
        request.setAttribute("timeSlots", timeSlots);

        request.getRequestDispatcher("/WEB-INF/views/patient/book-appointment.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (!SessionUtil.isPatientLoggedIn(request)) {
            response.sendRedirect(request.getContextPath() + "/patient/login");
            return;
        }

        int    patientId = SessionUtil.getPatientId(request);
        String doctorIdStr = request.getParameter("doctorId");
        String dateStr     = request.getParameter("appointmentDate");
        String timeSlot    = request.getParameter("timeSlot");
        String reason      = request.getParameter("reason");

        int doctorId;
        try {
            doctorId = Integer.parseInt(doctorIdStr);
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Please select a valid doctor.");
            request.setAttribute("doctors", doctorService.getActiveDoctors());
            request.getRequestDispatcher("/WEB-INF/views/patient/book-appointment.jsp").forward(request, response);
            return;
        }

        boolean success = appointmentService.bookAppointment(
            patientId, doctorId, dateStr, timeSlot, reason
        );

        if (success) {
            response.sendRedirect(request.getContextPath() + "/patient/appointments?success=Appointment+booked+successfully");
        } else {
            request.setAttribute("error", "Failed to book appointment. Please try again.");
            request.setAttribute("doctors", doctorService.getActiveDoctors());
            request.getRequestDispatcher("/WEB-INF/views/patient/book-appointment.jsp").forward(request, response);
        }
    }
}
