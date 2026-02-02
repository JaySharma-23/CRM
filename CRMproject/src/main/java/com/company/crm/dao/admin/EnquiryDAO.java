
//
//package com.company.crm.dao.admin;
//
//import java.util.List;
//
//import org.hibernate.Session;
//import org.hibernate.Transaction;
//
//import com.company.crm.config.HibernateUtil;
//import com.company.crm.entity.Enquiry;
//
//public class EnquiryDAO {
//
//    public void save(Enquiry enquiry) {
//        Session session = HibernateUtil.getSessionFactory().openSession();
//        Transaction tx = session.beginTransaction();
//
//        session.save(enquiry);
//
//        tx.commit();
//        session.close();
//    }
//
//    public List<Enquiry> findAll() {
//        Session session = HibernateUtil.getSessionFactory().openSession();
//        List<Enquiry> list =
//                session.createQuery("from Enquiry", Enquiry.class).list();
//        session.close();
//        return list;
//    }
//}

package com.company.crm.dao.admin;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.Transaction;

import com.company.crm.config.HibernateUtil;
import com.company.crm.entity.Enquiry;

public class EnquiryDAO {

    public void save(Enquiry enquiry) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = session.beginTransaction();

        session.save(enquiry);

        tx.commit();
        session.close();
    }

    public List<Enquiry> findAll() {
        Session session = HibernateUtil.getSessionFactory().openSession();

        List<Enquiry> list = session
                .createQuery("from Enquiry", Enquiry.class)
                .getResultList();

        session.close();
        return list;
    }
}
