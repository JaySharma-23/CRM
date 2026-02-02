/*
 * package com.company.crm.entity;
 * 
 * import javax.persistence.*; import java.time.LocalDate;
 * 
 * @Entity
 * 
 * @Table(name = "event") public class Event {
 * 
 * @Id
 * 
 * @GeneratedValue(strategy = GenerationType.IDENTITY) private int id;
 * 
 * @Column(nullable = false) private String title;
 * 
 * private String description; private String location;
 * 
 * private LocalDate eventDate;
 * 
 * // Getters & Setters public int getId() { return id; } public void setId(int
 * id) { this.id = id; }
 * 
 * public String getTitle() { return title; } public void setTitle(String title)
 * { this.title = title; }
 * 
 * public String getDescription() { return description; } public void
 * setDescription(String description) { this.description = description; }
 * 
 * public String getLocation() { return location; } public void
 * setLocation(String location) { this.location = location; }
 * 
 * public LocalDate getEventDate() { return eventDate; } public void
 * setEventDate(LocalDate eventDate) { this.eventDate = eventDate; } }
 */

package com.company.crm.entity;

import javax.persistence.*;

@Entity
@Table(name = "event")
public class Event {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;

    private String title;
    private String location;
    private String eventDate;   // 👈 IMPORTANT

    // getters & setters
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getLocation() {
        return location;
    }

    public void setLocation(String location) {
        this.location = location;
    }

    public String getEventDate() {
        return eventDate;
    }

    public void setEventDate(String eventDate) {
        this.eventDate = eventDate;
    }
}
