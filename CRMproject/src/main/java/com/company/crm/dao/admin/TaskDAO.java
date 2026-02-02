
package com.company.crm.dao.admin;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.Transaction;

import com.company.crm.config.HibernateUtil;
import com.company.crm.entity.Task;

public class TaskDAO {

    public void save(Task task) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = session.beginTransaction();

        session.save(task);

        tx.commit();
        session.close();
    }

    public List<Task> getAllTasks() {
        Session session = HibernateUtil.getSessionFactory().openSession();

        List<Task> list = session.createQuery("from Task", Task.class).list();

        session.close();
        return list;
    }
}

//
//package com.company.crm.dao.admin;
//
//import java.util.List;
//
//import org.hibernate.Session;
//import org.hibernate.Transaction;
//
//import com.company.crm.config.HibernateUtil;
//import com.company.crm.entity.Task;
//
//public class TaskDAO {
//
//    public void save(Task task) {
//        Session session = HibernateUtil.getSessionFactory().openSession();
//        Transaction tx = session.beginTransaction();
//
//        session.save(task);
//
//        tx.commit();
//        session.close();
//    }
//
//    public List<Task> findByCounsellorUsername(String username) {
//        Session session = HibernateUtil.getSessionFactory().openSession();
//
//        List<Task> tasks = session.createQuery(
//                "from Task t where t.counsellor.username = :u",
//                Task.class
//        ).setParameter("u", username).list();
//
//        session.close();
//        return tasks;
//    }
//    
//    public List<Task> findAll() {
//        Session session = HibernateUtil.getSessionFactory().openSession();
//        List<Task> list = session.createQuery("from Task", Task.class).list();
//        session.close();
//        return list;
//    }
//
//}
