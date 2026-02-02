package com.company.crm.dao.admin;

import org.hibernate.Session;
import org.hibernate.Transaction;

import com.company.crm.config.HibernateUtil;
import com.company.crm.entity.Admin;

public class AdminDAO {

    public void save(Admin admin) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = session.beginTransaction();

        session.save(admin);

        tx.commit();
        session.close();
    }

    public Admin findByUsername(String username) {
        Session session = HibernateUtil.getSessionFactory().openSession();

        Admin admin = session.createQuery(
                "from Admin where username = :u",
                Admin.class
        ).setParameter("u", username)
         .uniqueResult();

        session.close();
        return admin;
    }
}
