package com.company.crm.controller.counsellor;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.company.crm.dao.admin.EventDAO;
import com.company.crm.entity.Event;

@WebServlet("/counsellor/events")
public class EventServlet extends HttpServlet {

    private EventDAO dao = new EventDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        List<Event> events = dao.findAll();
        req.setAttribute("events", events);

        req.getRequestDispatcher("/jsp/counsellor/event-list.jsp")
           .forward(req, resp);
    }
}
