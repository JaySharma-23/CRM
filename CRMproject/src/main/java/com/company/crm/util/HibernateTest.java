package com.company.crm.util;

import org.hibernate.Session;
import com.company.crm.config.HibernateUtil;

public class HibernateTest {

    public static void main(String[] args) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        System.out.println("Hibernate connected successfully!");
        session.close();
    }
}
