package com.company.crm.controller.admin;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.company.crm.entity.Counsellor;
import com.company.crm.service.counsellor.CounsellorService;

@WebServlet("/admin/tasks/add")
public class TaskAssignServlet extends HttpServlet {

    private CounsellorService counsellorService = new CounsellorService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 🔹 Fetch counsellors from DB
        List<Counsellor> counsellors = counsellorService.getAllCounsellors();

        // 🔹 Send to JSP
        request.setAttribute("counsellors", counsellors);

        request.getRequestDispatcher("/jsp/admin/task-add.jsp")
               .forward(request, response);
    }
}
