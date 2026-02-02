package com.company.crm.util;

import com.company.crm.service.counsellor.CounsellorService;

public class CounsellorTest {

    public static void main(String[] args) {

        CounsellorService counsellorService = new CounsellorService();

        // Create default counsellor (RUN ONLY ONCE)
        counsellorService.createCounsellor("coun1", "pass123");

        // Test login
        boolean result = counsellorService.login("coun1", "pass123");
        System.out.println("Counsellor login success: " + result);
    }
}
