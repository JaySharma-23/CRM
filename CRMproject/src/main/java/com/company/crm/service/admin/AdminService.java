package com.company.crm.service.admin;

import com.company.crm.dao.admin.AdminDAO;
import com.company.crm.entity.Admin;

public class AdminService {

    private AdminDAO dao = new AdminDAO();

    public void createAdmin(String username, String password) {

        Admin existing = dao.findByUsername(username);
        if (existing != null) {
            System.out.println("Admin already exists");
            return;
        }

        Admin admin = new Admin();
        admin.setUsername(username);
        admin.setPassword(password);
//        admin.setPassword(PasswordUtil.hashPassword(password));


        dao.save(admin);
    }	

    public boolean login(String username, String password) {

        Admin admin = dao.findByUsername(username);

        if (admin == null) {
            return false;
        }

        return admin.getPassword().equals(password);
//        return PasswordUtil.checkPassword(password, admin.getPassword());

    }
    public Admin getByUsername(String username) {
        return dao.findByUsername(username);
    }
}
