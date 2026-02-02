//package com.company.crm.service.admin;
//
//import com.company.crm.dao.admin.AdminCounsellorDAO;
//import com.company.crm.entity.Counsellor;
//import com.company.crm.util.PasswordUtil;
//
//public class AdminCounsellorService {
//
//    private AdminCounsellorDAO dao = new AdminCounsellorDAO();
//
//    public void createCounsellor(String username, String password, String name) {
//
//        Counsellor c = new Counsellor();
//        c.setUsername(username);
////        c.setPassword(password);
//        c.setPassword(PasswordUtil.hashPassword(password));
//        c.setName(name);
//
//        dao.save(c);
//    }
//}
