package com.hospital.entity;

import javax.persistence.*;
import java.util.Date;
import java.util.List;

/**
 * Department Entity - Maps to 'department' table in MySQL
 *
 * @author BCA Group Project Team
 */
@Entity
@Table(name = "department")
public class Department {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "dept_id")
    private int deptId;

    @Column(name = "dept_name", nullable = false, unique = true, length = 100)
    private String deptName;

    @Column(name = "description", length = 255)
    private String description;

    @Temporal(TemporalType.TIMESTAMP)
    @Column(name = "created_at", updatable = false)
    private Date createdAt;

    // One department has many doctors
    @OneToMany(mappedBy = "department", fetch = FetchType.LAZY)
    private List<Doctor> doctors;

    // ===== Constructors =====

    public Department() {}

    public Department(String deptName, String description) {
        this.deptName = deptName;
        this.description = description;
    }

    // ===== Lifecycle Callback =====

    @PrePersist
    protected void onCreate() {
        this.createdAt = new Date();
    }

    // ===== Getters and Setters =====

    public int getDeptId() { return deptId; }
    public void setDeptId(int deptId) { this.deptId = deptId; }

    public String getDeptName() { return deptName; }
    public void setDeptName(String deptName) { this.deptName = deptName; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public Date getCreatedAt() { return createdAt; }
    public void setCreatedAt(Date createdAt) { this.createdAt = createdAt; }

    public List<Doctor> getDoctors() { return doctors; }
    public void setDoctors(List<Doctor> doctors) { this.doctors = doctors; }

    @Override
    public String toString() {
        return "Department{deptId=" + deptId + ", deptName='" + deptName + "'}";
    }
}
