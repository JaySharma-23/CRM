package com.company.crm.controller.counsellor;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.company.crm.dao.counsellor.TaskDAO;
import com.company.crm.entity.Task;

@WebServlet("/counsellor/tasks")
public class TaskServlet extends HttpServlet {

    private TaskDAO dao = new TaskDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String user =
            (String) req.getSession().getAttribute("counsellorUser");

        List<Task> tasks = dao.findByCounsellor(user);
        req.setAttribute("tasks", tasks);

        req.getRequestDispatcher("/jsp/counsellor/task-list.jsp")
           .forward(req, resp);
    }
}
