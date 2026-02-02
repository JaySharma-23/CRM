//
//  package com.company.crm.controller.admin;
// 
//  import java.io.IOException; import java.util.List;
//  
//  import javax.servlet.ServletException; import
//  javax.servlet.annotation.WebServlet; import javax.servlet.http.*;
//  
//  import com.company.crm.entity.Student; import
//  com.company.crm.service.admin.StudentService;
//  
//  @WebServlet("/admin/students") public class StudentServlet extends
//  HttpServlet {
//  
//  private StudentService service = new StudentService();
//  
//  @Override protected void doGet(HttpServletRequest request,
//  HttpServletResponse response) throws ServletException, IOException {
//  
//  List<Student> students = service.getAllStudents();
//  
//  request.setAttribute("students", students);
//  request.getRequestDispatcher("/jsp/admin/student-list.jsp") .forward(request,
// response); } }
// 


package com.company.crm.controller.admin;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.company.crm.entity.Student;
import com.company.crm.service.admin.StudentService;

@WebServlet("/admin/students")
public class StudentServlet extends HttpServlet {

    private StudentService service = new StudentService();

    // 🔹 SHOW STUDENT LIST
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Student> students = service.getAllStudents();
        request.setAttribute("students", students);

        request.getRequestDispatcher("/jsp/admin/student-list.jsp")
               .forward(request, response);
    }

    // 🔹 SAVE STUDENT
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String course = request.getParameter("course");

        service.addStudent(name, email, phone, course);

        // Redirect to list (IMPORTANT)
        response.sendRedirect(request.getContextPath() + "/admin/students");
    }
}
