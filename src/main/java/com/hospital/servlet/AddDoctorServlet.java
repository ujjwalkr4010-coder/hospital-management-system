package com.hospital.servlet;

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
 * AddDoctorServlet - Admin adds a new doctor
 * URL: /admin/add-doctor
 *
 * @author BCA Group Project Team
 */
@WebServlet("/admin/add-doctor")
public class AddDoctorServlet extends HttpServlet {

    private final DoctorService     doctorService     = new DoctorService();
    private final DepartmentService departmentService = new DepartmentService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (!SessionUtil.isAdminLoggedIn(request)) {
            response.sendRedirect(request.getContextPath() + "/admin/login");
            return;
        }

        // Load departments for the dropdown
        request.setAttribute("departments", departmentService.getAllDepartments());
        request.getRequestDispatcher("/WEB-INF/views/admin/add-doctor.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (!SessionUtil.isAdminLoggedIn(request)) {
            response.sendRedirect(request.getContextPath() + "/admin/login");
            return;
        }

        // Read form parameters
        String fullName        = request.getParameter("fullName");
        String email           = request.getParameter("email");
        String password        = request.getParameter("password");
        String phone           = request.getParameter("phone");
        String specialization  = request.getParameter("specialization");
        String qualification   = request.getParameter("qualification");
        String gender          = request.getParameter("gender");
        String experienceStr   = request.getParameter("experience");
        String feeStr          = request.getParameter("consultationFee");
        String deptIdStr       = request.getParameter("deptId");

        // Parse numeric values safely
        int    experience     = parseIntSafe(experienceStr, 0);
        double consultFee     = parseDoubleSafe(feeStr, 500.0);
        int    deptId         = parseIntSafe(deptIdStr, 0);

        // Call service to add doctor
        boolean success = doctorService.addDoctor(
            fullName, email, password, phone,
            specialization, qualification,
            experience, consultFee, deptId, gender
        );

        if (success) {
            response.sendRedirect(request.getContextPath() + "/admin/doctors?success=Doctor+added+successfully");
        } else {
            request.setAttribute("error", "Failed to add doctor. Email may already exist.");
            request.setAttribute("departments", departmentService.getAllDepartments());
            request.getRequestDispatcher("/WEB-INF/views/admin/add-doctor.jsp").forward(request, response);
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
