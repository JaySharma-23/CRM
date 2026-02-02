//
//package com.company.crm.service.admin;
//
//import java.util.List;
//
//import com.company.crm.dao.admin.EnquiryDAO;
//import com.company.crm.entity.Enquiry;
//
//public class EnquiryService {
//
//    private EnquiryDAO dao = new EnquiryDAO();
//
//    public void addEnquiry(String name, String phone, String email, String course) {
//
//        Enquiry e = new Enquiry();
//        e.setStudentName(name);
//        e.setPhone(phone);
//        e.setEmail(email);
//        e.setCourse(course);
//        e.setStatus("New");
//
//        dao.save(e);
//    }
//
//    public List<Enquiry> getAllEnquiries() {
//        return dao.findAll();
//    }
//}

package com.company.crm.service.admin;

import java.util.List;

import com.company.crm.dao.admin.EnquiryDAO;
import com.company.crm.entity.Enquiry;

public class EnquiryService {

    private EnquiryDAO dao = new EnquiryDAO();

    public void save(Enquiry enquiry) {
        dao.save(enquiry);
    }

    public List<Enquiry> getAllEnquiries() {
        return dao.findAll();
    }
}
