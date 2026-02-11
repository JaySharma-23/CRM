package com.company.crm.service.sms;

import java.time.LocalDateTime;

import com.company.crm.dao.admin.StudentDAO;
import com.company.crm.dao.sms.SmsLogDao;     // ✅ keep existing DAO
import com.company.crm.entity.Sms_Logs;       // ✅ keep existing entity
import com.company.crm.entity.Student;
import com.company.crm.util.SmsApiUtil;

public class SmsService {

    public void sendBulkSms(String[] studentIds, String message) {

        StudentDAO studentDAO = new StudentDAO();
        SmsLogDao logDAO = new SmsLogDao();

        for (String idStr : studentIds) {

            int id = Integer.parseInt(idStr);
            Student student = studentDAO.findById(id);

            if (student == null) {
                continue; // safety
            }

            String finalMessage =
                message.replace("{{name}}", student.getName());

            boolean sent =
                SmsApiUtil.sendSms(student.getPhone(), finalMessage);

            Sms_Logs log = new Sms_Logs();
            log.setStudentId(id);
            log.setPhone(student.getPhone());
            log.setMessage(finalMessage);
            log.setSentOn(LocalDateTime.now());
            log.setStatus(sent ? "SENT" : "FAILED");

            // ✅ DO NOT CHANGE THIS
            logDAO.saveSmsLogs(log);
        }
    }
}