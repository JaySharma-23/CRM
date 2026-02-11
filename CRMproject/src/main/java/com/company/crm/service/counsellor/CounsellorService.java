package com.company.crm.service.counsellor;

import java.util.List;

import com.company.crm.dao.counsellor.CounsellorDAO;
import com.company.crm.entity.Counsellor;
import com.company.crm.util.PasswordUtil;

public class CounsellorService {

    private CounsellorDAO dao = new CounsellorDAO();

    /**
     * Create a new counsellor (called by Admin)
     */
    public void createCounsellor(String username, String password) {

        Counsellor existing = dao.findByUsername(username);
        if (existing != null) {
            System.out.println("Counsellor already exists");
            return;
        }

        Counsellor counsellor = new Counsellor();
        counsellor.setUsername(username);
        counsellor.setPassword(PasswordUtil.hashPassword(password));

        dao.save(counsellor);
        System.out.println("Counsellor created successfully");
    }

    /**
     * Counsellor login authentication
     */
    public boolean login(String username, String password) {

        Counsellor counsellor = dao.findByUsername(username);

        if (counsellor == null) {
            return false;
        }

        return PasswordUtil.checkPassword(password, counsellor.getPassword());
    }

    /**
     * Fetch counsellor by username
     */
    public Counsellor getByUsername(String username) {
        return dao.findByUsername(username);
    }

    /**
     * 🔹 Admin feature: Fetch all counsellors
     */
    public List<Counsellor> getAllCounsellors() {
        return dao.findAll();
    }

    // ===============================
    // 🔹 PROFILE SETTINGS FEATURES
    // ===============================

    /**
     * Fetch counsellor by ID (used from session)
     */
    public Counsellor getById(int counsellorId) {
        return dao.findById(counsellorId);
    }

    /**
     * Change counsellor password
     */
    public boolean changePassword(int counsellorId,
                                  String oldPassword,
                                  String newPassword) {

        Counsellor counsellor = dao.findById(counsellorId);

        if (counsellor == null) {
            return false;
        }

        // Verify old password
        boolean match = PasswordUtil.checkPassword(
                oldPassword,
                counsellor.getPassword()
        );

        if (!match) {
            return false;
        }

        // Hash and update new password
        String hashed = PasswordUtil.hashPassword(newPassword);
        dao.updatePassword(counsellorId, hashed);

        return true;
    }
}
