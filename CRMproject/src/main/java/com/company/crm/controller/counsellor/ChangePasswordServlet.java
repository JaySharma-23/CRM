package com.company.crm.controller.counsellor;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.company.crm.service.counsellor.CounsellorService;

@WebServlet("/ChangePasswordServlet")
public class ChangePasswordServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    // ✅ DECLARE ONLY (do NOT initialize here)
    private CounsellorService service;

    public ChangePasswordServlet() {
        super();
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        // ✅ Lazy initialization (CRITICAL FIX)
        if (service == null) {
            service = new CounsellorService();
        }

        // 🔐 Session check
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("counsellorId") == null) {
            res.sendRedirect(req.getContextPath() + "/jsp/auth/counsellor-login.jsp");
            return;
        }

        int counsellorId = (int) session.getAttribute("counsellorId");

        String oldPassword = req.getParameter("oldPassword");
        String newPassword = req.getParameter("newPassword");
        String confirmPassword = req.getParameter("confirmPassword");

        // ✅ Basic validation
        if (oldPassword == null || newPassword == null || confirmPassword == null ||
            oldPassword.isEmpty() || newPassword.isEmpty() || confirmPassword.isEmpty()) {

            res.sendRedirect(req.getContextPath()
                    + "/jsp/counsellor/change-password.jsp?error=empty");
            return;
        }

        if (!newPassword.equals(confirmPassword)) {
            res.sendRedirect(req.getContextPath()
                    + "/jsp/counsellor/change-password.jsp?error=nomatch");
            return;
        }

        // 🔁 Change password
        boolean updated = service.changePassword(
                counsellorId,
                oldPassword,
                newPassword
        );

        if (updated) {
            res.sendRedirect(req.getContextPath()
                    + "/jsp/counsellor/change-password.jsp?success=1");
        } else {
            res.sendRedirect(req.getContextPath()
                    + "/jsp/counsellor/change-password.jsp?error=invalid");
        }
    }
}
