
package com.company.crm.entity;

import javax.persistence.*;

@Entity
@Table(name = "task")
public class Task {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;

    private String title;

    private String description;

    // ✅ STORE COUNSELLOR USERNAME DIRECTLY
    @Column(name = "counsellor")
    private String counsellor;

    private String status;

    // ===== GETTERS & SETTERS =====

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

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    // ✅ THIS FIXES YOUR JSP ERROR
    public String getCounsellor() {
        return counsellor;
    }

    public void setCounsellor(String counsellor) {
        this.counsellor = counsellor;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }
}

//
//package com.company.crm.entity;
//
//import javax.persistence.*;
//
//@Entity
//@Table(name = "tasks")
//public class Task {
//
//    @Id
//    @GeneratedValue(strategy = GenerationType.IDENTITY)
//    private int id;
//
//    private String title;
//    private String description;
//    private String status;
//
//    @ManyToOne
//    @JoinColumn(name = "counsellor_id")
//    private Counsellor counsellor;
//
//    public int getId() {
//        return id;
//    }
//
//    public String getTitle() {
//        return title;
//    }
//
//    public void setTitle(String title) {
//        this.title = title;
//    }
//
//    public String getDescription() {
//        return description;
//    }
//
//    public void setDescription(String description) {
//        this.description = description;
//    }
//
//    public String getStatus() {
//        return status;
//    }
//
//    public void setStatus(String status) {
//        this.status = status;
//    }
//
//    public Counsellor getCounsellor() {
//        return counsellor;
//    }
//
//    public void setCounsellor(Counsellor counsellor) {
//        this.counsellor = counsellor;
//    }
//}
