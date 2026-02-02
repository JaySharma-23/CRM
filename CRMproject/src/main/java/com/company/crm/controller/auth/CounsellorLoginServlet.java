package com.company.crm.controller.auth;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.company.crm.service.counsellor.CounsellorService;

@WebServlet("/counsellor/login")
public class CounsellorLoginServlet extends HttpServlet {

    private CounsellorService service = new CounsellorService();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String username = req.getParameter("username");
        String password = req.getParameter("password");

        boolean valid = service.login(username, password);
 
        if (valid) { 
            HttpSession session = req.getSession();
            session.setAttribute("counsellorUser", username);
//            session.setAttribute("loggedCounsellor", counsellorObject);



            resp.sendRedirect(req.getContextPath() + "/jsp/counsellor/dashboard.jsp");
        } else {
            req.setAttribute("error", "Invalid credentials");
            req.getRequestDispatcher("/jsp/auth/login.jsp")
               .forward(req, resp);
        }
    }
}
