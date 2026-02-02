package com.company.crm.dao.admin;

import java.util.List;
import org.hibernate.Session;
import com.company.crm.config.HibernateUtil;
import com.company.crm.entity.Student;
import com.company.crm.entity.Enquiry;
import com.company.crm.entity.Batch;

public class ReportDAO {

    public List<Student> getAllStudents() {
        Session session = HibernateUtil.getSessionFactory().openSession();
        List<Student> list = session.createQuery("from Student", Student.class).list();
        session.close();
        return list;
    }

    public List<Enquiry> getAllEnquiries() {
        Session session = HibernateUtil.getSessionFactory().openSession();
        List<Enquiry> list = session.createQuery("from Enquiry", Enquiry.class).list();
        session.close();
        return list;
    }

    public List<Batch> getAllBatches() {
        Session session = HibernateUtil.getSessionFactory().openSession();
        List<Batch> list = session.createQuery("from Batch", Batch.class).list();
        session.close();
        return list;
    }
}
