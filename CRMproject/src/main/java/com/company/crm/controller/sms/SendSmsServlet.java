package com.company.crm.controller.sms;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.company.crm.service.sms.SmsService;


public class SendSmsServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        // 🔐 ROLE CHECK (Admin OR Counsellor)
        HttpSession session = req.getSession(false);

        if (session == null ||
           (session.getAttribute("adminUser") == null &&
            session.getAttribute("counsellorUser") == null)) {

            res.sendRedirect(
                req.getContextPath() + "/jsp/auth/admin-login.jsp"
            );
            return;
        }

        // 📥 READ FORM DATA
        String message = req.getParameter("message");
        String[] studentIds = req.getParameterValues("studentId");

        // ❌ VALIDATION (VERY IMPORTANT)
        if (message == null || message.trim().isEmpty()) {
            res.sendRedirect(
                req.getContextPath() + "/sms?error=emptyMessage"
            );
            return;
        }

        if (studentIds == null || studentIds.length == 0) {
            res.sendRedirect(
                req.getContextPath() + "/sms?error=noStudents"
            );
            return;
        }

        // 🚀 SEND SMS
        SmsService service = new SmsService();
        service.sendBulkSms(studentIds, message);

        // ✅ SUCCESS REDIRECT
        res.sendRedirect(
            req.getContextPath() + "/sms?success=true"
        );
    }
}
