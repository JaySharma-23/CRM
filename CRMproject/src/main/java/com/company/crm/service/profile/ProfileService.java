package com.company.crm.service.profile;

import javax.servlet.http.HttpSession;

import com.company.crm.dao.profile.ProfileDAO;
import com.company.crm.entity.Profiledetails;

public class ProfileService {

    private ProfileDAO dao = new ProfileDAO();

    public Profiledetails getProfile(HttpSession session) {

        if (session == null) return null;

        Integer userId = null;
        String role = null;

        // ADMIN
        if (session.getAttribute("adminUserId") != null) {
            userId = (Integer) session.getAttribute("adminUserId");
            role = "ADMIN";
        }

        // COUNSELLOR
        else if (session.getAttribute("counsellorUserId") != null) {
            userId = (Integer) session.getAttribute("counsellorUserId");
            role = "COUNSELLOR";
        }

        if (userId == null || role == null) {
            return null;
        }

        Profiledetails profile = dao.findByUserIdAndRole(userId, role);

        // Auto-create profile if missing
        if (profile == null) {
            profile = new Profiledetails();
            profile.setUserId(userId);
            profile.setRole(role);
            dao.save(profile);
        }

        return profile;
    }

    public void updateProfile(Profiledetails profile) {
        dao.update(profile);
    }
}
