package com.hospital.servlet;

import com.hospital.service.*;
import com.hospital.util.SessionUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * AdminDashboardServlet - Loads admin dashboard with statistics
 * URL: /admin/dashboard
 *
 * @author BCA Group Project Team
 */
@WebServlet("/admin/dashboard")
public class AdminDashboardServlet extends HttpServlet {

    private final DoctorService      doctorService      = new DoctorService();
    private final PatientService     patientService     = new PatientService();
    private final AppointmentService appointmentService = new AppointmentService();
    private final BillingService     billingService     = new BillingService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Security check - must be logged in as admin
        if (!SessionUtil.isAdminLoggedIn(request)) {
            response.sendRedirect(request.getContextPath() + "/admin/login");
            return;
        }

        // Load dashboard statistics
        request.setAttribute("totalDoctors",      doctorService.getTotalDoctors());
        request.setAttribute("totalPatients",     patientService.getTotalPatients());
        request.setAttribute("totalAppointments", appointmentService.getTotalAppointments());
        request.setAttribute("todayAppointments", appointmentService.getTodayAppointments());
        request.setAttribute("totalRevenue",      billingService.getTotalRevenue());

        // Load recent appointments for the dashboard table
        request.setAttribute("recentAppointments",
            appointmentService.getAllAppointments().stream().limit(10).collect(java.util.stream.Collectors.toList()));

        request.getRequestDispatcher("/WEB-INF/views/admin/dashboard.jsp").forward(request, response);
    }
}
