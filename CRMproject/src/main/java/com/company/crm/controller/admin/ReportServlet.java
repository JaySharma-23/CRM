package com.company.crm.controller.admin;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.company.crm.service.admin.ReportService;

@WebServlet("/admin/reports")
public class ReportServlet extends HttpServlet {

    private ReportService service = new ReportService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String type = req.getParameter("type");

        if ("students".equals(type)) {
            req.setAttribute("list", service.studentReport());
            req.getRequestDispatcher("/jsp/admin/report-students.jsp").forward(req, resp);
        }
        else if ("enquiries".equals(type)) {
            req.setAttribute("list", service.enquiryReport());
            req.getRequestDispatcher("/jsp/admin/report-enquiries.jsp").forward(req, resp);
        }
        else if ("batches".equals(type)) {
            req.setAttribute("list", service.batchReport());
            req.getRequestDispatcher("/jsp/admin/report-batches.jsp").forward(req, resp);
        }
    }
}
