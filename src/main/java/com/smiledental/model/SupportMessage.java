package com.smiledental.model;

import java.util.Date;

public class SupportMessage {
    private int id;
    private String name;
    private String email;
    private String subject;
    private String message;
    private String status;
    private String priority;
    private Integer assignedTo;
    private Date createdAt;
    private Date updatedAt;
    private int clinicId;
    private String notes;
    
    // Additional fields for display
    private String assignedToName;
    private String statusText;
    private String priorityText;

    // Constructors
    public SupportMessage() {}

    public SupportMessage(String name, String email, String subject, String message) {
        this.name = name;
        this.email = email;
        this.subject = subject;
        this.message = message;
        this.status = "NEW";
        this.priority = "MEDIUM";
        this.createdAt = new Date();
        this.updatedAt = new Date();
    }

    // Getters and Setters
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getSubject() {
        return subject;
    }

    public void setSubject(String subject) {
        this.subject = subject;
    }

    public String getMessage() {
        return message;
    }

    public void setMessage(String message) {
        this.message = message;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public String getPriority() {
        return priority;
    }

    public void setPriority(String priority) {
        this.priority = priority;
    }

    public Integer getAssignedTo() {
        return assignedTo;
    }

    public void setAssignedTo(Integer assignedTo) {
        this.assignedTo = assignedTo;
    }

    public Date getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(Date createdAt) {
        this.createdAt = createdAt;
    }

    public Date getUpdatedAt() {
        return updatedAt;
    }

    public void setUpdatedAt(Date updatedAt) {
        this.updatedAt = updatedAt;
    }

    public int getClinicId() {
        return clinicId;
    }

    public void setClinicId(int clinicId) {
        this.clinicId = clinicId;
    }

    public String getNotes() {
        return notes;
    }

    public void setNotes(String notes) {
        this.notes = notes;
    }

    public String getAssignedToName() {
        return assignedToName;
    }

    public void setAssignedToName(String assignedToName) {
        this.assignedToName = assignedToName;
    }

    public String getStatusText() {
        switch (status) {
            case "NEW":
                return "New";
            case "IN_PROGRESS":
                return "In Progress";
            case "RESOLVED":
                return "Resolved";
            case "CLOSED":
                return "Closed";
            default:
                return status;
        }
    }

    public String getPriorityText() {
        switch (priority) {
            case "LOW":
                return "Low";
            case "MEDIUM":
                return "Medium";
            case "HIGH":
                return "High";
            case "URGENT":
                return "Urgent";
            default:
                return priority;
        }
    }

    public String getPriorityClass() {
        switch (priority) {
            case "LOW":
                return "badge bg-info";
            case "MEDIUM":
                return "badge bg-warning";
            case "HIGH":
                return "badge bg-danger";
            case "URGENT":
                return "badge bg-danger text-white";
            default:
                return "badge bg-secondary";
        }
    }

    public String getStatusClass() {
        switch (status) {
            case "NEW":
                return "badge bg-primary";
            case "IN_PROGRESS":
                return "badge bg-warning";
            case "RESOLVED":
                return "badge bg-success";
            case "CLOSED":
                return "badge bg-secondary";
            default:
                return "badge bg-secondary";
        }
    }

    public boolean isNew() {
        return "NEW".equals(status);
    }

    public boolean isInProgress() {
        return "IN_PROGRESS".equals(status);
    }

    public boolean isResolved() {
        return "RESOLVED".equals(status);
    }

    public boolean isClosed() {
        return "CLOSED".equals(status);
    }

    public boolean isUrgent() {
        return "URGENT".equals(priority);
    }

    public boolean isHigh() {
        return "HIGH".equals(priority);
    }

    @Override
    public String toString() {
        return "SupportMessage{" +
                "id=" + id +
                ", name='" + name + '\'' +
                ", email='" + email + '\'' +
                ", subject='" + subject + '\'' +
                ", status='" + status + '\'' +
                ", priority='" + priority + '\'' +
                '}';
    }
} 