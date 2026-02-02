package com.company.crm.controller.admin;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.company.crm.service.admin.AdmissionService;

@WebServlet("/admin/admission")
public class AdmissionServlet extends HttpServlet {
	
    private AdmissionService service = new AdmissionService();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        int enquiryId = Integer.parseInt(req.getParameter("enquiryId"));
        String name = req.getParameter("studentName");
        String course = req.getParameter("course");
        double fees = Double.parseDouble(req.getParameter("fees"));

        service.convertEnquiryToAdmission(enquiryId, name, course, fees);

        resp.sendRedirect(req.getContextPath() + "/admin/enquiries");
    }
}
