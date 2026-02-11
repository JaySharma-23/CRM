//package com.company.crm.dao.admin;
//
//import java.util.List;
//
//import org.hibernate.Session;
//import org.hibernate.Transaction;
//
//import com.company.crm.config.HibernateUtil;
//import com.company.crm.entity.Student;
//
//public class StudentDAO {
//
//    public void save(Student student) {
//        Session session = HibernateUtil.getSessionFactory().openSession();
//        Transaction tx = session.beginTransaction();
//
//        session.save(student);
//
//        tx.commit();
//        session.close();
//    }
//
//    public List<Student> findAll() {
//        Session session = HibernateUtil.getSessionFactory().openSession();
//
//        List<Student> list = session.createQuery(
//                "from Student", Student.class).list();
//
//        session.close();
//        return list;
//    }
//}

package com.company.crm.dao.admin;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.Transaction;

import com.company.crm.config.HibernateUtil;
import com.company.crm.entity.Student;

public class StudentDAO {

    public void save(Student student) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = session.beginTransaction();

        session.save(student);

        tx.commit();
        session.close();
    }

    public List<Student> findAll() {
        Session session = HibernateUtil.getSessionFactory().openSession();

        List<Student> list = session
                .createQuery("from Student", Student.class)
                .list();

        session.close();
        return list;
    }
    public Student findById(int id) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        Student student = session.get(Student.class, id);
        session.close();
        return student;
    }
}
