package com.company.crm.dao.profile;

import org.hibernate.Session;
import org.hibernate.Transaction;

import com.company.crm.config.HibernateUtil;
import com.company.crm.entity.Profiledetails;

public class ProfileDAO {

    public Profiledetails findByUserIdAndRole(int userId, String role) {

        Session session = HibernateUtil.getSessionFactory().openSession();

        Profiledetails profile = session.createQuery(
                "FROM Profiledetails p WHERE p.userId = :uid AND p.role = :role",
                Profiledetails.class
        )
        .setParameter("uid", userId)
        .setParameter("role", role)
        .uniqueResult();

        session.close();
        return profile;
    }

    public void save(Profiledetails profile) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = session.beginTransaction();

        session.save(profile);

        tx.commit();
        session.close();
    }

    public void update(Profiledetails profile) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = session.beginTransaction();

        session.update(profile);

        tx.commit();
        session.close();
    }
}
