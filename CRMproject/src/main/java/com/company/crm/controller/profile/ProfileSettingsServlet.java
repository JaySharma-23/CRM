package com.company.crm.controller.profile;

import java.io.IOException;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.company.crm.entity.Profiledetails;
import com.company.crm.service.profile.ProfileService;

@WebServlet("/profile-settings")
public class ProfileSettingsServlet extends HttpServlet {

    private ProfileService service = new ProfileService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        Profiledetails profile = service.getProfile(session);

        if (profile == null) {
            resp.sendRedirect(req.getContextPath() + "/index.jsp");
            return;
        }

        req.setAttribute("profile", profile);
        req.getRequestDispatcher("/jsp/common/profile-settings.jsp")
           .forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        Profiledetails profile = service.getProfile(session);

        List<String> errors = new ArrayList<>();

        // ================= VALIDATIONS =================

        String name = req.getParameter("name");
        if (name == null || name.trim().length() < 2) {
            errors.add("Name must contain at least 2 characters.");
        }

        String contact = req.getParameter("contact");
        if (contact == null || !contact.matches("\\d{10}")) {
            errors.add("Contact number must be a valid 10-digit number.");
        }

        String email = req.getParameter("email");
        if (email == null || !email.matches("^[A-Za-z0-9+_.-]+@(.+)$")) {
            errors.add("Please enter a valid email address.");
        }

        String aadhaar = req.getParameter("aadhaar");
        if (aadhaar != null && !aadhaar.isEmpty() && !aadhaar.matches("\\d{12}")) {
            errors.add("Aadhaar number must be exactly 12 digits.");
        }

        String pan = req.getParameter("pan");
        if (pan != null && !pan.isEmpty() && !pan.matches("[A-Z]{5}[0-9]{4}[A-Z]")) {
            errors.add("PAN must be in format ABCDE1234F.");
        }

        String ifsc = req.getParameter("ifscCode");
        if (ifsc != null && !ifsc.isEmpty() && !ifsc.matches("[A-Z]{4}0[A-Z0-9]{6}")) {
            errors.add("Invalid IFSC code.");
        }

        // ================= IF ERRORS =================
        if (!errors.isEmpty()) {
            req.setAttribute("errors", errors);
            req.setAttribute("profile", profile);
            req.getRequestDispatcher("/jsp/common/profile-settings.jsp")
               .forward(req, resp);
            return;
        }

        // ================= SAVE DATA =================

        profile.setName(name);
        profile.setContact(contact);
        profile.setEmail(email);
        profile.setGender(req.getParameter("gender"));
        profile.setAddress(req.getParameter("address"));
        profile.setState(req.getParameter("state"));
        profile.setCity(req.getParameter("city"));
        profile.setAadhaar(aadhaar);
        profile.setPan(pan);
        profile.setBankName(req.getParameter("bankName"));
        profile.setAccountNo(req.getParameter("accountNo"));
        profile.setIfscCode(ifsc);
        profile.setBranch(req.getParameter("branch"));

        String dob = req.getParameter("dob");
        if (dob != null && !dob.isEmpty()) {
            profile.setDob(LocalDate.parse(dob));
        }

        service.updateProfile(profile);

        // ✅ Redirect to dashboard after save
        resp.sendRedirect(req.getContextPath() + "/jsp/admin/dashboard.jsp?profileUpdated=1");
    }
}
