/*
 * package com.company.crm.entity;
 * 
 * import javax.persistence.*;
 * 
 * @Entity
 * 
 * @Table(name = "enquiry") public class Enquiry {
 * 
 * @Id
 * 
 * @GeneratedValue(strategy = GenerationType.IDENTITY) private int id;
 * 
 * @Column(nullable = false) private String studentName;
 * 
 * @Column(nullable = false) private String phone;
 * 
 * private String email; private String course;
 * 
 * @Column(nullable = false) private String status; // New / FollowUp /
 * Converted / Closed
 * 
 * // Getters & Setters public int getId() { return id; } public void setId(int
 * id) { this.id = id; }
 * 
 * public String getStudentName() { return studentName; } public void
 * setStudentName(String studentName) { this.studentName = studentName; }
 * 
 * public String getPhone() { return phone; } public void setPhone(String phone)
 * { this.phone = phone; }
 * 
 * public String getEmail() { return email; } public void setEmail(String email)
 * { this.email = email; }
 * 
 * public String getCourse() { return course; } public void setCourse(String
 * course) { this.course = course; }
 * 
 * public String getStatus() { return status; } public void setStatus(String
 * status) { this.status = status; } }
 */

package com.company.crm.entity;

import javax.persistence.*;

@Entity
@Table(name = "enquiry")
public class Enquiry {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;

    private String studentName;
    private String phone;
    private String email;
    private String course;
    private String status;

    // getters & setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getStudentName() { return studentName; }
    public void setStudentName(String studentName) { this.studentName = studentName; }

    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getCourse() { return course; }
    public void setCourse(String course) { this.course = course; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
}
