//package com.company.crm.controller.counsellor;
//
//import java.io.IOException;
//import java.util.List;
//
//import javax.servlet.ServletException;
//import javax.servlet.annotation.WebServlet;
//import javax.servlet.http.*;
//
//import com.company.crm.entity.Task;
//import com.company.crm.service.counsellor.CounsellorTaskService;
//
//@WebServlet("/counsellor/tasks")
//public class CounsellorTaskServlet extends HttpServlet {
//
//    private CounsellorTaskService service = new CounsellorTaskService();
//
//    @Override
//    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
//            throws ServletException, IOException {
//
//        String counsellorUser =
//                (String) req.getSession().getAttribute("counsellorUser");
//
//        List<Task> tasks = service.getMyTasks(counsellorUser);
//
//        req.setAttribute("tasks", tasks);
//        req.getRequestDispatcher("/jsp/counsellor/task-list.jsp")
//           .forward(req, resp);
//    }
//}
