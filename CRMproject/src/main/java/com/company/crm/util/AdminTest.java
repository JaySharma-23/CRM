package com.company.crm.util;

import com.company.crm.service.admin.AdminService;

public class AdminTest {

    public static void main(String[] args) {

        AdminService adminService = new AdminService();

        // Create default admin (runs once)
        adminService.createAdmin("admin", "admin123");

        // Test login
        boolean result = adminService.login("admin", "admin123");
        System.out.println("Login success: " + result);
    }
}
