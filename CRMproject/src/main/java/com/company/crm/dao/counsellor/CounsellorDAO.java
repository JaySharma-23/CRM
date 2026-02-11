package com.company.crm.dao.counsellor;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.Transaction;

import com.company.crm.config.HibernateUtil;
import com.company.crm.entity.Counsellor;

public class CounsellorDAO {

    // ===============================
    // CREATE
    // ===============================

    // Save counsellor (Admin → Create Counsellor)
    public void save(Counsellor counsellor) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = session.beginTransaction();

        session.save(counsellor);

        tx.commit();
        session.close();
    }

    // ===============================
    // READ
    // ===============================

    // Find counsellor by username (Login)
    public Counsellor findByUsername(String username) {
        Session session = HibernateUtil.getSessionFactory().openSession();

        Counsellor counsellor = session.createQuery(
                "from Counsellor where username = :u",
                Counsellor.class
        )
        .setParameter("u", username)
        .uniqueResult();

        session.close();
        return counsellor;
    }

    // Find counsellor by ID (Profile / Change Password)
    public Counsellor findById(int id) {
        Session session = HibernateUtil.getSessionFactory().openSession();

        Counsellor counsellor = session.get(Counsellor.class, id);

        session.close();
        return counsellor;
    }

    // Admin → View all counsellors
    public List<Counsellor> findAll() {
        Session session = HibernateUtil.getSessionFactory().openSession();

        List<Counsellor> list = session
                .createQuery("from Counsellor", Counsellor.class)
                .list();

        session.close();
        return list;
    }

    // ===============================
    // UPDATE
    // ===============================

    // Update counsellor password (Change Password feature)
    public void updatePassword(int counsellorId, String hashedPassword) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = session.beginTransaction();

        Counsellor counsellor = session.get(Counsellor.class, counsellorId);
        if (counsellor != null) {
            counsellor.setPassword(hashedPassword);
            session.update(counsellor);
        }

        tx.commit();
        session.close();
    }

    // Update counsellor profile (Edit Profile feature – optional future use)
    public void updateProfile(Counsellor counsellor) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = session.beginTransaction();

        session.update(counsellor);

        tx.commit();
        session.close();
    }
}
