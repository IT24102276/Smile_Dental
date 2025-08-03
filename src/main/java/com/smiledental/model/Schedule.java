package com.smiledental.model;

import java.util.Date;

public class Schedule {
    private int id;
    private int dentistId;
    private Date scheduleDate;
    private String startTime;
    private String endTime;
    private String dayOfWeek;
    private boolean isAvailable;
    private String notes;
    private Date createdAt;
    private Date updatedAt;
    private int clinicId;
    
    // Additional fields for display
    private String dentistName;
    private String dentistEmail;
    private String dentistPhone;

    // Constructors
    public Schedule() {}

    public Schedule(int dentistId, Date scheduleDate, String startTime, String endTime) {
        this.dentistId = dentistId;
        this.scheduleDate = scheduleDate;
        this.startTime = startTime;
        this.endTime = endTime;
        this.isAvailable = true;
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

    public int getDentistId() {
        return dentistId;
    }

    public void setDentistId(int dentistId) {
        this.dentistId = dentistId;
    }

    public Date getScheduleDate() {
        return scheduleDate;
    }

    public void setScheduleDate(Date scheduleDate) {
        this.scheduleDate = scheduleDate;
    }

    public String getStartTime() {
        return startTime;
    }

    public void setStartTime(String startTime) {
        this.startTime = startTime;
    }

    public String getEndTime() {
        return endTime;
    }

    public void setEndTime(String endTime) {
        this.endTime = endTime;
    }

    public String getDayOfWeek() {
        return dayOfWeek;
    }

    public void setDayOfWeek(String dayOfWeek) {
        this.dayOfWeek = dayOfWeek;
    }

    public boolean isAvailable() {
        return isAvailable;
    }

    public void setAvailable(boolean available) {
        isAvailable = available;
    }

    public String getNotes() {
        return notes;
    }

    public void setNotes(String notes) {
        this.notes = notes;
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

    public String getDentistName() {
        return dentistName;
    }

    public void setDentistName(String dentistName) {
        this.dentistName = dentistName;
    }

    public String getDentistEmail() {
        return dentistEmail;
    }

    public void setDentistEmail(String dentistEmail) {
        this.dentistEmail = dentistEmail;
    }

    public String getDentistPhone() {
        return dentistPhone;
    }

    public void setDentistPhone(String dentistPhone) {
        this.dentistPhone = dentistPhone;
    }

    public String getFormattedDate() {
        if (scheduleDate == null) return "";
        java.text.SimpleDateFormat sdf = new java.text.SimpleDateFormat("yyyy-MM-dd");
        return sdf.format(scheduleDate);
    }

    public String getFormattedTimeRange() {
        return startTime + " - " + endTime;
    }

    public String getStatusText() {
        return isAvailable ? "Available" : "Unavailable";
    }

    public boolean isToday() {
        if (scheduleDate == null) return false;
        java.text.SimpleDateFormat sdf = new java.text.SimpleDateFormat("yyyy-MM-dd");
        String today = sdf.format(new Date());
        String scheduleDay = sdf.format(scheduleDate);
        return today.equals(scheduleDay);
    }

    public boolean isPast() {
        if (scheduleDate == null) return false;
        Date now = new Date();
        return scheduleDate.before(now);
    }

    public boolean isFuture() {
        if (scheduleDate == null) return false;
        Date now = new Date();
        return scheduleDate.after(now);
    }

    @Override
    public String toString() {
        return "Schedule{" +
                "id=" + id +
                ", dentistId=" + dentistId +
                ", scheduleDate=" + scheduleDate +
                ", startTime='" + startTime + '\'' +
                ", endTime='" + endTime + '\'' +
                ", isAvailable=" + isAvailable +
                '}';
    }
} 