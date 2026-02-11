/*
 * package com.company.crm.entity;
 * 
 * import javax.persistence.*;
 * 
 * @Entity
 * 
 * @Table(name = "counsellor") public class Counsellor {
 * 
 * @Id
 * 
 * @GeneratedValue(strategy = GenerationType.IDENTITY) private int id;
 * 
 * @Column(unique = true, nullable = false) private String username;
 * 
 * @Column(nullable = false) private String password;
 * 
 * private String name;
 * 
 * // ✅ REQUIRED GETTERS / SETTERS
 * 
 * public int getId() { return id; } public void setId(int id) { this.id = id; }
 * 
 * public String getUsername() { return username; } public void
 * setUsername(String username) { this.username = username; }
 * 
 * // 🔥 THIS METHOD MUST EXIST public String getPassword() { return password; }
 * 
 * // 🔥 THIS METHOD MUST EXIST public void setPassword(String password) {
 * this.password = password; }
 * 
 * public String getName() { return name; } public void setName(String name) {
 * this.name = name; } }
 */
package com.company.crm.entity;

import javax.persistence.*;

@Entity
@Table(name = "counsellor")
public class Counsellor {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;

    @Column(unique = true, nullable = false)
    private String username;

    @Column(nullable = false)
    private String password;
    
    private String profileImage;

    // getters & setters
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getUsername() {
        return username;
    }

    public void setUsername(String username) {
        this.username = username;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

	public String getProfileImage() {
		return profileImage;
	}

	public void setProfileImage(String profileImage) {
		this.profileImage = profileImage;
	}
    
}
