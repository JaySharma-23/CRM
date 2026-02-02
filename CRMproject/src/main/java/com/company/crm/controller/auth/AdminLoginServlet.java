//package com.company.crm.controller.auth;
//
//import java.io.IOException;
//
//import javax.servlet.ServletException;
//import javax.servlet.annotation.WebServlet;
//import javax.servlet.http.*;
//
//import com.company.crm.service.admin.AdminService;
//
//@WebServlet("/admin/login")
//public class AdminLoginServlet extends HttpServlet {
//
//    private AdminService service = new AdminService();
//
//    @Override
//    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
//            throws ServletException, IOException {
//
//        String username = req.getParameter("username");
//        String password = req.getParameter("password");
//
//        boolean isValid = service.login(username, password);
//
//        if (isValid) {
//            HttpSession session = req.getSession();
//            session.setAttribute("adminUser", username);
////            session.setAttribute("adminUser", admin.getUsername());
//
//
//            resp.sendRedirect(req.getContextPath() + "/jsp/admin/dashboard.jsp");
//        } else {
//            req.setAttribute("error", "Invalid username or password");
//            req.getRequestDispatcher("/jsp/auth/login.jsp")
//               .forward(req, resp);
//        }
//    }
//}

package com.company.crm.controller.auth;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.company.crm.service.admin.AdminService;

@WebServlet("/admin/login")
public class AdminLoginServlet extends HttpServlet {

    private AdminService service = new AdminService();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        boolean valid = service.login(username, password);

        if (valid) {
            HttpSession session = request.getSession();
            session.setAttribute("adminUser", username);

            response.sendRedirect(request.getContextPath() + "/jsp/admin/dashboard.jsp");
        } else {
            // ✅ redirect with flag (NO forward)
            response.sendRedirect(
                request.getContextPath() + "/jsp/auth/admin-login.jsp?error=1"
            );
        }
    }
}

