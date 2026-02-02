package com.company.crm.service.admin;

import java.time.LocalDate;

import org.hibernate.Session;
import org.hibernate.Transaction;

import com.company.crm.config.HibernateUtil;
import com.company.crm.entity.Admission;
import com.company.crm.entity.Enquiry;
import com.company.crm.entity.Student;

public class AdmissionService {

    public void convertEnquiryToAdmission(
            int enquiryId,
            String studentName,
            String course,
            double fees) {

        Session session = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = session.beginTransaction();

        // 1. Save Admission
        Admission admission = new Admission();
        admission.setEnquiryId(enquiryId);
        admission.setStudentName(studentName);
        admission.setCourse(course);
        admission.setFees(fees);
        admission.setAdmissionDate(LocalDate.now());

        session.save(admission);

        // 2. Update Enquiry status
        Enquiry enquiry = session.get(Enquiry.class, enquiryId);
        enquiry.setStatus("Converted");
        session.update(enquiry);

        // 3. Create Student record
        Student student = new Student();
        student.setName(studentName);
        student.setCourse(course);
        student.setStatus("Admitted");

        session.save(student);

        tx.commit();
        session.close();
    }
}
