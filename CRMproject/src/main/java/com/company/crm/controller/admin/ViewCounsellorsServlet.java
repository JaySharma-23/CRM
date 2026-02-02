package com.company.crm.controller.admin;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.company.crm.entity.Counsellor;
import com.company.crm.service.counsellor.CounsellorService;

@WebServlet("/admin/counsellors")
public class ViewCounsellorsServlet extends HttpServlet {

    private CounsellorService service = new CounsellorService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Fetch all counsellors
        List<Counsellor> counsellors = service.getAllCounsellors();

        // Send data to JSP
        request.setAttribute("counsellors", counsellors);

        // Forward to admin JSP
        request.getRequestDispatcher("/jsp/admin/view-counsellors.jsp")
               .forward(request, response);
    }
}
