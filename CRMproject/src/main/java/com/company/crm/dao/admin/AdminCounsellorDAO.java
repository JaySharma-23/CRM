package com.company.crm.dao.admin;

import org.hibernate.Session;
import org.hibernate.Transaction;

import com.company.crm.config.HibernateUtil;
import com.company.crm.entity.Counsellor;

public class AdminCounsellorDAO {

    public void save(Counsellor counsellor) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = session.beginTransaction();

        session.save(counsellor);

        tx.commit();
        session.close();
    }
}
