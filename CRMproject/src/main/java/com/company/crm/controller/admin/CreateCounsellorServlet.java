//package com.company.crm.controller.admin;
//
//import java.io.IOException;
//
//import javax.servlet.ServletException;
//import javax.servlet.annotation.WebServlet;
//import javax.servlet.http.*;
//
//import com.company.crm.service.admin.AdminCounsellorService;
//
//@WebServlet("/admin/create-counsellor")
//public class CreateCounsellorServlet extends HttpServlet {
//
//    private AdminCounsellorService service = new AdminCounsellorService();
//
//    @Override
//    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
//            throws ServletException, IOException {
//
//        String username = req.getParameter("username");
//        String password = req.getParameter("password");
//        String name = req.getParameter("name");
//
//        service.createCounsellor(username, password, name);
//
//        resp.sendRedirect(req.getContextPath()
//                + "/jsp/admin/create-counsellor.jsp?success=true");
//    }
//}
package com.company.crm.controller.admin;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.company.crm.service.counsellor.CounsellorService;

@WebServlet("/admin/createCounsellor")
public class CreateCounsellorServlet extends HttpServlet {

    private CounsellorService service = new CounsellorService();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        service.createCounsellor(username, password);

        // Always redirect back to dashboard
        response.sendRedirect(
            request.getContextPath() + "/jsp/admin/dashboard.jsp"
        );
    }
}
