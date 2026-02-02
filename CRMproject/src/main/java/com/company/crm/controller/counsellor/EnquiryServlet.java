//package com.company.crm.controller.counsellor;
//
//import java.io.IOException;
//import javax.servlet.ServletException;
//import javax.servlet.annotation.WebServlet;
//import javax.servlet.http.*;
//
//import com.company.crm.service.counsellor.EnquiryService;
//
//@WebServlet("/counsellor/enquiries")
//public class EnquiryServlet extends HttpServlet {
//
//    private EnquiryService enquiryService = new EnquiryService();
//
//    @Override
//    protected void doGet(HttpServletRequest request, HttpServletResponse response)
//            throws ServletException, IOException {
//
//        // ✅ Session check
//        HttpSession session = request.getSession(false);
//        if (session == null || session.getAttribute("counsellorUser") == null) {
//            response.sendRedirect(request.getContextPath() + "/jsp/auth/login.jsp");
//            return;
//        }
//
//        // ✅ Fetch data
//        request.setAttribute("enquiryList", enquiryService.getAllEnquiries());
//
//        // ✅ Forward to JSP
//        request.getRequestDispatcher("/jsp/counsellor/enquiry.jsp")
//               .forward(request, response);
//    }
//}
