package com.company.crm.dao.sms;

import java.util.List;

import org.hibernate.Session;

import com.company.crm.config.HibernateUtil;
import com.company.crm.entity.SmsTemplate;

public class SmsTemplateDAO {
	  public List<SmsTemplate> findActiveTemplates() {
	        Session session = HibernateUtil.getSessionFactory().openSession();
	        List<SmsTemplate> list =
	            session.createQuery(
	                "from SmsTemplate where active=true",
	                SmsTemplate.class
	            ).list();
	        session.close();
	        return list;
	    }

}
