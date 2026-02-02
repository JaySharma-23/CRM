//package com.company.crm.controller.auth;
//
//import java.io.IOException;
//import javax.servlet.annotation.WebServlet;
//import javax.servlet.http.*;
//
//@WebServlet("/admin/logout")
//public class LogoutServlet extends HttpServlet {
//
//    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
//            throws IOException {
//
//        HttpSession session = req.getSession(false);
//        if (session != null) {
//            session.invalidate();
//        }
//
//        resp.sendRedirect(req.getContextPath() + "/jsp/auth/login.jsp");
//    }
//}


package com.company.crm.controller.auth;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.*;

public class LogoutServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session != null) {
            session.invalidate();
        }

        // ✅ Always go to landing page
        response.sendRedirect(request.getContextPath() + "/index.jsp");
    }
}
