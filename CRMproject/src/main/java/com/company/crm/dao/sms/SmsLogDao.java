package com.company.crm.dao.sms;

import java.util.List;
import org.hibernate.Session;
import org.hibernate.Transaction;

import com.company.crm.config.HibernateUtil;
import com.company.crm.entity.Sms_Logs;

public class SmsLogDao {

    public List<Sms_Logs> findAll() {
        Session session = HibernateUtil.getSessionFactory().openSession();

        List<Sms_Logs> list = session
            // ✅ USE ENTITY CLASS NAME, NOT TABLE NAME
            .createQuery("from Sms_Logs order by sentOn desc", Sms_Logs.class)
            .list();

        session.close();
        return list;
    }
    public void saveSmsLogs(Sms_Logs log) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = session.beginTransaction();

        session.save(log);

        tx.commit();
        session.close();
    }
}