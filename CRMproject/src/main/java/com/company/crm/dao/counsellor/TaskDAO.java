package com.company.crm.dao.counsellor;

import java.util.List;

import org.hibernate.Session;

import com.company.crm.config.HibernateUtil;
import com.company.crm.entity.Task;

public class TaskDAO {

    public List<Task> findByCounsellor(String username) {
        Session session = HibernateUtil.getSessionFactory().openSession();

        List<Task> list = session.createQuery(
                "from Task where assignedTo = :u",
                Task.class)
            .setParameter("u", username)
            .list();

        session.close();
        return list;
    }
}
