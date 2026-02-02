package com.company.crm.dao.admin;

import org.hibernate.Session;
import org.hibernate.Transaction;

import com.company.crm.config.HibernateUtil;
import com.company.crm.entity.Admission;

public class AdmissionDAO {

    public void save(Admission admission) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = session.beginTransaction();

        session.save(admission);

        tx.commit();
        session.close();
    }
}
