package com.company.crm.service.admin;

import java.util.List;
import com.company.crm.dao.admin.ReportDAO;
import com.company.crm.entity.*;

public class ReportService {

    private ReportDAO dao = new ReportDAO();

    public List<Student> studentReport() {
        return dao.getAllStudents();
    }

    public List<Enquiry> enquiryReport() {
        return dao.getAllEnquiries();
    }

    public List<Batch> batchReport() {
        return dao.getAllBatches();
    }
}
