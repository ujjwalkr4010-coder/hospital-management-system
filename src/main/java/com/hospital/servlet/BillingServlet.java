package com.hospital.servlet;

import com.hospital.entity.Billing;
import com.hospital.service.BillingService;
import com.hospital.util.SessionUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * BillingServlet - Handles billing operations
 * URL: /billing
 *
 * @author BCA Group Project Team
 */
@WebServlet("/billing")
public class BillingServlet extends HttpServlet {

    private final BillingService billingService = new BillingService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("view".equals(action)) {
            // View a specific bill (patient or admin)
            int billId = Integer.parseInt(request.getParameter("billId"));
            Billing bill = billingService.getBillById(billId);
            request.setAttribute("bill", bill);
            request.getRequestDispatcher("/WEB-INF/views/billing/invoice.jsp").forward(request, response);

        } else if ("pay".equals(action)) {
            // Mark bill as paid (admin)
            if (!SessionUtil.isAdminLoggedIn(request)) {
                response.sendRedirect(request.getContextPath() + "/admin/login");
                return;
            }
            int billId = Integer.parseInt(request.getParameter("billId"));
            billingService.markAsPaid(billId);
            response.sendRedirect(request.getContextPath() + "/admin/billing?success=Payment+recorded");

        } else if ("patient".equals(action)) {
            // Patient views their bills
            if (!SessionUtil.isPatientLoggedIn(request)) {
                response.sendRedirect(request.getContextPath() + "/patient/login");
                return;
            }
            int patientId = SessionUtil.getPatientId(request);
            request.setAttribute("bills", billingService.getPatientBills(patientId));
            request.getRequestDispatcher("/WEB-INF/views/patient/bills.jsp").forward(request, response);

        } else {
            // Admin views all bills
            if (!SessionUtil.isAdminLoggedIn(request)) {
                response.sendRedirect(request.getContextPath() + "/admin/login");
                return;
            }
            request.setAttribute("bills",        billingService.getAllBills());
            request.setAttribute("totalRevenue", billingService.getTotalRevenue());
            request.getRequestDispatcher("/WEB-INF/views/admin/billing.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Admin updates bill charges
        if (!SessionUtil.isAdminLoggedIn(request)) {
            response.sendRedirect(request.getContextPath() + "/admin/login");
            return;
        }

        int    billId          = Integer.parseInt(request.getParameter("billId"));
        double medicineCharges = parseDouble(request.getParameter("medicineCharges"), 0);
        double testCharges     = parseDouble(request.getParameter("testCharges"), 0);
        double otherCharges    = parseDouble(request.getParameter("otherCharges"), 0);

        billingService.updateBill(billId, medicineCharges, testCharges, otherCharges);
        response.sendRedirect(request.getContextPath() + "/billing?action=view&billId=" + billId);
    }

    private double parseDouble(String val, double def) {
        try { return Double.parseDouble(val); }
        catch (Exception e) { return def; }
    }
}
