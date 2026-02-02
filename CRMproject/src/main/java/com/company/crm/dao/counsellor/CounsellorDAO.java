
//package com.company.crm.dao.counsellor;
//
//import org.hibernate.Session;
//import org.hibernate.Transaction;
//
//import com.company.crm.config.HibernateUtil;
//import com.company.crm.entity.Counsellor;
//
//public class CounsellorDAO {
//
//    public void save(Counsellor counsellor) {
//        Session session = HibernateUtil.getSessionFactory().openSession();
//        Transaction tx = session.beginTransaction();
//
//        session.save(counsellor);
//
//        tx.commit();
//        session.close();
//    }
//
//    public Counsellor findByUsername(String username) {
//        Session session = HibernateUtil.getSessionFactory().openSession();
//
//        Counsellor c = session.createQuery(
//                "from Counsellor where username = :u",
//                Counsellor.class
//        ).setParameter("u", username)
//         .uniqueResult();
//
//        session.close();
//        return c;
//    }
//}

package com.company.crm.dao.counsellor;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.Transaction;

import com.company.crm.config.HibernateUtil;
import com.company.crm.entity.Counsellor;

public class CounsellorDAO {

    // Save counsellor (used by Admin create counsellor)
    public void save(Counsellor counsellor) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = session.beginTransaction();

        session.save(counsellor);

        tx.commit();
        session.close();
    }

    // Find counsellor by username (used for login)
    public Counsellor findByUsername(String username) {
        Session session = HibernateUtil.getSessionFactory().openSession();

        Counsellor c = session.createQuery(
                "from Counsellor where username = :u",
                Counsellor.class
        )
        .setParameter("u", username)
        .uniqueResult();

        session.close();
        return c;
    }

    // 🔹 NEW METHOD: Get all counsellors (Admin → View Counsellors)
    public List<Counsellor> findAll() {
//        Session session = HibernateUtil.getSessionFactory().openSession();
//
//        List<Counsellor> list = session.createQuery(
//                "from Counsellor",
//                Counsellor.class
//        ).getResultList();
//
//        session.close();
//        return list;
    	
    	Session session = HibernateUtil.getSessionFactory().openSession();

        List<Counsellor> list = session
                .createQuery("from Counsellor", Counsellor.class)
                .list();

        session.close();
        return list;
    }
}

