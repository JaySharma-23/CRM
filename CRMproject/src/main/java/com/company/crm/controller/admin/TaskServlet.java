
package com.company.crm.controller.admin;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.company.crm.entity.Task;
import com.company.crm.service.admin.TaskService;

@WebServlet("/admin/tasks")
public class TaskServlet extends HttpServlet {

    private TaskService service = new TaskService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        List<Task> tasks = service.getAllTasks();
        req.setAttribute("tasks", tasks);

        req.getRequestDispatcher("/jsp/admin/task-list.jsp")
           .forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String title = req.getParameter("title");
        String description = req.getParameter("description");
        String counsellor = req.getParameter("counsellor");
        String counsellorUsername = req.getParameter("counsellorUsername");	


        service.addTask(title, description, counsellorUsername);

        resp.sendRedirect(req.getContextPath() + "/admin/tasks");
    }
}

//
//package com.company.crm.controller.admin;
//
//import java.io.IOException;
//import java.util.List;
//
//import javax.servlet.ServletException;
//import javax.servlet.annotation.WebServlet;
//import javax.servlet.http.*;
//
//import com.company.crm.entity.Task;
//import com.company.crm.service.admin.TaskService;
//import com.company.crm.dao.admin.TaskDAO;
//
//@WebServlet("/admin/tasks/*")
//public class TaskServlet extends HttpServlet {
//
//    private TaskService taskService = new TaskService();
//    private TaskDAO taskDAO = new TaskDAO();
//
//    @Override
//    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
//            throws ServletException, IOException {
//
//        // 🔐 Admin session check
//        if (req.getSession().getAttribute("adminUser") == null) {
//            resp.sendRedirect(req.getContextPath() + "/jsp/auth/admin-login.jsp");
//            return;
//        }
//
//        String path = req.getPathInfo();
//
//        // 👉 /admin/tasks/add
//        if (path != null && path.equals("/add")) {
//            req.getRequestDispatcher("/jsp/admin/task-add.jsp")
//               .forward(req, resp);
//            return;
//        }
//
//        // 👉 /admin/tasks  (list)
//        List<Task> tasks = taskDAO.findAll();
//        req.setAttribute("tasks", tasks);
//        req.getRequestDispatcher("/jsp/admin/task-list.jsp")
//           .forward(req, resp);
//    }
//
//    @Override
//    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
//            throws ServletException, IOException {
//
//        // 🔐 Admin session check
//        if (req.getSession().getAttribute("adminUser") == null) {
//            resp.sendRedirect(req.getContextPath() + "/jsp/auth/admin-login.jsp");
//            return;
//        }
//
//        String title = req.getParameter("title");
//        String description = req.getParameter("description");
//        String counsellorUsername = req.getParameter("counsellorUsername");
//
//        taskService.createTask(title, description, counsellorUsername);
//
//        // ✅ Redirect back to task list
//        resp.sendRedirect(req.getContextPath() + "/admin/tasks");
//    }
//}
