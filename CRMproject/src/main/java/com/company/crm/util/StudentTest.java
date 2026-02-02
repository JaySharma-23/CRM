//package com.company.crm.util;
//
//import com.company.crm.entity.Student;
//import com.company.crm.service.admin.StudentService;
//
//public class StudentTest {
//
//    public static void main(String[] args) {
//
//        StudentService service = new StudentService();
//
//        Student s = new Student();
//        s.setName("Rahul Sharma");
//        s.setEmail("rahul@gmail.com");
//        s.setPhone("9999999999");
//        s.setCourse("Java Full Stack");
//        s.setStatus("Enquiry");
//
//        service.addStudent(s);
//
//        System.out.println("Student added successfully");
//    }
//}

package com.company.crm.util;

import com.company.crm.service.admin.StudentService;

public class StudentTest {

    public static void main(String[] args) {

        StudentService service = new StudentService();

        service.addStudent(
            "Rahul Sharma",
            "rahul@gmail.com",
            "9999999999",
            "Java Full Stack"
        );

        System.out.println("Student added successfully");
    }
}
