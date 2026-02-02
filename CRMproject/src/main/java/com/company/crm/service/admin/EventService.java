package com.company.crm.service.admin;

import java.util.List;

import com.company.crm.dao.admin.EventDAO;
import com.company.crm.entity.Event;

public class EventService {

    private EventDAO dao = new EventDAO();

    public void createEvent(Event event) {
        dao.save(event);
    }

    public List<Event> getAllEvents() {
        return dao.findAll();
    }
}
