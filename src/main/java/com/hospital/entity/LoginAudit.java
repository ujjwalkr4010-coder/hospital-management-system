package com.hospital.entity;

import javax.persistence.*;
import java.util.Date;

/**
 * LoginAudit Entity - Tracks all login attempts (success/failure)
 * Maps to 'login_audit' table in MySQL
 *
 * @author BCA Group Project Team
 */
@Entity
@Table(name = "login_audit")
public class LoginAudit {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "audit_id")
    private int auditId;

    @Column(name = "user_id", nullable = false)
    private int userId;

    @Column(name = "user_type", nullable = false, length = 10)
    private String userType;   // Admin, Doctor, Patient

    @Temporal(TemporalType.TIMESTAMP)
    @Column(name = "login_time", updatable = false)
    private Date loginTime;

    @Column(name = "ip_address", length = 50)
    private String ipAddress;

    @Column(name = "status", length = 10)
    private String status = "Success";   // Success or Failed

    // ===== Constructors =====

    public LoginAudit() {}

    public LoginAudit(int userId, String userType, String ipAddress, String status) {
        this.userId = userId;
        this.userType = userType;
        this.ipAddress = ipAddress;
        this.status = status;
        this.loginTime = new Date();
    }

    // ===== Lifecycle Callback =====

    @PrePersist
    protected void onCreate() {
        if (this.loginTime == null) {
            this.loginTime = new Date();
        }
    }

    // ===== Getters and Setters =====

    public int getAuditId() { return auditId; }
    public void setAuditId(int auditId) { this.auditId = auditId; }

    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }

    public String getUserType() { return userType; }
    public void setUserType(String userType) { this.userType = userType; }

    public Date getLoginTime() { return loginTime; }
    public void setLoginTime(Date loginTime) { this.loginTime = loginTime; }

    public String getIpAddress() { return ipAddress; }
    public void setIpAddress(String ipAddress) { this.ipAddress = ipAddress; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
}
