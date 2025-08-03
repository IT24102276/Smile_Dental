package com.smiledental.model;

import java.util.Date;

public class Billing {
    private int id;
    private String invoiceNumber;
    private int patientId;
    private int appointmentId;
    private double totalAmount;
    private double paidAmount;
    private double balanceAmount;
    private String paymentMethod;
    private String paymentStatus;
    private Date dueDate;
    private Date paymentDate;
    private String description;
    private String notes;
    private Date createdAt;
    private Date updatedAt;
    private int clinicId;
    
    // Additional fields for display
    private String patientName;
    private String patientEmail;
    private String patientPhone;
    private String appointmentType;
    private Date appointmentDate;

    // Constructors
    public Billing() {}

    public Billing(int patientId, int appointmentId, double totalAmount, String description) {
        this.patientId = patientId;
        this.appointmentId = appointmentId;
        this.totalAmount = totalAmount;
        this.balanceAmount = totalAmount;
        this.description = description;
        this.paymentStatus = "PENDING";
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

    public String getInvoiceNumber() {
        return invoiceNumber;
    }

    public void setInvoiceNumber(String invoiceNumber) {
        this.invoiceNumber = invoiceNumber;
    }

    public int getPatientId() {
        return patientId;
    }

    public void setPatientId(int patientId) {
        this.patientId = patientId;
    }

    public int getAppointmentId() {
        return appointmentId;
    }

    public void setAppointmentId(int appointmentId) {
        this.appointmentId = appointmentId;
    }

    public double getTotalAmount() {
        return totalAmount;
    }

    public void setTotalAmount(double totalAmount) {
        this.totalAmount = totalAmount;
    }

    public double getPaidAmount() {
        return paidAmount;
    }

    public void setPaidAmount(double paidAmount) {
        this.paidAmount = paidAmount;
    }

    public double getBalanceAmount() {
        return balanceAmount;
    }

    public void setBalanceAmount(double balanceAmount) {
        this.balanceAmount = balanceAmount;
    }

    public String getPaymentMethod() {
        return paymentMethod;
    }

    public void setPaymentMethod(String paymentMethod) {
        this.paymentMethod = paymentMethod;
    }

    public String getPaymentStatus() {
        return paymentStatus;
    }

    public void setPaymentStatus(String paymentStatus) {
        this.paymentStatus = paymentStatus;
    }

    public Date getDueDate() {
        return dueDate;
    }

    public void setDueDate(Date dueDate) {
        this.dueDate = dueDate;
    }

    public Date getPaymentDate() {
        return paymentDate;
    }

    public void setPaymentDate(Date paymentDate) {
        this.paymentDate = paymentDate;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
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

    public String getPatientName() {
        return patientName;
    }

    public void setPatientName(String patientName) {
        this.patientName = patientName;
    }

    public String getPatientEmail() {
        return patientEmail;
    }

    public void setPatientEmail(String patientEmail) {
        this.patientEmail = patientEmail;
    }

    public String getPatientPhone() {
        return patientPhone;
    }

    public void setPatientPhone(String patientPhone) {
        this.patientPhone = patientPhone;
    }

    public String getAppointmentType() {
        return appointmentType;
    }

    public void setAppointmentType(String appointmentType) {
        this.appointmentType = appointmentType;
    }

    public Date getAppointmentDate() {
        return appointmentDate;
    }

    public void setAppointmentDate(Date appointmentDate) {
        this.appointmentDate = appointmentDate;
    }

    public String getFormattedTotalAmount() {
        return String.format("$%.2f", totalAmount);
    }

    public String getFormattedPaidAmount() {
        return String.format("$%.2f", paidAmount);
    }

    public String getFormattedBalanceAmount() {
        return String.format("$%.2f", balanceAmount);
    }

    public boolean isPaid() {
        return "PAID".equals(paymentStatus);
    }

    public boolean isOverdue() {
        if (dueDate == null) return false;
        Date now = new Date();
        return dueDate.before(now) && !isPaid();
    }

    public boolean isPartiallyPaid() {
        return paidAmount > 0 && paidAmount < totalAmount;
    }

    public double getPaymentPercentage() {
        if (totalAmount == 0) return 0;
        return (paidAmount / totalAmount) * 100;
    }

    @Override
    public String toString() {
        return "Billing{" +
                "id=" + id +
                ", invoiceNumber='" + invoiceNumber + '\'' +
                ", patientId=" + patientId +
                ", appointmentId=" + appointmentId +
                ", totalAmount=" + totalAmount +
                ", paidAmount=" + paidAmount +
                ", balanceAmount=" + balanceAmount +
                ", paymentStatus='" + paymentStatus + '\'' +
                '}';
    }
} 