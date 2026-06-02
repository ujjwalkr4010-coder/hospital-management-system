package com.hospital.servlet;

import com.hospital.service.DoctorService;
import com.hospital.util.SessionUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * DoctorListServlet - Admin views all doctors
 * URL: /admin/doctors
 *
 * @author BCA Group Project Team
 */
@WebServlet("/admin/doctors")
public class DoctorListServlet extends HttpServlet {

    private final DoctorService doctorService = new DoctorService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (!SessionUtil.isAdminLoggedIn(request)) {
            response.sendRedirect(request.getContextPath() + "/admin/login");
            return;
        }

        request.setAttribute("doctors", doctorService.getAllDoctors());
        request.getRequestDispatcher("/WEB-INF/views/admin/doctor-list.jsp").forward(request, response);
    }
}
