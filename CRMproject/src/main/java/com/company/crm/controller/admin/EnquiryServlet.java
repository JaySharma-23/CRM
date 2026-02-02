
//
//package com.company.crm.controller.admin;
//
//import java.io.IOException;
//import java.util.List;
//
//import javax.servlet.ServletException;
//import javax.servlet.annotation.WebServlet;
//import javax.servlet.http.*;
//
//import com.company.crm.entity.Enquiry;
//import com.company.crm.service.admin.EnquiryService;
//
//@WebServlet("/admin/enquiries")
//public class EnquiryServlet extends HttpServlet {
//
//    private EnquiryService service = new EnquiryService();
//
//    @Override
//    protected void doGet(HttpServletRequest request, HttpServletResponse response)
//            throws ServletException, IOException {
//
//        List<Enquiry> enquiries = service.getAllEnquiries();
//
//        // MUST MATCH JSP
//        request.setAttribute("enquiries", enquiries);
//
//        request.getRequestDispatcher("/jsp/admin/enquiry-list.jsp")
//               .forward(request, response);
//    }
//
//    @Override
//    protected void doPost(HttpServletRequest request, HttpServletResponse response)
//            throws ServletException, IOException {
//
//        String name = request.getParameter("studentName");
//        String phone = request.getParameter("phone");
//        String email = request.getParameter("email");
//        String course = request.getParameter("course");
//
//        service.addEnquiry(name, phone, email, course);
//
//        response.sendRedirect(request.getContextPath() + "/admin/enquiries");
//    }
//}

package com.company.crm.controller.admin;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.company.crm.entity.Enquiry;
import com.company.crm.service.admin.EnquiryService;

@WebServlet("/admin/enquiries")
public class EnquiryServlet extends HttpServlet {

    private EnquiryService enquiryService = new EnquiryService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 🔐 Admin session check
        if (request.getSession().getAttribute("adminUser") == null) {
            response.sendRedirect(request.getContextPath() + "/jsp/auth/admin-login.jsp");
            return;
        }

        // ✅ Fetch enquiries
        List<Enquiry> enquiries = enquiryService.getAllEnquiries();

        // ✅ Debug (keep for now)
        System.out.println("ENQUIRIES SIZE = " + enquiries.size());

        request.setAttribute("enquiries", enquiries);
        request.getRequestDispatcher("/jsp/admin/enquiry-list.jsp")
               .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Add enquiry
        Enquiry e = new Enquiry();
        e.setStudentName(request.getParameter("studentName"));
        e.setPhone(request.getParameter("phone"));
        e.setEmail(request.getParameter("email"));
        e.setCourse(request.getParameter("course"));
        e.setStatus("New");

        enquiryService.save(e);

        response.sendRedirect(request.getContextPath() + "/admin/enquiries");
    }
}
