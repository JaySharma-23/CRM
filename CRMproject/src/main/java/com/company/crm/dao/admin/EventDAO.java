package com.company.crm.dao.admin;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.Transaction;

import com.company.crm.config.HibernateUtil;
import com.company.crm.entity.Event;

public class EventDAO {

    public void save(Event event) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = session.beginTransaction();

        session.save(event);

        tx.commit();
        session.close();
    }

    public List<Event> findAll() {
        Session session = HibernateUtil.getSessionFactory().openSession();

        List<Event> list = session.createQuery(
                "from Event", Event.class
        ).list();

        session.close();
        return list;
    }
}
