package com.company.crm.controller.auth;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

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

            // 🔥 REQUIRED FOR PROFILE MODULE
            session.setAttribute("adminUser", username);
            session.setAttribute("adminUserId", 1); // TEMP / SINGLE ADMIN

            response.sendRedirect(
                request.getContextPath() + "/jsp/admin/dashboard.jsp"
            );
        } else {
            response.sendRedirect(
                request.getContextPath() + "/jsp/auth/admin-login.jsp?error=1"
            );
        }
    }
}
