//package com.company.crm.controller.admin;
//
//import java.io.IOException;
//import java.time.LocalDate;
//import java.util.List;
//
//import javax.servlet.ServletException;
//import javax.servlet.annotation.WebServlet;
//import javax.servlet.http.*;
//
//import com.company.crm.entity.Event;
//import com.company.crm.service.admin.EventService;
//
//@WebServlet("/admin/events")
//public class EventServlet extends HttpServlet {
//
//    private EventService service = new EventService();
//
//    @Override
//    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
//            throws ServletException, IOException {
//
//        List<Event> events = service.getAllEvents();
//        req.setAttribute("events", events);
//
//        req.getRequestDispatcher("/jsp/admin/event-list.jsp")
//           .forward(req, resp);
//    }
//
//    @Override
//    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
//            throws ServletException, IOException {
//
//        Event e = new Event();
//        e.setTitle(req.getParameter("title"));
//        e.setDescription(req.getParameter("description"));
//        e.setLocation(req.getParameter("location"));
//        e.setEventDate(LocalDate.parse(req.getParameter("eventDate")));
//
//        service.createEvent(e);
//
//        resp.sendRedirect(req.getContextPath() + "/admin/events");
//    }
//}

package com.company.crm.controller.admin;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.company.crm.entity.Event;
import com.company.crm.service.admin.EventService;

@WebServlet("/admin/events")
public class EventServlet extends HttpServlet {

    private EventService service = new EventService();

    // Show event list
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        List<Event> events = service.getAllEvents();
        req.setAttribute("events", events);

        req.getRequestDispatcher("/jsp/admin/event-list.jsp")
           .forward(req, resp);
    }

    // Create new event
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        Event event = new Event();
        event.setTitle(req.getParameter("title"));
        event.setLocation(req.getParameter("location"));
        event.setEventDate(req.getParameter("eventDate")); // ✅ STRING

        service.createEvent(event);

        resp.sendRedirect(req.getContextPath() + "/admin/events");
    }
}
