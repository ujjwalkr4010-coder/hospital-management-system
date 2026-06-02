package com.hospital.servlet;

import com.hospital.entity.Doctor;
import com.hospital.service.DepartmentService;
import com.hospital.service.DoctorService;
import com.hospital.util.SessionUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * UpdateDoctorServlet - Admin updates doctor details
 * URL: /admin/update-doctor
 *
 * @author BCA Group Project Team
 */
@WebServlet("/admin/update-doctor")
public class UpdateDoctorServlet extends HttpServlet {

    private final DoctorService     doctorService     = new DoctorService();
    private final DepartmentService departmentService = new DepartmentService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (!SessionUtil.isAdminLoggedIn(request)) {
            response.sendRedirect(request.getContextPath() + "/admin/login");
            return;
        }

        String idStr = request.getParameter("id");
        int doctorId = parseIntSafe(idStr, 0);

        Doctor doctor = doctorService.getDoctorById(doctorId);
        if (doctor == null) {
            response.sendRedirect(request.getContextPath() + "/admin/doctors?error=Doctor+not+found");
            return;
        }

        request.setAttribute("doctor",      doctor);
        request.setAttribute("departments", departmentService.getAllDepartments());
        request.getRequestDispatcher("/WEB-INF/views/admin/update-doctor.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (!SessionUtil.isAdminLoggedIn(request)) {
            response.sendRedirect(request.getContextPath() + "/admin/login");
            return;
        }

        int    doctorId       = parseIntSafe(request.getParameter("doctorId"), 0);
        String fullName       = request.getParameter("fullName");
        String phone          = request.getParameter("phone");
        String specialization = request.getParameter("specialization");
        String qualification  = request.getParameter("qualification");
        String gender         = request.getParameter("gender");
        String status         = request.getParameter("status");
        int    experience     = parseIntSafe(request.getParameter("experience"), 0);
        double consultFee     = parseDoubleSafe(request.getParameter("consultationFee"), 500.0);
        int    deptId         = parseIntSafe(request.getParameter("deptId"), 0);

        boolean success = doctorService.updateDoctor(
            doctorId, fullName, phone, specialization,
            qualification, experience, consultFee, deptId, gender, status
        );

        if (success) {
            response.sendRedirect(request.getContextPath() + "/admin/doctors?success=Doctor+updated+successfully");
        } else {
            response.sendRedirect(request.getContextPath() + "/admin/update-doctor?id=" + doctorId + "&error=Update+failed");
        }
    }

    private int parseIntSafe(String value, int defaultVal) {
        try { return Integer.parseInt(value); }
        catch (Exception e) { return defaultVal; }
    }

    private double parseDoubleSafe(String value, double defaultVal) {
        try { return Double.parseDouble(value); }
        catch (Exception e) { return defaultVal; }
    }
}
