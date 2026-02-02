//package com.company.crm.service.admin;
//
//import java.util.List;
//
//import com.company.crm.dao.admin.StudentDAO;
//import com.company.crm.entity.Student;
//
//public class StudentService {
//
//    private StudentDAO dao = new StudentDAO();
//
//    public void addStudent(Student student) {
//        dao.save(student);
//    }
//
//    public List<Student> getAllStudents() {
//        return dao.findAll();
//    }
//}



package com.company.crm.service.admin;

import java.util.List;

import com.company.crm.dao.admin.StudentDAO;
import com.company.crm.entity.Student;

public class StudentService {

    private StudentDAO dao = new StudentDAO();

   // 🔹 ADD STUDENT (USED BY POST /admin/students)
//    public void addStudent(String name, String email, String phone, String course) {
//
//        Student s = new Student();
//        s.setName(name);
//        s.setEmail(email);
//        s.setPhone(phone);
//       s.setCourse(course);
//        s.setStatus("Active");
//
//        dao.save(s);
//    }
    public void addStudent(String name, String email, String phone, String course) {

        Student s = new Student();
        s.setName(name);
        s.setEmail(email);
        s.setPhone(phone);
        s.setCourse(course);
        s.setStatus("Active");

        dao.save(s);
    }


    // 🔹 FETCH ALL STUDENTS (USED BY GET /admin/students)
    public List<Student> getAllStudents() {
        return dao.findAll();
    }
}
