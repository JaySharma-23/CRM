//package com.company.crm.dao.counsellor;
//
//import java.util.List;
//
//import org.hibernate.Session;
//import org.hibernate.query.Query;
//
//import com.company.crm.config.HibernateUtil;
//import com.company.crm.entity.counsellor.Enquiry;
//
//public class EnquiryDAO {
//
//    public List<Enquiry> findAll() {
//
//        Session session = HibernateUtil.getSessionFactory().openSession();
//        List<Enquiry> list = null;
//
//        try {
//            Query<Enquiry> query = session.createQuery(
//                "FROM Enquiry",
//                Enquiry.class
//            );
//            list = query.list();
//        } finally {
//            session.close();
//        }
//
//        return list;
//    }
//}
