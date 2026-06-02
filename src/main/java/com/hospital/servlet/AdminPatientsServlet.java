package com.hospital.servlet;

import com.hospital.service.PatientService;
import com.hospital.util.SessionUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * AdminPatientsServlet - Admin views all patients
 * URL: /admin/patients
 *
 * @author BCA Group Project Team
 */
@WebServlet("/admin/patients")
public class AdminPatientsServlet extends HttpServlet {

    private final PatientService patientService = new PatientService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (!SessionUtil.isAdminLoggedIn(request)) {
            response.sendRedirect(request.getContextPath() + "/admin/login");
            return;
        }

        request.setAttribute("patients", patientService.getAllPatients());
        request.getRequestDispatcher("/WEB-INF/views/admin/patient-list.jsp").forward(request, response);
    }
}
